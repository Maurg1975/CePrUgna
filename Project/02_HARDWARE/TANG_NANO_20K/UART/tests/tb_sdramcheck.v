`timescale 1ns/1ps
`default_nettype none
// SPDX-License-Identifier: CERN-OHL-P-2.0
// Host at nominal 115200 baud. Drive and sample only the external UART pins.
// 2026-12-29: Combine tb_uart_boot with tb_sdram27 to run SDRAMCHECK QUICK.
module tb_sdramcheck;
    localparam realtime BIT_NS = 1.0e9 / 115200;
    reg clk = 0, reset = 1, rx = 1;
    wire tx;
    always #(0.5e9/27000000) clk = ~clk;
    wire sdclk, cke, cs_n;
    wire [2:0] cmd;
    wire [1:0] bank;
    wire [10:0] a;
    wire [3:0] mask;
    wire [31:0] dq;
    tangnano20k_uart_top dut(.Clock(clk), .KEY_S2(reset), .UART_RX(rx), .UART_TX(tx),
        .O_sdram_clk(sdclk),
        .O_sdram_cke(cke), .O_sdram_cs_n(cs_n), .O_sdram_ras_n(cmd[2]),
        .O_sdram_cas_n(cmd[1]), .O_sdram_wen_n(cmd[0]), .O_sdram_addr(a),
        .O_sdram_ba(bank), .O_sdram_dqm(mask), .IO_sdram_dq(dq)
    );

    reg [31:0] mem [0:2097151];
    reg [31:0] response, drive = 32'bz;
    assign dq = drive;
    reg [12:0] row;
    wire [20:0] index = {row, a[7:0]};
    integer cycle = 0, due = -1, delay_ns = 6, refreshes = 0, lane;
    reg open_row = 0, configured = 0;
    always @(posedge sdclk) if (!reset) begin
        cycle = cycle + 1;
        if (clk !== 0 || !cke || cs_n) $fatal(1,"SDRAM clock or enable");
        if (cycle == due) begin
            drive <= #(delay_ns) response;
        end else if (cycle == due + 1) drive <= #1 32'bz;
        case (cmd)
            3'b001: begin
                if (open_row) $fatal(1,"refresh while active");
                refreshes = refreshes + 1;
            end
            3'b000: begin
                if (refreshes < 8 || a !== 11'h020) $fatal(1,"initialization");
                configured = 1;
            end
            3'b011: begin
                if (!configured || open_row) $fatal(1,"bad activate");
                row = {bank,a};
                open_row = 1;
            end
            3'b100, 3'b101: begin
                if (!open_row || row[12:11] !== bank) $fatal(1,"wrong bank");
                if (cmd == 3'b101) begin
                    if (mask !== 0) $fatal(1,"masked read");
                    response = mem[index];
                    due = cycle + 2;
                end else begin
                    for (lane=0; lane<4; lane=lane+1)
                        if (!mask[lane]) mem[index][lane*8+:8] = dq[lane*8+:8];
                end
            end
            3'b010: open_row = 0;
            3'b111: ;
            default: $fatal(1,"unknown command");
        endcase
    end

    task send;
        input [7:0] value;
        integer bit_no;
        begin
            rx = 0;
            #BIT_NS;
            for (bit_no=0; bit_no<8; bit_no=bit_no+1) begin
                rx = value[bit_no];
                #BIT_NS;
            end
            rx = 1;
            #BIT_NS;
        end
    endtask

    reg [7:0] received;
    reg [143:0] tail = 0;
    integer n;
    always @(negedge tx) if (!reset) begin
        #(BIT_NS/2);
        if (tx !== 0) $fatal(1, "bad start bit");
        for (n=0; n<8; n=n+1) begin
            #BIT_NS;
            received[n] = tx;
        end
        #BIT_NS;
        if (tx !== 1) $fatal(1, "bad stop bit");
        $write("%c", received);
        if (received == 10) $fflush();
        tail = {tail[135:0], received};
        if (tail[95:0] == {"SDRAM FAIL",16'h0d0a}) $fatal(1,"SDRAM failure");
    end

    reg [7:0] image [0:2047];
    reg [15:0] sum = 0;
    integer fd, size, i;
    initial begin
        fd = $fopen("SDRAMCHECK_v0.1.0_RC1.bin", "rb");
        if (!fd) $fatal(1, "missing SDRAMCHECK_v0.1.0_RC1.bin");
        size = $fread(image, fd);
        $fclose(fd);
        if (size < 1 || size != 1943) $fatal(1, "bad diagnostic size");
        for (i=0; i<size; i=i+1) sum = sum + image[i];
        repeat (8) @(negedge clk);
        reset = 0;
        wait (tail[55:0] == {"READY",16'h0d0a});
        send("C"); send("P"); send("R"); send("4");
        send(size[7:0]); send(size[15:8]); send(sum[7:0]); send(sum[15:8]);
        wait (tail[31:0] == {"GO",16'h0d0a});
        for (i=0; i<size; i=i+1) send(image[i]);
        wait (tail[55:0] == {"R=run",16'h0d0a});
        send("R");
        wait (tail == {"SDRAM QUICK PASS",16'h0d0a});
        if (refreshes <= 8) $fatal(1,"no periodic refresh");
        if (dut.uart_overflow || dut.mmio_overrun) $fatal(1, "UART overrun");
        $display("PASS UART 115200 CPR4 + SDRAMCHECK QUICK at 6 ns");
        $finish;
    end
    initial #300000000 $fatal(1, "UART timeout");
endmodule
`default_nettype wire
