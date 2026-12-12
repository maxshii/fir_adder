// ECE260A Lab 3 - Carry increment adder tree
// keep the same input and output and the same input and output registers
// change the combinational addition part to something more optimal
// refer to Fig. 11.42(a) in W&H
module fir_4_cia_tree #(parameter w=16)(
  input                      clk,
                             reset,
  input         [w-1:0] a,
  output logic  [w+1:0] s);
// delay pipeline for input a
  logic         [w-1:0] ar, br, cr, dr;

// carry increment adder tree
  wire [w:0] sum0, sum1;
  wire [w+1:0] sum;

  cia_16 adder0 (
    .a(ar),
    .b(br),
    .c_in(1'b0),
    .s(sum0)
  );

  cia_16 adder1 (
    .a(cr),
    .b(dr),
    .c_in(1'b0),
    .s(sum1)
  );

  cia_17 adder2 (
    .a(sum0),
    .b(sum1),
    .c_in(1'b0),
    .s(sum)
  );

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
