/* Situation
Implement the circuit depicted by the simulation waveform in simple_circuit_b.png

The simulation waveforms gives you a truth table:
	y x   z
    0 0   1
	0 1   0
	1 0   0
	1 1   1 
*/
module top_module(
	input x,
	input y,
	output z);
  
	// Two minterms: 
	// assign z = (~x & ~y) | (x & y);
	// REMEMBER/NOTICE... This is a XNOR gate; 
	assign z = ~(x^y);

endmodule