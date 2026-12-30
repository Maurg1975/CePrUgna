`timescale 1ns/1ps
`default_nettype none
// SPDX-License-Identifier: CERN-OHL-P-2.0
// Host at nominal 115200 baud. Drive and sample only the external UART pins.
module tb_uart_boot;
    localparam realtime BIT_NS = 1.0e9 / 115200;
    reg clk = 0, reset = 1, rx = 1;
    wire tx;
    always #(0.5e9/27000000) clk = ~clk;
    tangnano20k_uart_top dut(.Clock(clk), .KEY_S2(reset), .UART_RX(rx), .UART_TX(tx));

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
    reg [63:0] tail = 0;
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
        tail = {tail[55:0], received};
    end

    reg [7:0] image [0:511];
    reg [15:0] sum = 0;
    integer fd, size, i;
    initial begin
        fd = $fopen("boundary.bin", "rb");
        if (!fd) $fatal(1, "missing boundary.bin");
        size = $fread(image, fd);
        $fclose(fd);
        if (size < 1 || size >= 512) $fatal(1, "bad diagnostic size");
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
        wait (tail[55:0] == {"R4 OK",16'h0d0a});
        if (dut.uart_overflow || dut.mmio_overrun) $fatal(1, "UART overrun");
        $display("PASS UART 115200 CPR4");
        $finish;
    end
    initial #70000000 $fatal(1, "UART timeout");
endmodule
`default_nettype wire
