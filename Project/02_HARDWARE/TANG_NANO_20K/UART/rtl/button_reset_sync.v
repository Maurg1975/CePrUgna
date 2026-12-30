`timescale 1ns/1ps
`default_nettype none

// Tang Nano 20K S2 reset conditioner.
// KEY_S2 is active-high on the board. The asynchronous key is synchronized
// into the 27 MHz FPGA clock domain, then reset remains asserted for a short
// stretch after release. This is board/platform logic, not CPU ISA state.
module button_reset_sync #(
    parameter integer STRETCH_BITS = 18
)(
    input  wire clk,
    input  wire key_s2,
    output wire reset_out
);
    reg key_meta = 1'b0;
    reg key_sync = 1'b0;
    reg [STRETCH_BITS-1:0] stretch = {STRETCH_BITS{1'b0}};

    always @(posedge clk) begin
        key_meta <= key_s2;
        key_sync <= key_meta;

        if (key_sync)
            stretch <= {STRETCH_BITS{1'b1}};
        else if (stretch != {STRETCH_BITS{1'b0}})
            stretch <= stretch - {{(STRETCH_BITS-1){1'b0}},1'b1};
    end

    assign reset_out = key_sync || (stretch != {STRETCH_BITS{1'b0}});
endmodule

`default_nettype wire
