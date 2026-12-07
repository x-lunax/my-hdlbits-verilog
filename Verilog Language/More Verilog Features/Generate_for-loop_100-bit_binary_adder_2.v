/* Situation
Create a 100-bit binary ripple-carry adder by instantiating 100 full adders. 
(You also need to write the full adder module, possibly by reusing your solution to fadd.)

The adder adds two 100-bit numbers and a carry-in to produce a 100-bit sum and carry out. 
To encourage you to actually instantiate full adders, also output the carry-out from each full adder in the ripple-carry adder. 
cout[99] is the final carry-out from the last full adder, and is the carry-out you usually see. 
*/

module fadd(
    input  a,
    input  b,
    input  cin,
    output cout,
    output sum
);
    assign sum  = a ^ b ^ cin;
    assign cout = (a & b) | (a & cin) | (b & cin);
endmodule

module top_module(
    input  [99:0] a, b,
    input         cin,
    output [99:0] cout,
    output [99:0] sum
);
    // First adder takes the external carry-in
    fadd fa0 (
        .a   (a[0]),
        .b   (b[0]),
        .cin (cin),
        .cout(cout[0]),
        .sum (sum[0])
    );

    // Remaining adders chain from the previous stage's carry-out
    genvar i;
    generate
        for (i = 1; i < 100; i = i + 1) begin : adder_chain
            fadd fa (
                .a   (a[i]),
                .b   (b[i]),
                .cin (cout[i-1]),
                .cout(cout[i]),
                .sum (sum[i])
            );
        end
    endgenerate

    integer i;
    always @(*) begin : adder chain
        for (i = 1; i < 100; i = i + 1) begin
            fadd fa (
                .a   (a[i]),
                .b   (b[i]),
                .cin (cout[i-1]),
                .cout(cout[i]),
                .sum (sum[i])
            ); 
        end
    end
endmodule