/* Situation
Build a circuit that has one 3-bit input, then outputs the same vector, and also splits it into three separate 1-bit outputs
*/

module top_module ( 
    input wire [2:0] vec,
    output wire [2:0] outv,
    output wire o2,
    output wire o1,
    output wire o0  ); // Module body starts after module declaration

    assign outv = vec;
    assign {o2, o1, o0} = vec; 

    // or
    // assign o2 = vec[2];
    // assign o1 = vec[1];
    // assign o0 = vec[0];
    
endmodule