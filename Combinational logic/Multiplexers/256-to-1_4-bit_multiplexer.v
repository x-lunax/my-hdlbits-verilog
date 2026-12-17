/* Situation
Create a 4-bit wide, 256-to-1 multiplexer. 
The 256 4-bit inputs are all packed into a single 1024-bit input vector. 

sel=0 should select bits in[3:0], sel=1 selects bits in[7:4], sel=2 selects bits in[11:8], etc. 
*/
module top_module( 
    input [1023:0] in,
    input [7:0] sel,
    output [3:0] out );

    // Directly slices 4 bits starting at (sel * 4)
    // The +: operator is a part-select operator that allows you to specify a starting index and a width. in[start_index +: width] 
    // For example, in[sel*4 +: 4] means "select 4 bits starting from index sel*4".
    assign out = in[sel*4 +: 4];

    /* Using For Loop
    integer i;
    always @(*) begin
        out = 4'b0; // Prevents inferred latches
        for (i = 0; i < 2**8; i = i + 1) begin
            if (sel == i) begin
                out = in[i*4 +: 4]
            end
        end
    end
    */
endmodule
