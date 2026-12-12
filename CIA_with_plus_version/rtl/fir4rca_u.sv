// ECE260A Lab 3 - Behavioral (+) Carry-Increment Adder Tree
// keep the same input and output and the same input and output registers
module fir4rca_u #(parameter w = 16) (
  input                 clk,
                        reset,
  input         [w-1:0] a,
  output logic  [w+1:0] s
);
  // delay pipeline for input a
  logic [w-1:0] ar, br, cr, dr;

  // ---------------------------------------------------------
  // 16-bit Carry-Increment Adder using '+' (4-4-4-4 blocks)
  // ---------------------------------------------------------
  function automatic logic [16:0] cia_16 (
    input logic [15:0] x,
    input logic [15:0] y,
    input logic        c_in
  );
    logic [4:1]  c_grp;
    logic [3:0]  s0;
    logic        c0_out, inc_co;
    logic [16:0] res;

    // Group 0 (bits 3:0)
    {c_grp[1], res[3:0]} = x[3:0] + y[3:0] + c_in;

    // Groups 1, 2, 3 (bits 7:4, 11:8, 15:12)
    for (int i = 0; i < 3; i++) begin
      // 1) Add block assuming c_in = 0
      {c0_out, s0} = x[4 + i*4 +: 4] + y[4 + i*4 +: 4];
      // 2) Increment block sum by incoming group carry
      {inc_co, res[4 + i*4 +: 4]} = s0 + c_grp[i+1];
      // 3) Carry-out to next group
      c_grp[i+2] = c0_out | inc_co;
    end

    res[16] = c_grp[4];
    return res;
  endfunction

  // ---------------------------------------------------------
  // 17-bit Carry-Increment Adder using '+' (4-4-4-5 blocks)
  // ---------------------------------------------------------
  function automatic logic [17:0] cia_17 (
    input logic [16:0] x,
    input logic [16:0] y,
    input logic        c_in
  );
    logic [3:1]  c_grp;
    logic [3:0]  s0;
    logic [4:0]  s0_5;
    logic        c0_out, inc_co, c0_out5, inc_co5;
    logic [17:0] res;

    // Group 0 (bits 3:0)
    {c_grp[1], res[3:0]} = x[3:0] + y[3:0] + c_in;

    // Groups 1 & 2 (bits 7:4, 11:8)
    for (int i = 0; i < 2; i++) begin
      {c0_out, s0} = x[4 + i*4 +: 4] + y[4 + i*4 +: 4];
      {inc_co, res[4 + i*4 +: 4]} = s0 + c_grp[i+1];
      c_grp[i+2] = c0_out | inc_co;
    end

    // Group 3 (bits 16:12)
    {c0_out5, s0_5} = x[16:12] + y[16:12];
    {inc_co5, res[16:12]} = s0_5 + c_grp[3];
    res[17] = c0_out5 | inc_co5;

    return res;
  endfunction

  // ---------------------------------------------------------
  // COMBINATIONAL CIA TREE LOGIC
  // ---------------------------------------------------------
  logic [w  :0] cia1_s, cia2_s;
  logic [w+1:0] sum;

  always_comb begin
    cia1_s = cia_16(ar, br, 1'b0);
    cia2_s = cia_16(cr, dr, 1'b0);
    sum    = cia_17(cia1_s, cia2_s, 1'b0);
    // To test with a behavioral final add instead, replace the line above with:
    // sum = cia1_s + cia2_s;
  end

  // sequential logic -- standardized for everyone
  always_ff @(posedge clk)
    if (reset) begin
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