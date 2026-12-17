/* Situation
Create a combinational circuit that implements the following truth table. 
Row 	   Inputs 	        Outputs
number    x3   x2   x1 	     f
0 	       0    0 	0 	     0
1 	       0	0 	1 	     0
2 	       0	1 	0 	     1
3 	       0	1 	1 	     1
4 	       1	0 	0 	     0
5 	       1	0 	1 	     1
6 	       1	1 	0 	     0
7 	       1	1 	1 	     1 

See notes for truth table and simplification.
*/
module top_module (
	input x3,
	input x2,
	input x1,
	output f
);
	// Starting BOolean Expression
	// assign f = ( ~x3 & x2 & ~x1 ) | ( ~x3 & x2 & x1 ) |( x3 & ~x2 & x1 ) |( x3 & x2 & x1 ) ;
				
	// It can be simplified, by boolean algebra or Karnaugh maps.
	// assign f = (~x3 & x2) | (x3 & x1);
	
	// Can be simplified into a 2-to-1 mux, selected by x3:
	assign f = x3 ? x1 : x2;
	
endmodule