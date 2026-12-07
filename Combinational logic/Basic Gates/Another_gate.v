/* Situation
Implement the circuit depcited in another_gate.png.
*/
module top_module (
    input in1,
    input in2,
    output out);
    
    assign out = in1&~in2;

endmodule