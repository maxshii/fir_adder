// ECE260A Lab 3 - Carry increment adder tree
// keep the same input and output and the same input and output registers
// change the combinational addition part to something more optimal
// refer to Fig. 11.42(a) in W&H
module fir4rca_u #(parameter w=16)(
  input                      clk,
                             reset,
  input         [w-1:0] a,
  output logic  [w+1:0] s);
// delay pipeline for input a
  logic         [w-1:0] ar, br, cr, dr;

function automatic logic [16:0] cia_16 (
        input logic [15:0] x,
        input logic [15:0] y,
        input logic        c_in
    );
        logic [15:0] p, g;
        logic [3:0]  c0;
        logic [4:1]  c_group;
        logic [3:0]  c_cin0, s_cin0, pp;
        logic [16:0] sum;
        int          i, base;

        p = x ^ y;
        g = x & y;

        // Group 0 (bits 3:0)
        c0[0] = g[0] | (p[0] & c_in);
        c0[1] = g[1] | (p[1] & c0[0]);
        c0[2] = g[2] | (p[2] & c0[1]);
        c0[3] = g[3] | (p[3] & c0[2]);

        sum[0] = p[0] ^ c_in;
        sum[1] = p[1] ^ c0[0];
        sum[2] = p[2] ^ c0[1];
        sum[3] = p[3] ^ c0[2];
        c_group[1] = c0[3];

        // Groups 1, 2, 3 (bits 7:4, 11:8, 15:12)
        for (i = 0; i < 3; i++) begin
            base = 4 + i * 4;

            c_cin0[0] = g[base];
            c_cin0[1] = g[base+1] | (p[base+1] & c_cin0[0]);
            c_cin0[2] = g[base+2] | (p[base+2] & c_cin0[1]);
            c_cin0[3] = g[base+3] | (p[base+3] & c_cin0[2]);

            s_cin0[0] = p[base];
            s_cin0[1] = p[base+1] ^ c_cin0[0];
            s_cin0[2] = p[base+2] ^ c_cin0[1];
            s_cin0[3] = p[base+3] ^ c_cin0[2];

            pp[0] = p[base];
            pp[1] = p[base] & p[base+1];
            pp[2] = pp[1] & p[base+2];
            pp[3] = pp[1] & (p[base+2] & p[base+3]);

            sum[base]   = s_cin0[0] ^ c_group[i+1];
            sum[base+1] = s_cin0[1] ^ (pp[0] & c_group[i+1]);
            sum[base+2] = s_cin0[2] ^ (pp[1] & c_group[i+1]);
            sum[base+3] = s_cin0[3] ^ (pp[2] & c_group[i+1]);

            c_group[i+2] = c_cin0[3] | (pp[3] & c_group[i+1]);
        end

        sum[16] = c_group[4];
        return sum;
    endfunction

    // ---------------------------------------------------------
    // 17-bit Carry-Increment Adder (inlined as flat logic)
    // ---------------------------------------------------------
    function automatic logic [17:0] cia_17 (
        input logic [16:0] x,
        input logic [16:0] y,
        input logic        c_in
    );
        logic [16:0] p, g;
        logic [3:0]  c0;
        logic [3:1]  c_group;
        logic [3:0]  c_cin0, s_cin0, pp;
        logic [4:0]  c3_cin0, s3_cin0, pp3;
        logic [17:0] sum;
        int          i, base;

        p = x ^ y;
        g = x & y;

        // Group 0 (bits 3:0)
        c0[0] = g[0] | (p[0] & c_in);
        c0[1] = g[1] | (p[1] & c0[0]);
        c0[2] = g[2] | (p[2] & c0[1]);
        c0[3] = g[3] | (p[3] & c0[2]);

        sum[0] = p[0] ^ c_in;
        sum[1] = p[1] ^ c0[0];
        sum[2] = p[2] ^ c0[1];
        sum[3] = p[3] ^ c0[2];
        c_group[1] = c0[3];

        // Groups 1 & 2 (bits 7:4, 11:8)
        for (i = 0; i < 2; i++) begin
            base = 4 + i * 4;

            c_cin0[0] = g[base];
            c_cin0[1] = g[base+1] | (p[base+1] & c_cin0[0]);
            c_cin0[2] = g[base+2] | (p[base+2] & c_cin0[1]);
            c_cin0[3] = g[base+3] | (p[base+3] & c_cin0[2]);

            s_cin0[0] = p[base];
            s_cin0[1] = p[base+1] ^ c_cin0[0];
            s_cin0[2] = p[base+2] ^ c_cin0[1];
            s_cin0[3] = p[base+3] ^ c_cin0[2];

            pp[0] = p[base];
            pp[1] = p[base] & p[base+1];
            pp[2] = pp[1] & p[base+2];
            pp[3] = pp[1] & (p[base+2] & p[base+3]);

            sum[base]   = s_cin0[0] ^ c_group[i+1];
            sum[base+1] = s_cin0[1] ^ (pp[0] & c_group[i+1]);
            sum[base+2] = s_cin0[2] ^ (pp[1] & c_group[i+1]);
            sum[base+3] = s_cin0[3] ^ (pp[2] & c_group[i+1]);

            c_group[i+2] = c_cin0[3] | (pp[3] & c_group[i+1]);
        end

        // Group 3 (bits 16:12) + final carry-out
        c3_cin0[0] = g[12];
        c3_cin0[1] = g[13] | (p[13] & c3_cin0[0]);
        c3_cin0[2] = g[14] | (p[14] & c3_cin0[1]);
        c3_cin0[3] = g[15] | (p[15] & c3_cin0[2]);
        c3_cin0[4] = g[16] | (p[16] & c3_cin0[3]);

        s3_cin0[0] = p[12];
        s3_cin0[1] = p[13] ^ c3_cin0[0];
        s3_cin0[2] = p[14] ^ c3_cin0[1];
        s3_cin0[3] = p[15] ^ c3_cin0[2];
        s3_cin0[4] = p[16] ^ c3_cin0[3];

        pp3[0] = p[12];
        pp3[1] = p[12] & p[13];
        pp3[2] = pp3[1] & p[14];
        pp3[3] = pp3[1] & (p[14] & p[15]);
        pp3[4] = pp3[3] & p[16];

        sum[12] = s3_cin0[0] ^ c_group[3];
        sum[13] = s3_cin0[1] ^ (pp3[0] & c_group[3]);
        sum[14] = s3_cin0[2] ^ (pp3[1] & c_group[3]);
        sum[15] = s3_cin0[3] ^ (pp3[2] & c_group[3]);
        sum[16] = s3_cin0[4] ^ (pp3[3] & c_group[3]);
        sum[17] = c3_cin0[4] | (pp3[4] & c_group[3]);

        return sum;
    endfunction

    // ---------------------------------------------------------
    // Calling the functions in your 4-tap FIR filter
    // ---------------------------------------------------------
    logic [w:0] sum_ab, sum_cd;
    logic [w+1:0] sum;

    // Combinational 3-adder CIA tree (completely flat)
    always_comb begin
        sum_ab   = cia_16(ar, br, 1'b0);
        sum_cd   = cia_16(cr, dr, 1'b0);
        sum = cia_17(sum_ab, sum_cd, 1'b0);
    end

// sequential logic -- standardized for everyone
  always_ff @(posedge clk)
    if(reset) begin
      ar <= 'b0;
      br <= 'b0;
      cr <= 'b0;
      dr <= 'b0;
      s  <= 'b0;
    end
    else begin
      ar <= a;
      br <= ar;
      cr <= br;
      dr <= cr;
      s  <= sum;
    end

endmodule
