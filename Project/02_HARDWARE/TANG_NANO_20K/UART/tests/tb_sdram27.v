`timescale 1ns/1ps
`default_nettype none
// SPDX-License-Identifier: CERN-OHL-P-2.0
// Functional pin test at 27 MHz. CL=2, BL=1, one open row at a time.
// The external read delay is swept between the SDC limits. No FPGA routing
// or device timing model is present here. Check physical setup/hold separately.
module tb_sdram27;
    reg clk = 0, reset = 1, req = 0, we = 0;
    always #(0.5e9/27000000) clk = ~clk;
    reg [22:0] addr;
    reg [15:0] wdata;
    wire [15:0] rdata;
    wire ack, ready, sdclk, cke, cs_n;
    wire [2:0] cmd;
    wire [1:0] bank;
    wire [10:0] a;
    wire [3:0] mask;
    wire [31:0] dq;
    cepr_sdram16 dut(
        .clk(clk), .por_reset(reset), .cancel(1'b0),
        .req(req), .we(we), .addr(addr), .len(2'd2), .wdata(wdata),
        .ack(ack), .rdata(rdata), .ready(ready), .O_sdram_clk(sdclk),
        .O_sdram_cke(cke), .O_sdram_cs_n(cs_n), .O_sdram_ras_n(cmd[2]),
        .O_sdram_cas_n(cmd[1]), .O_sdram_wen_n(cmd[0]), .O_sdram_addr(a),
        .O_sdram_ba(bank), .O_sdram_dqm(mask), .IO_sdram_dq(dq)
    );

    reg [31:0] mem [0:2097151];
    reg [31:0] response, drive = 32'bz;
    assign dq = drive;
    reg [12:0] row;
    wire [20:0] index = {row, a[7:0]};
    integer cycle = 0, due = -1, delay_ns = 1, refreshes = 0, lane;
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

    task access_word;
        input write;
        input [22:0] address;
        input [15:0] value;
        begin
            @(negedge clk);
            req = 1; addr = address; we = write; wdata = value;
            @(posedge clk);
            while (!ack) @(posedge clk);
            if (!write && rdata !== value)
                $fatal(1,"addr %h expected %h got %h",address,value,rdata);
            @(negedge clk);
            req = 0;
        end
    endtask

    initial begin
        repeat (8) @(posedge clk);
        #1 reset = 0;
        wait (ready);
        for (delay_ns=1; delay_ns<=6; delay_ns=delay_ns+1) begin
            access_word(1,0,16'h1234);
            access_word(1,2,16'h5678);
            access_word(1,4,16'h9abc);
            access_word(1,3,16'hdef0);
            access_word(1,23'h1fffff,16'hb5a3);
            access_word(1,23'h7fffff,16'hecab);
            if (mem[21'h07ffff][31:24] !== 8'ha3 || mem[21'h080000][7:0] !== 8'hb5)
                $fatal(1,"wrong physical bank or row at split");
            if (mem[21'h1fffff][31:24] !== 8'hab) $fatal(1,"wrong final lane");
            access_word(0,0,16'h1234);
            access_word(0,1,16'h7812);
            access_word(0,2,16'hf078);
            access_word(0,3,16'hdef0);
            access_word(0,4,16'h9ade);
            access_word(0,23'h1fffff,16'hb5a3);
            access_word(0,23'h7fffff,16'h00ab);
            $display("PASS 27 MHz SDRAM read delay %0d ns",delay_ns);
        end
        if (refreshes <= 8) $fatal(1,"no periodic refresh");
        $display("PASS SDRAM byte lanes, row and bank crossings, end of memory and refresh");
        $finish;
    end
    initial #1000000 $fatal(1,"timeout");
endmodule
`default_nettype wire
