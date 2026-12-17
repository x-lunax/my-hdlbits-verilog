/* Situation
Create a circuit that has two 2-bit inputs A[1:0] and B[1:0], and produces an output z. 
The value of z should be 1 if A = B, otherwise z should be 0. 
*/
module top_module ( input [1:0] A, input [1:0] B, output z ); 
    
    assign z = 1'b1 ? (A==B) : 1'b0;

    // or
    // assign z = (A[1:0]==B[1:0]) 
    
	// Another option is to use a 16-entry truth table ( {A,B} is 4 bits, with 16 combinations ).
	// There are 4 rows with a 1 result.  0000, 0101, 1010, and 1111.
endmodule