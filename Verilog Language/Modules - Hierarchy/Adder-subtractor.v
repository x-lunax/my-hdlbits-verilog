/* Situation

An adder-subtractor can be built from an adder by optionally negating one of the inputs, which is equivalent to inverting the input then adding 1. 
The net result is a circuit that can do two operations: (a + b + 0) and (a + ~b + 1). See Wikipedia if you want a more detailed explanation of how this circuit works.

You are provided with a 16-bit adder module, which you need to instantiate twice:
module add16 ( input[15:0] a, input[15:0] b, input cin, output[15:0] sum, output cout );

Use a 32-bit wide XOR gate to invert the b input whenever sub is 1. (This can also be viewed as b[31:0] XORed with sub replicated 32 times. See replication operator.). 
Also connect the sub input to the carry-in of the adder.

Build the curcuit depicted in the diagram "Adder-subtractor.png".
*/

module top_module(
    input [31:0] a,
    input [31:0] b,
    input sub,
    output [31:0] sum
);
// Given: module add16 ( input[15:0] a, input[15:0] b, input cin, output[15:0] sum, output cout );
    wire [31:0] bin;
    wire [15:0] sum_hi, sum_lo;
    wire cout_lo;
    
// An XOR gate can also be viewed as a programmable inverter, where one input controls whether the other should be inverted. 
// Both XOR gate methods are able to be used here

    // Programable inverter Implementation (2x1 Mux)
    always @(*) begin
        case(sub)
            1'b0: bin = b;
            1'b1: bin = ~b;
            default: bin = 1'b0;
        endcase
    end

    // XOR Gate Implementation
    // assign bin = b ^ { 32{sub} };
    
    add16 u1_add16 (  
        .a(a[15:0]), 
        .b(bin[15:0]), 
        .cin(sub), 
        .sum(sum_lo), 
        .cout(cout_lo) 
    );

    add16 u2_add16 ( 
        .a(a[31:16]), 
        .b(bin[31:16]), 
        .cin(cout_lo), 
        .sum(sum_hi), 
        .cout() 
    );
    
    assign sum = { sum_hi, sum_lo };
    
endmodule