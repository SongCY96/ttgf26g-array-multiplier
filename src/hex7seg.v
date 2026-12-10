`default_nettype none
module hex7seg (
    input  wire [3:0] digit,
    output reg  [6:0] segments
);
    // Active-high segments in gfedcba order.
    always @* begin
        case (digit)
            4'h0: segments = 7'h3f;
            4'h1: segments = 7'h06;
            4'h2: segments = 7'h5b;
            4'h3: segments = 7'h4f;
            4'h4: segments = 7'h66;
            4'h5: segments = 7'h6d;
            4'h6: segments = 7'h7d;
            4'h7: segments = 7'h07;
            4'h8: segments = 7'h7f;
            4'h9: segments = 7'h6f;
            4'hA: segments = 7'h77;
            4'hB: segments = 7'h7c;
            4'hC: segments = 7'h39;
            4'hD: segments = 7'h5e;
            4'hE: segments = 7'h79;
            4'hF: segments = 7'h71;
            default: segments = 7'h00;
        endcase
    end
endmodule
`default_nettype wire
