// testbench for 4-tap, w-bit, unsigned averaging FIR filter
// ECE260A Lab 3 assignment   2025
module project_tb2_u;
  parameter           w     = 16;
  logic               clk   = 'b0,
                      reset = 'b1;
  logic  [w-1:0] a;
  wire   [w+1:0] s;
  wire signed[w+2:0] dif1;
  logic  [w+1:0] s_b1;
  logic  [w-1:0] ar, br, cr, dr;

  fir4rca_u #(.w(w)) f1(.*);

  always begin
    #5ns clk = 'b1;
    #5ns clk = 'b0;
  end

  initial begin
    $display("a   s  s_b  diff");
    #10ns reset = '0;
    for(int i = 0; i < 25; i++) begin
      a = $random;
      #8ns $displayh(a,,,,,s,,,,s_b1,,,,dif1);
      #2ns;
    end
    #50ns $stop;
  end

  always @(posedge clk)
    if(reset) begin :rst
      ar   <= 'b0;
      br   <= 'b0;
      cr   <= 'b0;
      dr   <= 'b0;
      s_b1 <= 'b0;
    end :rst
    else begin :run
      ar   <= a;
      br   <= ar;
      cr   <= br;
      dr   <= cr;
      s_b1 <= ar+br+cr+dr;
    end :run

  assign dif1 = s - s_b1;
endmodule