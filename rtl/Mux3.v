////`timescale 1ns / 1ps
////////////////////////////////////////////////////////////////////////////////////
//// Company: 
//// Engineer: 
//// 
//// Create Date: 05/23/2025 08:35:29 AM
//// Design Name: 
//// Module Name: Mux3
//// Project Name: 
//// Target Devices: 
//// Tool Versions: 
//// Description: 
//// 
//// Dependencies: 
//// 
//// Revision:
//// Revision 0.01 - File Created
//// Additional Comments:
//// 
////////////////////////////////////////////////////////////////////////////////////


//module Mux3(

//    input [1:0]    RWI,
//    input [63:0] memtoreg,
//    input [63:0] pc4,
//    input [63:0] pcimm12,
//    output reg [63:0] RegWrite

//);
//   always@(RWI,memtoreg,pc4,pcimm12)
//   case(RWI)
        
//        2'b00 : RegWrite = memtoreg;
//        2'b01 : RegWrite = pc4;
//        2'b10 : RegWrite = pcimm12;
//        default : RegWrite = 64'bx;
   
//   endcase

//endmodule

module Mux3( // modulul multiplexorului de la intrarea Write data a blocului de registrii ce determina ce se 

    input [1:0]    RWI, //semnalul de selectie care provine din control si are rolul de a decide ce se scrie in registrii
    input [63:0] memtoreg, // intrarea ce determina scriere valorii din memorie in registrii
    input [63:0] pc4, // intrarea ce determina salvarea adresei urmatiarei instructiuni (PC+4) in registrii
    input [63:0] pcimm12, // intrarea ce determina salvarea adresei instructiunii curente incrementata cu valoarea imediata shiftata cu 12 biti la stanga [PC + (imm << 12)]
    output reg [63:0] RegWrite // iesirea multiplexorului ce se conecteaza la intrarea din blocul de registri care determina ce se scrie pe un registru specificat
    

);

   always@(RWI,memtoreg,pc4,pcimm12) // always combinational
     case(RWI)
        
          2'b00 : RegWrite = memtoreg; 
          2'b01 : RegWrite = pc4;
          2'b10 : RegWrite = pcimm12;
          default : RegWrite = 64'bx;
   
   endcase

endmodule
