`timescale 1ns/1ps
`default_nettype none
// SPDX-License-Identifier: CERN-OHL-P-2.0
// Run the board diagnostic through the resident loader and actual CPU.
// Then inject individual instructions to check timing and peripheral edges.
module tb_boundary;
    reg clk = 0;
    always #5 clk = ~clk;
    reg [7:0] rx;
    reg valid = 0;
    wire ready, tx_valid;
    wire [7:0] tx;
    wire [31:0] dq;
    wire [3:0] dqm;
    cpu16_r4a32_transport_system_ctx dut(
        .Clock(clk), .KEY_S2(1'b0),
        .stream_rx_data(rx), .stream_rx_valid(valid), .stream_rx_ready(ready),
        .stream_tx_ready(1'b1), .stream_tx_valid(tx_valid), .stream_tx_data(tx),
        .stream_session_up(1'b1), .context_active(1'b1), .context_is_tcp(1'b0),
        .IO_sdram_dq(dq), .O_sdram_dqm(dqm)
    );

    task send;
        input [7:0] value;
        begin
            rx = value;
            valid = 1;
            @(posedge clk);
            while (!ready) @(posedge clk);
            @(negedge clk);
            valid = 0;
        end
    endtask

    reg [71:0] tail = 0;
    always @(posedge clk) begin
        if (tx_valid) begin
            $write("%c", tx);
            tail <= {tail[63:0], tx};
        end
        if (dut.cpu_fault_ill || dut.mmio_rx_overrun)
            $fatal(1, "CPU fault or RX overrun at %h", dut.cpu_pc);
    end

    // Keep the CPU request stable until the final ACK, including SDRAM waits.
    reg stalled = 0;
    reg [50:0] previous;
    wire [50:0] request = {dut.cpu_mem_addr, dut.cpu_mem_we, dut.cpu_mem_len, dut.cpu_mem_wdata};
    always @(posedge clk) begin
        if (!dut.cpu_rst && stalled && (!dut.cpu_mem_req || request !== previous))
            $fatal(1, "request changed during wait");
        previous <= request;
        stalled <= dut.cpu_mem_req && !dut.cpu_mem_ack;
    end

    // Stub the SDRAM data pins for a single read. Check the write mask
    // and data directly on the pins for a store entering the SDRAM window.
    reg drive_read = 0;
    assign dq = drive_read ? 32'h123456A5 : 32'bz;
    integer writes = 0;
    always @(negedge clk) if (dut.SDRAM.dq_drive) begin
        if (dqm !== 4'b1110 || dq[7:0] !== 8'hBE || dut.SDRAM.work_addr !== 0)
            $fatal(1, "bad SDRAM address, mask or data");
        writes = writes + 1;
    end

    integer cycles;
    task execute;
        input [31:0] addr;
        input [7:0] opcode;
        begin
            dut.CORE.pc = 32'h11000;
            dut.CORE.areg[0] = addr;
            dut.CORE.gpr[0] = 16'hBEEF;
            dut.APP_RAM.bank_even['h800] = opcode;
            cycles = 0;
            do begin
                @(negedge clk);
                cycles = cycles + 1;
            end while (!dut.CORE.debug_retire);
        end
    endtask

    reg [7:0] image [0:511];
    reg [15:0] sum = 0;
    integer fd, size, i;
    initial begin
        fd = $fopen("boundary.bin", "rb");
        if (!fd) $fatal(1, "missing boundary.bin");
        size = $fread(image, fd);
        $fclose(fd);
        if (size < 1 || size >= 512) $fatal(1, "bad diagnostic size");
        for (i = 0; i < size; i = i+1) sum = sum + image[i];

        wait (tail[55:0] == {"READY", 16'h0D0A});
        @(negedge clk);
        send("C"); send("P"); send("R"); send("4");
        send(size[7:0]); send(size[15:8]); send(sum[7:0]); send(sum[15:8]);
        wait (tail[31:0] == {"GO", 16'h0D0A});
        @(negedge clk);
        for (i = 0; i < size; i = i+1) send(image[i]);
        wait (tail[55:0] == {"R=run", 16'h0D0A});
        @(negedge clk);
        send("R");
        wait (tail[55:0] == {"R4 OK", 16'h0D0A} || tail == {"R4 FAIL", 16'h0D0A});
        if (tail[55:0] !== {"R4 OK", 16'h0D0A}) $fatal(1, "board diagnostic failed");
        @(negedge clk);
        while (!dut.CORE.debug_retire) @(negedge clk);

        // A 32-bit pointer with the split word first, then an ordinary load.
        dut.CORE.areg[1] = 32'hA1B2C3D4;
        execute(32'hFFFF, 8'hD1); // MOV [A0],A1
        if (cycles != 6 || dut.APP_RAM.bank_even[0] !== 8'hC3 ||
            dut.FW_WORKSPACE.bank_even[0] !== 8'hBE) $fatal(1, "ST32");
        execute(32'hFFFF, 8'hC0); // MOV A0,[A0]
        if (cycles != 8 || dut.CORE.areg[0] !== 32'hA1B2C3D4) $fatal(1, "LD32");
        execute(32'h10001, 8'h60);
        if (cycles != 5 || dut.CORE.gpr[0] !== 16'hA1B2) $fatal(1, "ordinary LD16");

        // Fetch a MOV immediate across the workspace/application boundary.
        dut.CORE.pc = 32'hFFFE;
        dut.FW_WORKSPACE.bank_even[2047] = 8'h52;
        @(negedge clk);
        while (!dut.CORE.debug_retire) @(negedge clk);
        if (dut.cpu_pc !== 32'h10001 || dut.CORE.gpr[0] !== 16'hC3D4) $fatal(1, "fetch");

        drive_read = 1;
        execute(32'h00FFFFFF, 8'h60);
        drive_read = 0;
        if (cycles <= 6 || dut.CORE.gpr[0] !== 16'hA500) $fatal(1, "SDRAM load");
        execute(32'h00FFFFFF, 8'h70);
        if (writes != 1) $fatal(1, "SDRAM write count");

        dut.STREAM_MMIO.rx_fifo[dut.STREAM_MMIO.rx_rd_ptr] = 8'h41;
        dut.STREAM_MMIO.rx_count = 2;
        execute(32'hFFFFFEFF, 8'h60);
        if (dut.CORE.gpr[0] !== 16'h4100 || dut.STREAM_MMIO.rx_count !== 1)
            $fatal(1, "stream read");
        execute(32'hFFFFFEFF, 8'h70);
        if (dut.STREAM_MMIO.tx_count !== 1 ||
            dut.STREAM_MMIO.tx_fifo[dut.STREAM_MMIO.tx_rd_ptr] !== 8'hBE)
            $fatal(1, "stream write");
        dut.TIMER.count = 32'h56;
        dut.TIMER.div_count = 0;
        execute(32'hFFFFFF0F, 8'h60);
        if (dut.CORE.gpr[0] !== 16'h5600) $fatal(1, "timer read");
        // A transport reset between the two bytes must cancel the pending
        // high byte and allow a fresh one-byte fetch at the reset vector.
        dut.CORE.pc = 32'h11000;
        dut.CORE.areg[0] = 32'hFFFF;
        dut.CORE.gpr[0] = 16'h9876;
        dut.APP_RAM.bank_even['h800] = 8'h70;
        wait (dut.cpu_mem_we && !dut.cpu_mem_ack);
        @(negedge clk);
        dut.break_reset_count = 2;
        wait (dut.cpu_rst);
        wait (!dut.cpu_rst && dut.cpu_mem_req);
        @(posedge clk);
        if (dut.APP_RAM.bank_even[0] !== 8'hC3 || dut.cpu_mem_addr !== 0 ||
            dut.cpu_mem_len !== 1 || !dut.cpu_mem_ack) $fatal(1, "reset request");
        @(negedge clk);
        if (dut.cpu_mem_rdata !== 16'hF1) $fatal(1, "reset response");
        $display("PASS memory boundaries");
        $finish;
    end
    initial #5000000 $fatal(1, "timeout at %h", dut.cpu_pc);
endmodule
`default_nettype wire
