
//module Mux(
//    input        select,
//    input [63:0] in0,
//    input [63:0] in1,
//    output reg [63:0] out

//);
   
//  //  assign out = (select == 0) ? in0 : in1;
//      always @( select, in0, in1)
//      case(select)
//       1'b0: out = in0;
//       1'b1: out = in1;
//       default: out = in0;
//     endcase
     
//endmodule

module Mux #(parameter DIM = 64)( // modulul unui multiplexor cu 2 intrari
    input        bit_select,  // bit de selectie a intrarii care sa se propage pe iesire
    input [DIM-1:0] input0,  // intrarea 0 a multiplexorului
    input [DIM-1:0] input1,  // intrarea 1 a multiplexorului
    output reg [DIM-1:0] output_mux  // iesirea multiplexorului

);
   
  
      always @( bit_select, input0, input1) // always combinational
      case(bit_select)  // case pentru determinarea intrarii care se propaga pe iesire
       1'b0: output_mux = input0; 
       1'b1: output_mux = input1;
       default: output_mux = input0;
     endcase
     
endmodule
