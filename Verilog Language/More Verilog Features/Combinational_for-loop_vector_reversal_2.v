/* Situation
Given a 100-bit input vector [99:0], reverse its bit ordering. 
*/
module top_module #(
    parameter BIT_WIDTH = 100
)( 
    input [BIT_WIDTH-1:0] in,
    output [BIT_WIDTH-1:0] out
);

integer i; 
always @(*) begin
    for (i = 0; i < BIT_WIDTH; i = i + 1) begin
        out[i] = in[BIT_WIDTH - 1 - i];
  end
end

endmodule