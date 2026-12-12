module cia_16 (
    input  logic [15:0] a,
    input  logic [15:0] b,
    input  logic        c_in,
    output logic [16:0] s
);
    logic [15:0] p, g;
    assign p = a ^ b;
    assign g = a & b;

    logic [4:1] c_group;

    // ---------------------------------------------------------
    // Group 0 (bits 3:0): 4-bit ripple with c_in
    // ---------------------------------------------------------
    logic [3:0] c0;
    assign c0[0] = g[0] | (p[0] & c_in);
    assign c0[1] = g[1] | (p[1] & c0[0]);
    assign c0[2] = g[2] | (p[2] & c0[1]);
    assign c0[3] = g[3] | (p[3] & c0[2]);

    assign s[0] = p[0] ^ c_in;
    assign s[1] = p[1] ^ c0[0];
    assign s[2] = p[2] ^ c0[1];
    assign s[3] = p[3] ^ c0[2];

    assign c_group[1] = c0[3];

    // ---------------------------------------------------------
    // Groups 1, 2, 3 (bits 7:4, 11:8, 15:12): 4-bit Carry-Increment
    // ---------------------------------------------------------
    genvar i;
    generate
        for (i = 0; i < 3; i++) begin : gen_cia_blocks
            localparam int BASE = 4 + i * 4;

            logic [3:0] c_cin0, s_cin0, pp;

            // Ripple carry chain assuming block c_in = 0
            assign c_cin0[0] = g[BASE];
            assign c_cin0[1] = g[BASE+1] | (p[BASE+1] & c_cin0[0]);
            assign c_cin0[2] = g[BASE+2] | (p[BASE+2] & c_cin0[1]);
            assign c_cin0[3] = g[BASE+3] | (p[BASE+3] & c_cin0[2]);

            // Tentative sums assuming block c_in = 0
            assign s_cin0[0] = p[BASE];
            assign s_cin0[1] = p[BASE+1] ^ c_cin0[0];
            assign s_cin0[2] = p[BASE+2] ^ c_cin0[1];
            assign s_cin0[3] = p[BASE+3] ^ c_cin0[2];

            // Precomputed propagate prefixes (incrementer carry enables)
            assign pp[0] = p[BASE];
            assign pp[1] = p[BASE] & p[BASE+1];
            assign pp[2] = pp[1] & p[BASE+2];
            assign pp[3] = pp[1] & (p[BASE+2] & p[BASE+3]);

            // Increment tentative sums when c_group arrives
            assign s[BASE]   = s_cin0[0] ^ c_group[i+1];
            assign s[BASE+1] = s_cin0[1] ^ (pp[0] & c_group[i+1]);
            assign s[BASE+2] = s_cin0[2] ^ (pp[1] & c_group[i+1]);
            assign s[BASE+3] = s_cin0[3] ^ (pp[2] & c_group[i+1]);

            // Block carry-out to next group
            assign c_group[i+2] = c_cin0[3] | (pp[3] & c_group[i+1]);
        end
    endgenerate

    // Final carry-out
    assign s[16] = c_group[4];
endmodule