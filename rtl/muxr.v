////`timescale 1ns / 1ps
////////////////////////////////////////////////////////////////////////////////////
//// Company: 
//// Engineer: 
//// 
//// Create Date: 04/21/2025 06:28:56 PM
//// Design Name: 
//// Module Name: mux8_8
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



//module muxr(
//  input [63:0] din0,din1, din2,din3, din4 , din5 ,din6 ,din7,din8,din9, din10,din11, din12 , din13 ,din14 ,din15,din16,din17, din18,din19, din20 , din21 ,din22 ,din23,din24,din25, din26,din27, din28 , din29 ,din30 ,din31,
//  output reg [63:0] dout,
//  input[4:0] sel
//    );
  
// always@(din0,din1, din2,din3, din4 , din5 ,din6 ,din7,din8,din9, din10,din11, din12 , din13 ,din14 ,din15,din16,din17, din18,din19, din20 , din21 ,din22 ,din23,din24,din25, din26,din27, din28 , din29 ,din30 ,din31,sel)
//    case (sel)
//       5'b00000 : dout= din0;
//       5'b00001 : dout= din1;
//       5'b00010 : dout= din2;
//       5'b00011 : dout= din3;
//       5'b00100 : dout= din4;
//       5'b00101 : dout= din5;
//       5'b00110 : dout= din6;
//       5'b00111 : dout= din7;
//       5'b01000 : dout= din8;
//       5'b01001 : dout= din9;
//       5'b01010 : dout= din10;
//       5'b01011 : dout= din11;
//       5'b01100 : dout= din12;
//       5'b01101 : dout= din13;
//       5'b01110 : dout= din14;
//       5'b01111 : dout= din15;
//       5'b10000 : dout= din16;
//       5'b10001 : dout= din17;
//       5'b10010 : dout= din18;
//       5'b10011 : dout= din19;
//       5'b10100 : dout= din20;
//       5'b10101 : dout= din21;
//       5'b10110 : dout= din22;
//       5'b10111 : dout= din23;
//       5'b11000 : dout= din24;
//       5'b11001 : dout= din25;
//       5'b11010 : dout= din26;
//       5'b11011 : dout= din27;
//       5'b11100 : dout= din28;
//       5'b11101 : dout= din29;
//       5'b11110 : dout= din30;
//       5'b11111 : dout= din31;
//       default: dout=64'bx;
//    endcase
//endmodule

module muxr( // modulul unui multiplexor cu 32 de iesiri

  input [63:0] din0, din1, din2, din3, din4, din5, din6 ,din7 ,din8 ,din9 ,din10 ,din11 ,din12 ,din13 ,din14 ,din15 ,din16 ,din17 ,din18 ,din19 ,din20 ,din21 ,din22 ,din23 ,din24 ,din25 ,din26 ,din27 ,din28 ,din29 ,din30 ,din31 ,
  input[4:0] select, // semnalul de selectie a iesirii
  
  output reg [63:0] dout // iesirea demultiplexorului
 
    );
  
 always@(din0, din1, din2, din3, din4, din5, din6, din7, din8, din9, din10, din11, din12, din13, din14, din15, din16, din17, din18, din19, din20, din21, din22, din23, din24, din25, din26, din27, din28, din29, din30, din31, select)
    case (select) // selectarea intrarii dorite in functie de semnalul de selectie
    
       5'b00000 : dout = din0;
       5'b00001 : dout = din1;
       5'b00010 : dout = din2;
       5'b00011 : dout = din3;
       5'b00100 : dout = din4;
       5'b00101 : dout = din5;
       5'b00110 : dout = din6;
       5'b00111 : dout = din7;
       5'b01000 : dout = din8;
       5'b01001 : dout = din9;
       5'b01010 : dout = din10;
       5'b01011 : dout = din11;
       5'b01100 : dout = din12;
       5'b01101 : dout = din13;
       5'b01110 : dout = din14;
       5'b01111 : dout = din15;
       5'b10000 : dout = din16;
       5'b10001 : dout = din17;
       5'b10010 : dout = din18;
       5'b10011 : dout = din19;
       5'b10100 : dout = din20;
       5'b10101 : dout = din21;
       5'b10110 : dout = din22;
       5'b10111 : dout = din23;
       5'b11000 : dout = din24;
       5'b11001 : dout = din25;
       5'b11010 : dout = din26;
       5'b11011 : dout = din27;
       5'b11100 : dout = din28;
       5'b11101 : dout = din29;
       5'b11110 : dout = din30;
       5'b11111 : dout = din31;
       default  : dout = 64'bx;
       
    endcase
endmodule

