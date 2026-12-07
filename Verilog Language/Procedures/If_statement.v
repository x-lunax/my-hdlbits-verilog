/* Situation
Build a 2-to-1 mux that chooses between a and b. 
Choose b if both sel_b1 and sel_b2 are true. 
Otherwise, choose a. Do the same twice, once using assign statements and once using a procedural if statement.

sel_b1	sel_b2	out_assign
                out_always
  0	      0	        a
  0	      1	        a
  1	      0	        a
  1	      1	        b
*/
// synthesis verilog_input_version verilog_2001
module top_module(
    input a,
    input b,
    input sel_b1,
    input sel_b2,
    output wire out_assign,
    output reg out_always   ); 
    
    wire condition;
    
    assign condition = sel_b1 && sel_b2;
    assign out_assign = condition ? b : a;

    always @(*) begin
        case({ sel_b1,sel_b2 }) 
            2'b00: out_always = a;
            2'b01: out_always = a;
            2'b10: out_always = a;
            2'b11: out_always = b;
            default: out_always = 1'b0;
        endcase
    end
endmodule