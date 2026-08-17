//`timescale 1ns / 1ps
////////////////////////////////////////////////////////////////////////////////////
//// Company: 
//// Engineer: 
//// 
//// Create Date: 05/22/2025 09:25:48 PM
//// Design Name: 
//// Module Name: Add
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


//module Add
//(
//  input [63:0] A,
//  input [63:0] B,
//  output [63:0] SUM
//);

//  assign SUM = A + B;
//endmodule

module Add #(parameter DIM = 64)( // modulul unui sumator pe 64 de biti
  input [DIM-1:0] A, // intrarea A
  input [DIM-1:0] B, // intrarea B
  output [DIM-1:0] SUM // iesirea ce reprezinta suma intrarilor
);

  assign SUM = A + B;
  
endmodule

