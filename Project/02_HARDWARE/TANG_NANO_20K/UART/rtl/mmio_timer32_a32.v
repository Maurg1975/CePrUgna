`timescale 1ns/1ps
`default_nettype none

// CPU16-R4A32 reference timer, 16-bit data bus / 32-bit address adaptation.
// MMIO map, little-endian:
//   FFFFFF10-FFFFFF11 COUNT_LO    RO
//   FFFFFF12-FFFFFF13 COUNT_HI    RO
//   FFFFFF14-FFFFFF15 COMPARE_LO  RW
//   FFFFFF16-FFFFFF17 COMPARE_HI  RW
//   FFFFFF18-FFFFFF19 CTRL        RW  bit0 IRQ_ENABLE, bit1 CLEAR_PENDING (write-one)
//   FFFFFF1A-FFFFFF1B STATUS      RO  bit0 PENDING, bit1 IRQ_LEVEL
module mmio_timer32_a32 #(
    parameter [31:0] BASE_ADDR = 32'hFFFF_FF10,
    parameter integer TICK_DIV = 27
)(
    input  wire        clk,
    input  wire        rst,
    input  wire        req,
    input  wire        ack,
    input  wire [31:0] addr,
    input  wire [1:0]  len,
    input  wire        we,
    input  wire [15:0] wdata,
    output wire        hit,
    output reg  [15:0] rdata,
    output wire        irq,
    output reg  [31:0] count,
    output reg  [31:0] compare,
    output reg         pending,
    output reg         irq_enable
);
    localparam [31:0] COUNT_LO   = BASE_ADDR + 32'h00000000;
    localparam [31:0] COUNT_HI   = BASE_ADDR + 32'h00000002;
    localparam [31:0] COMPARE_LO = BASE_ADDR + 32'h00000004;
    localparam [31:0] COMPARE_HI = BASE_ADDR + 32'h00000006;
    localparam [31:0] CTRL       = BASE_ADDR + 32'h00000008;
    localparam [31:0] STATUS     = BASE_ADDR + 32'h0000000A;
    localparam [31:0] LAST_ADDR  = BASE_ADDR + 32'h0000000B;

    assign hit = (addr >= BASE_ADDR) && (addr <= LAST_ADDR);
    assign irq = pending && irq_enable;

    localparam integer DIVW = (TICK_DIV <= 2) ? 1 : 8;
    reg [DIVW-1:0] div_count;
    wire tick = (div_count == TICK_DIV-1);

    function [7:0] read_byte;
        input [31:0] a;
        begin
            case (a)
                COUNT_LO+0:   read_byte = count[7:0];
                COUNT_LO+1:   read_byte = count[15:8];
                COUNT_HI+0:   read_byte = count[23:16];
                COUNT_HI+1:   read_byte = count[31:24];
                COMPARE_LO+0: read_byte = compare[7:0];
                COMPARE_LO+1: read_byte = compare[15:8];
                COMPARE_HI+0: read_byte = compare[23:16];
                COMPARE_HI+1: read_byte = compare[31:24];
                CTRL+0:       read_byte = {7'b0, irq_enable};
                CTRL+1:       read_byte = 8'h00;
                STATUS+0:     read_byte = {6'b0, irq, pending};
                STATUS+1:     read_byte = 8'h00;
                default:      read_byte = 8'h00;
            endcase
        end
    endfunction

    wire [31:0] addr1 = addr + 32'd1;

    always @(posedge clk) begin
        if (rst) begin
            div_count  <= {DIVW{1'b0}};
            count      <= 32'd0;
            compare    <= 32'hFFFFFFFF;
            pending    <= 1'b0;
            irq_enable <= 1'b0;
            rdata      <= 16'h0000;
        end else begin
            if (tick) begin
                div_count <= {DIVW{1'b0}};
                count <= count + 32'd1;
                if ((count + 32'd1) == compare)
                    pending <= 1'b1;
            end else begin
                div_count <= div_count + {{(DIVW-1){1'b0}},1'b1};
            end

            if (req && ack && !we && hit) begin
                rdata[7:0]  <= (len >= 2'd1) ? read_byte(addr)  : 8'h00;
                rdata[15:8] <= (len >= 2'd2) ? read_byte(addr1) : 8'h00;
            end

            if (req && ack && we && hit) begin
                if (len >= 2'd1) begin
                    case (addr)
                        COMPARE_LO+0: compare[7:0]   <= wdata[7:0];
                        COMPARE_LO+1: compare[15:8]  <= wdata[7:0];
                        COMPARE_HI+0: compare[23:16] <= wdata[7:0];
                        COMPARE_HI+1: compare[31:24] <= wdata[7:0];
                        CTRL+0: begin
                            irq_enable <= wdata[0];
                            if (wdata[1]) pending <= 1'b0;
                        end
                        default: begin end
                    endcase
                end
                if (len >= 2'd2) begin
                    case (addr1)
                        COMPARE_LO+0: compare[7:0]   <= wdata[15:8];
                        COMPARE_LO+1: compare[15:8]  <= wdata[15:8];
                        COMPARE_HI+0: compare[23:16] <= wdata[15:8];
                        COMPARE_HI+1: compare[31:24] <= wdata[15:8];
                        CTRL+0: begin
                            irq_enable <= wdata[8];
                            if (wdata[9]) pending <= 1'b0;
                        end
                        default: begin end
                    endcase
                end
            end
        end
    end
endmodule

`default_nettype wire
