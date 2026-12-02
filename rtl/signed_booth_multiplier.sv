module signed_booth_multiplier(
  input logic clk, reset, start,
  input logic signed [3:0] a, b,
  output logic signed [7:0] product, output logic busy, done
);
  logic signed [4:0] acc, multiplicand, adjusted;
  logic [3:0] multiplier; logic previous; logic [2:0] count;
  logic signed [9:0] shifted;
  always_comb begin
    case ({multiplier[0],previous})
      2'b01: adjusted = acc + multiplicand;
      2'b10: adjusted = acc - multiplicand;
      default: adjusted = acc;
    endcase
    shifted = $signed({adjusted,multiplier,previous}) >>> 1;
  end
  always_ff @(posedge clk) begin
    done <= 0;
    if (reset) begin busy <= 0; product <= 0; acc<=0; multiplier<=0; previous<=0; count<=0; end
    else if (!busy && start) begin
      multiplicand <= a; multiplier <= b; acc <= 0; previous <= 0; count <= 4; busy <= 1;
    end else if (busy) begin
      {acc,multiplier,previous} <= shifted; count <= count-1;
      if (count==1) begin product <= shifted[8:1]; busy <= 0; done <= 1; end
    end
  end
endmodule
