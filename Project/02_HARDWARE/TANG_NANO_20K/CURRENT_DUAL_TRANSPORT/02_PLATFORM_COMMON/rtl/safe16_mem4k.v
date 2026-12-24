`timescale 1ns/1ps
`default_nettype none

// 4 KiB byte-addressable RAM for firmware workspace/stack (0000F000-0000FFFF).
// Two byte banks preserve the same unaligned 16-bit access convention used by
// safe16_mem64k. The platform supplies addr[11:0].
module safe16_mem4k(
    input  wire        clk,
    input  wire        ce,
    input  wire [11:0] addr,
    input  wire [1:0]  len,
    input  wire        we,
    input  wire [15:0] wdata,
    output wire [15:0] rdata
);
    (* ram_style = "block" *) (* syn_ramstyle = "block_ram" *) reg [7:0] bank_even [0:2047];
    (* ram_style = "block" *) (* syn_ramstyle = "block_ram" *) reg [7:0] bank_odd  [0:2047];

    wire [11:0] addr1 = addr + 12'd1;
    wire [10:0] idx0 = addr[11:1];
    wire [10:0] idx1 = addr1[11:1];
    wire        odd0 = addr[0];
    wire        have_b0 = (len >= 2'd1);
    wire        have_b1 = (len >= 2'd2);

    reg [10:0] even_addr;
    reg [10:0] odd_addr;
    reg [7:0] even_wdata;
    reg [7:0] odd_wdata;
    reg even_we;
    reg odd_we;

    reg [7:0] even_q;
    reg [7:0] odd_q;
    reg read_odd0;
    reg read_have_b1;

    always @(*) begin
        if (!odd0) begin
            even_addr  = idx0;
            odd_addr   = idx1;
            even_wdata = wdata[7:0];
            odd_wdata  = wdata[15:8];
            even_we    = ce && we && have_b0;
            odd_we     = ce && we && have_b1;
        end else begin
            odd_addr   = idx0;
            even_addr  = idx1;
            odd_wdata  = wdata[7:0];
            even_wdata = wdata[15:8];
            odd_we     = ce && we && have_b0;
            even_we    = ce && we && have_b1;
        end
    end

    always @(posedge clk) begin
        if (ce) begin
            if (even_we)
                bank_even[even_addr] <= even_wdata;
            else
                even_q <= bank_even[even_addr];

            if (odd_we)
                bank_odd[odd_addr] <= odd_wdata;
            else
                odd_q <= bank_odd[odd_addr];

            if (!we) begin
                read_odd0    <= odd0;
                read_have_b1 <= have_b1;
            end
        end
    end

    wire [7:0] low_byte  = read_odd0 ? odd_q  : even_q;
    wire [7:0] high_byte = read_odd0 ? even_q : odd_q;
    assign rdata = {read_have_b1 ? high_byte : 8'h00, low_byte};

    initial begin
        even_q       = 8'h00;
        odd_q        = 8'h00;
        read_odd0    = 1'b0;
        read_have_b1 = 1'b0;
    end
endmodule

`default_nettype wire
