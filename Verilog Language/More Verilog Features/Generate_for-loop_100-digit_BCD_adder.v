/* Situation
You are provided with a BCD one-digit adder named bcd_fadd that adds two BCD digits and carry-in, and produces a sum and carry-out.

module bcd_fadd (
    input [3:0] a,
    input [3:0] b,
    input     cin,
    output   cout,
    output [3:0] sum );

Instantiate 100 copies of bcd_fadd to create a 100-digit BCD ripple-carry adder. 
Your adder should add two 100-digit BCD numbers (packed into 400-bit vectors) and a carry-in to produce a 100-digit sum and carry out. 
*/

module top_module( 
    input [399:0] a, b,
    input cin,
    output cout,
    output [399:0] sum );

    wire [100:0] carry;          // carry[0] = cin, carry[i+1] = carry out of digit i
    assign carry[0] = cin;
    assign cout = carry[100];

    genvar i;
    generate
        for (i = 0; i < 100; i = i + 1) begin: bcd_fadd_chain
            bcd_fadd u_fadd (
                .a(a[4*i +: 4]), // equiv to a[4*i + 3 : 4*i]
                .b(b[4*i +: 4]), // equiv to a[4*i + 3 : 4*i]
                .cin(carry[i]),  // starts with initial carry bit (cin)
                .cout(carry[i+1]), // the next carry bit is stored in the next position for the next round
                .sum(sum[4*i +: 4]) // equiv to a[4*i + 3 : 4*i]
            );
        end
    endgenerate

    // or instance array
    // bcd_fadd fa [99:0] (
    //     .a   (a),
    //     .b   (b),
    //     .cin (carry[99:0]),
    //     .cout(carry[100:1]),
    //     .sum (sum)
    // );

/*
When you declare an instance array, the tool compares the width of each port connection to the port's declared width and decides what to do:

            Connection width	                         --->                             Result
Equal to the port width	Broadcast:                       --->                   every instance gets the same signal
Equal to (number of instances × port width)	Sliced       --->                   each instance gets its own chunk
Anything else	                                         --->                   Width mismatch (error or warning, depending on the tool)

Applied to bcd_fadd, which has 4-bit a, b, sum and 1-bit cin, cout:
a, b, sum are 400 bits, which is 100 × 4, so they are sliced into 4-bit pieces.
c[99:0] and c[100:1] are 100 bits, which is 100 × 1, so they are sliced into single bits.
A lone 1-bit signal on cin would be broadcast to all 100 instances, which is not what you want for a ripple chain.
*/
endmodule