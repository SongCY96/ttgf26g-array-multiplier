`default_nettype none
module array_multiplier (
    input  wire [2:0] a, b,
    output wire [5:0] product
);
    wire [2:0] partial_b0, partial_b1, partial_b2;
    // First-row sums and carries, followed by the final-row carries.
    // Each suffix denotes the bit index of that sum or carry.
    wire s2, s3, c2, c3, c4, c3_final, c4_final;

    and (partial_b0[0], a[0], b[0]);
    and (partial_b0[1], a[1], b[0]);
    and (partial_b0[2], a[2], b[0]);
    and (partial_b1[0], a[0], b[1]);
    and (partial_b1[1], a[1], b[1]);
    and (partial_b1[2], a[2], b[1]);
    and (partial_b2[0], a[0], b[2]);
    and (partial_b2[1], a[1], b[2]);
    and (partial_b2[2], a[2], b[2]);

    assign product[0] = partial_b0[0];
    half_adder row1_w1 (.x(partial_b0[1]), .y(partial_b1[0]),
                       .sum(product[1]), .carry(c2));
    full_adder row1_w2 (.x(partial_b0[2]), .y(partial_b1[1]), .cin(c2),
                       .sum(s2), .carry(c3));
    half_adder row1_w3 (.x(partial_b1[2]), .y(c3),
                       .sum(s3), .carry(c4));

    half_adder row2_w2 (.x(partial_b2[0]), .y(s2),
                       .sum(product[2]), .carry(c3_final));
    full_adder row2_w3 (.x(partial_b2[1]), .y(s3), .cin(c3_final),
                       .sum(product[3]), .carry(c4_final));
    full_adder row2_w4 (.x(partial_b2[2]), .y(c4), .cin(c4_final),
                       .sum(product[4]), .carry(product[5]));
endmodule
`default_nettype wire
