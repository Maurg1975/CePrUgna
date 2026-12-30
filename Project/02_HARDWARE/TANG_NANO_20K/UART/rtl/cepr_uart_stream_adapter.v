`timescale 1ns/1ps
`default_nettype none

// UART <-> CePrUgna byte-stream ready/valid adapter.
// A small FIFO absorbs UART ingress while the common LINK core is transmitting.
module cepr_uart_stream_adapter #(
    parameter integer FIFO_DEPTH = 512
)(
    input  wire       clk,
    input  wire       rst,
    input  wire       uart_rx_pin,
    output wire       uart_tx_pin,

    output wire [7:0] stream_rx_data,
    output wire       stream_rx_valid,
    input  wire       stream_rx_ready,

    input  wire [7:0] stream_tx_data,
    input  wire       stream_tx_valid,
    output wire       stream_tx_ready,

    output wire       session_up,
    output reg        overflow = 1'b0
);
    localparam integer PTR_W = 9; // FIFO_DEPTH is fixed to 512 in RC1 gate.

    wire [7:0] uart_rx_data;
    wire       uart_rx_valid;
    wire       uart_tx_ready;

    uart_rx_27m RX0(
        .clk(clk), .rst(rst), .rx(uart_rx_pin),
        .data(uart_rx_data), .valid(uart_rx_valid)
    );

    uart_tx_27m TX0(
        .clk(clk), .rst(rst), .data(stream_tx_data),
        .valid(stream_tx_valid), .ready(uart_tx_ready), .tx(uart_tx_pin)
    );

    reg [7:0] fifo [0:FIFO_DEPTH-1];
    reg [PTR_W-1:0] wr_ptr = {PTR_W{1'b0}};
    reg [PTR_W-1:0] rd_ptr = {PTR_W{1'b0}};
    reg [PTR_W:0] count = {(PTR_W+1){1'b0}};

    wire pop = (count != 0) && stream_rx_ready;
    wire push_room = (count < FIFO_DEPTH) || pop;
    wire push = uart_rx_valid && push_room;

    assign stream_rx_valid = (count != 0);
    assign stream_rx_data = fifo[rd_ptr];
    assign stream_tx_ready = uart_tx_ready;
    assign session_up = 1'b1;

    always @(posedge clk) begin
        if (rst) begin
            wr_ptr <= {PTR_W{1'b0}};
            rd_ptr <= {PTR_W{1'b0}};
            count <= {(PTR_W+1){1'b0}};
            overflow <= 1'b0;
        end else begin
            if (uart_rx_valid && !push_room)
                overflow <= 1'b1;

            if (push) begin
                fifo[wr_ptr] <= uart_rx_data;
                wr_ptr <= wr_ptr + {{(PTR_W-1){1'b0}},1'b1};
            end
            if (pop)
                rd_ptr <= rd_ptr + {{(PTR_W-1){1'b0}},1'b1};

            case ({push,pop})
                2'b10: count <= count + {{PTR_W{1'b0}},1'b1};
                2'b01: count <= count - {{PTR_W{1'b0}},1'b1};
                default: count <= count;
            endcase
        end
    end
endmodule

`default_nettype wire
