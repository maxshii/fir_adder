// ECE260A Lab 3 - 3:2 CSA Tree + Gate-Level 16-bit Carry-Increment Adder
// keep the same input and output and the same input and output registers
module fir4rca_u #(parameter w = 16) (
  input                 clk,
                        reset,
  input         [w-1:0] a,
  output logic  [w+1:0] s
);
  // Delay pipeline for input a
  logic [w-1:0] ar, br, cr, dr;

  // ---------------------------------------------------------
  // Gate-level 16-bit Carry-Increment Adder (4-4-4-4 blocks)
  // Inlined as flat combinational logic via function automatic
  // ---------------------------------------------------------
  function automatic logic [16:0] cia_16 (
    input logic [15:0] x,
    input logic [15:0] y,
    input logic        c_in
  );
    logic [15:0] p, g;
    logic [3:0]  c0;
    logic [4:1]  c_group;
    logic [3:0]  c_cin0, s_cin0, pp;
    logic [16:0] res;
    int          i, base;

    p = x ^ y;
    g = x & y;

    // Group 0 (bits 3:0)
    c0[0] = g[0] | (p[0] & c_in);
    c0[1] = g[1] | (p[1] & c0[0]);
    c0[2] = g[2] | (p[2] & c0[1]);
    c0[3] = g[3] | (p[3] & c0[2]);

    res[0]     = p[0] ^ c_in;
    res[1]     = p[1] ^ c0[0];
    res[2]     = p[2] ^ c0[1];
    res[3]     = p[3] ^ c0[2];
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

      res[base]   = s_cin0[0] ^ c_group[i+1];
      res[base+1] = s_cin0[1] ^ (pp[0] & c_group[i+1]);
      res[base+2] = s_cin0[2] ^ (pp[1] & c_group[i+1]);
      res[base+3] = s_cin0[3] ^ (pp[2] & c_group[i+1]);

      c_group[i+2] = c_cin0[3] | (pp[3] & c_group[i+1]);
    end

    res[16] = c_group[4];
    return res;
  endfunction

  // ---------------------------------------------------------
  // 3:2 CSA Tree + Gate-Level CIA Final Adder
  // ---------------------------------------------------------
  logic [w-1:0] sum_abc;
  logic [w:0]   co_1;
  logic [w:0]   sum_co_d;
  logic [w-1:0] co_2;
  logic [w+1:0] sum;

  // Stage 1: 3:2 CSA on ar, br, cr
  always_comb begin
    co_1[0] = 1'b0;
    for (int i = 0; i < w; i++)
      {co_1[i+1], sum_abc[i]} = ar[i] + br[i] + cr[i];
  end

  // Stage 2: 3:2 CSA on sum_abc, dr, co_1
  always_comb begin
    {co_2[0], sum_co_d[0]} = sum_abc[0] + dr[0];
    for (int i = 1; i < w; i++)
      {co_2[i], sum_co_d[i]} = sum_abc[i] + dr[i] + co_1[i];
    sum_co_d[w] = co_1[w];
  end

  // Final CPA: bit 0 is already final; add upper 16 bits with gate-level CIA
  always_comb begin
    sum[0]     = sum_co_d[0];
    sum[w+1:1] = cia_16(sum_co_d[w:1], co_2, 1'b0);
  end

  // Sequential logic -- standardized for everyone
  always_ff @(posedge clk)
    if (reset) begin
      ar <= 'b0;
      br <= 'b0;
      cr <= 'b0;
      dr <= 'b0;
      s  <= 'b0;
    end else begin
      ar <= a;
      br <= ar;
      cr <= br;
      dr <= cr;
      s  <= sum;
    end
endmodule