/* Situation
See Simple_circuit_A.v and Simple_circuit_B.v
The top-level design consists of two instantiations each of subcircuits A and B, as shown below.
Please see combine_circuits_a&b.png for the diagram and implement the circuit.
*/
module top_module (input x, input y, output z);
    
    wire a1, a2, b1, b2;
    
    A u_A1(.x(x),
           .y(y),
           .z(a1)
          );
    
    B u_B1(.x(x),
           .y(y),
           .z(b1)
          );
    
    A u_A2(.x(x),
           .y(y),
           .z(a2)
          );
    
    B u_B2(.x(x),
           .y(y),
           .z(b2)
          );
    
    assign z = (a1|b1) ^ (a2&b2);
    
endmodule

module A (input x, input y, output z);

    assign z = (x^y) && x;
    
endmodule

module B (
	input x,
	input y,
	output z);
  
	// Two minterms: 
	// assign z = (~x & ~y) | (x & y);
	// REMEMBER/NOTICE... This is a XNOR gate; 
	assign z = ~(x^y);

endmodule