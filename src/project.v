// SPDX-License-Identifier: Apache-2.0
`default_nettype none
module tt_um_songcy96_array_multiplier (
    input  wire [7:0] ui_in,
    output wire [7:0] uo_out,
    input  wire [7:0] uio_in,
    output wire [7:0] uio_out,
    output wire [7:0] uio_oe,
    input  wire       ena,
    input  wire       clk,
    input  wire       rst_n
);
    wire [2:0] a = ui_in[2:0];
    wire [2:0] b = ui_in[5:3];
    wire       display_select = ui_in[6];
    wire [5:0] product;
    wire [3:0] display_digit = display_select ? {2'b00, product[5:4]} : product[3:0];
    wire [6:0] segments;

    array_multiplier multiplier (.a(a), .b(b), .product(product));
    hex7seg decoder (.digit(display_digit), .segments(segments));

    assign uo_out  = {1'b0, segments};
    assign uio_out = {2'b00, product};
    assign uio_oe  = 8'b00111111;

    wire _unused = &{ui_in[7], uio_in, ena, clk, rst_n, 1'b0};
endmodule
`default_nettype wire
