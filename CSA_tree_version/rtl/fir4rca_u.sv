// ECE260A Lab 3 - 4:2 Carry-Save Adder (CSA) with behavioral final CPA
module fir4rca_u #(parameter w = 16) (
  input                 clk,
                        reset,
  input         [w-1:0] a,
  output logic  [w+1:0] s
);
  // Delay pipeline for input a
  logic [w-1:0] ar, br, cr, dr;

  // CSA tree signals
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

  // Final CPA: sum_co_d[w:0] + (co_2[w-1:0] << 1)
  always_comb
    sum = {1'b0, sum_co_d} + {1'b0, co_2, 1'b0};

  // Sequential logic -- standardized for everyone
  always_ff @(posedge clk)
    if (reset) begin
      ar <= '0;
      br <= '0;
      cr <= '0;
      dr <= '0;
      s  <= '0;
    end else begin
      ar <= a;
      br <= ar;
      cr <= br;
      dr <= cr;
      s  <= sum;
    end
endmodule