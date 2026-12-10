`default_nettype none
module full_adder (
    input  wire x, y, cin,
    output wire sum, carry
);
    wire propagate, generate_carry, propagated_carry;

    xor (propagate, x, y);
    xor (sum, propagate, cin);
    and (generate_carry, x, y);
    and (propagated_carry, propagate, cin);
    or  (carry, generate_carry, propagated_carry);
endmodule
`default_nettype wire
