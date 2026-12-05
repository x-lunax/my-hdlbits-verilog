/* Situation
The hierarchy of modules is created by instantiating one module inside another.
Given the module, mod_a, create a top module that instantiates mod_a and routes its input/output ports

module mod_a ( input in1, input in2, output out );
    // Module body
endmodule
*/

module top_module ( input a, input b, output out );
    
    // Instantiation by position
    mod_a u_mod_a (a, b, out);

    // Instantiation by name
    mod_a instance2 ( 
        .out(out), 
        .in1(a), 
        .in2(b) 
    ); 
    
endmodule