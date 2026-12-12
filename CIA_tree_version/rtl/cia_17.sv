module cia_17 (
    input  logic [16:0] a,
    input  logic [16:0] b,
    input  logic        c_in,
    output logic [17:0] s
);
    logic [16:0] p, g;
    assign p = a ^ b;
    assign g = a & b;

    logic [3:1] c_group;

    // ---------------------------------------------------------
    // Group 0 (bits 3:0): Standard ripple with c_in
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
    // Groups 1 & 2 (bits 7:4 and 11:8): 4-bit Carry-Increment
    // ---------------------------------------------------------
    genvar i;
    generate
        for (i = 0; i < 2; i++) begin : gen_mid_blocks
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

    // ---------------------------------------------------------
    // Group 3 (bits 16:12): 5-bit Carry-Increment + final carry
    // ---------------------------------------------------------
    logic [4:0] c3_cin0, s3_cin0, pp3;

    assign c3_cin0[0] = g[12];
    assign c3_cin0[1] = g[13] | (p[13] & c3_cin0[0]);
    assign c3_cin0[2] = g[14] | (p[14] & c3_cin0[1]);
    assign c3_cin0[3] = g[15] | (p[15] & c3_cin0[2]);
    assign c3_cin0[4] = g[16] | (p[16] & c3_cin0[3]);

    assign s3_cin0[0] = p[12];
    assign s3_cin0[1] = p[13] ^ c3_cin0[0];
    assign s3_cin0[2] = p[14] ^ c3_cin0[1];
    assign s3_cin0[3] = p[15] ^ c3_cin0[2];
    assign s3_cin0[4] = p[16] ^ c3_cin0[3];

    assign pp3[0] = p[12];
    assign pp3[1] = p[12] & p[13];
    assign pp3[2] = pp3[1] & p[14];
    assign pp3[3] = pp3[1] & (p[14] & p[15]);
    assign pp3[4] = pp3[3] & p[16];

    assign s[12] = s3_cin0[0] ^ c_group[3];
    assign s[13] = s3_cin0[1] ^ (pp3[0] & c_group[3]);
    assign s[14] = s3_cin0[2] ^ (pp3[1] & c_group[3]);
    assign s[15] = s3_cin0[3] ^ (pp3[2] & c_group[3]);
    assign s[16] = s3_cin0[4] ^ (pp3[3] & c_group[3]);
    assign s[17] = c3_cin0[4] | (pp3[4] & c_group[3]);
endmodule