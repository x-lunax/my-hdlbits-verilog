/* Situation
One drawback of the ripple carry adder (See Adder2.v) is that the delay for an adder to compute the carry out (from the carry-in, in the worst case) is fairly slow, ...
... and the second-stage adder cannot begin computing its carry-out until the first-stage adder has finished. 
This makes the adder slow. 

One improvement is a carry-select adder. 
The first-stage adder is the same as before, but we duplicate the second-stage adder, one assuming carry-in=0 and one assuming carry-in=1, ...
... then using a fast 2-to-1 multiplexer to select which result happened to be correct.

In this exercise, you are provided with the same module add16 as the previous exercise, which adds two 16-bit numbers with carry-in and produces a carry-out and 16-bit sum. 
You must instantiate three of these to build the carry-select adder, using your own 16-bit 2-to-1 multiplexer.
Connect the modules together as shown in the diagram. The provided module add16 has the following declaration:
module add16 ( input[15:0] a, input[15:0] b, input cin, output[15:0] sum, output cout );

Please see carry-select_adder.png for the diagram
*/

module top_module(
    input [31:0] a,
    input [31:0] b,
    output [31:0] sum
);
// Given: module add16 ( input[15:0] a, input[15:0] b, input cin, output[15:0] sum, output cout );
    wire [15:0] sum_hi, sum_lo, sum_cin0, sum_cin1;
    wire sel;

    add16 u1_add16 ( 
        .a(a[15:0]), 
        .b(b[15:0]), 
        .cin(1'b0), 
        .sum(sum_lo), 
        .cout(sel) 
    );

    add16 u2_add16 ( 
        .a(a[31:16]), 
        .b(b[31:16]), 
        .cin(1'b0), 
        .sum(sum_cin0), 
        .cout() 
    );

    add16 u3_add16 ( 
        .a(a[31:16]), 
        .b(b[31:16]), 
        .cin(1'b1), 
        .sum(sum_cin1), 
        .cout() 
    );
    
    assign sum = { sum_hi,sum_lo };

    always @(*) begin
        case(sel)
            1'b0: sum_hi = sum_cin0;
            1'b1: sum_hi = sum_cin1;
            default: sum_hi = 16'b0000_0000_0000_0000;   
        endcase
    end
endmodule