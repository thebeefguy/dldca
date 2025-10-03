module ShiftRows(
    input  [63:0] currentState ,
    output [63:0] nextState    
);

    assign nextState[15:0]=currentState[15:0];
    //row 2
    assign nextState[31:20]=currentState[27:16];
    assign nextState[19:16]=currentState[31:28];
    //row 3
    assign nextState[39:32]=currentState[47:40];
    assign nextState[47:40]=currentState[39:32];
    //row 4
    assign nextState[59:48]=currentState[63:52];
    assign nextState[63:60]=currentState[51:48];
   
endmodule
