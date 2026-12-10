`timescale 1ns / 1ps
`default_nettype none
module tb_standalone;
    reg [7:0] ui_in;
    wire [7:0] uo_out, uio_out, uio_oe;
    reg [5:0] expected_product;
    reg [3:0] expected_digit;
    reg [7:0] expected_segments;
    integer switches;

    tt_um_songcy96_array_multiplier dut (
        .ui_in(ui_in), .uo_out(uo_out), .uio_in(8'h00),
        .uio_out(uio_out), .uio_oe(uio_oe),
        .ena(1'b1), .clk(1'b0), .rst_n(1'b1)
    );

    function [7:0] glyph;
        input [3:0] digit;
        begin
            // ROM packed from F (most significant byte) to 0 (least).
            glyph = 128'h71795e397c776f7f077d6d664f5b063f >> (8 * digit);
        end
    endfunction

    initial begin
        $dumpfile("output/standalone.vcd");
        $dumpvars(0, tb_standalone);
        for (switches = 0; switches < 256; switches = switches + 1) begin
            // Keep all four IN6/IN7 states for one operand pair together.
            ui_in = {switches[0], switches[1], switches[7:2]};
            expected_product = ui_in[2:0] * ui_in[5:3];
            expected_digit = ui_in[6]
                ? {2'b00, expected_product[5:4]} : expected_product[3:0];
            expected_segments = glyph(expected_digit);
            #10;
            if (uio_out !== {2'b00, expected_product})
                $fatal(1, "ui=%h: product expected %h, got %h",
                       ui_in, expected_product, uio_out);
            if (uio_oe !== 8'h3f)
                $fatal(1, "ui=%h: uio_oe expected 3f, got %h", ui_in, uio_oe);
            if (uo_out !== expected_segments)
                $fatal(1, "ui=%h: display digit %h expected %h, got %h",
                       ui_in, expected_digit, expected_segments, uo_out);
        end
        $display("PASS: 256 switch combinations, 64 operand pairs, both IN6 and IN7 states.");
        $finish;
    end
endmodule
`default_nettype wire
