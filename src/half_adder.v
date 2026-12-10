`default_nettype none
module half_adder (
    input  wire x, y,
    output wire sum, carry
);
    xor (sum, x, y);
    and (carry, x, y);
endmodule
`default_nettype wire
