
//// shift-left-1 for jump instruction
//// input width: 26 bits
//// output width: 28 bits
//// fill the void with 0 after shifting
//// we don't need to shift in this case, because the address of the instructions
//// are addressed by words
//module shift_left_1 (

//    input [63:0] shift_in,
//	output [63:0] shift_out
//);
	
//	//assign shift_out[63:0]={shift_in[63:2],1'b0};
//	assign shift_out[63:0]= shift_in << 1'b1;
	
	
	
//endmodule

module shift_left_1 #(parameter DIM = 64)( // modulul unui shifter_left pe 1 bit

    input  [DIM-1:0] shift_in, // intrarea ce primeste valoarea imediata
	output [DIM-1:0] shift_out // iesirea ce da valoarea immediata dupa shift 
);
		
	assign shift_out = shift_in << 1'b1;
	
endmodule
