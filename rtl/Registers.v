////`timescale 1ns / 1ps
////////////////////////////////////////////////////////////////////////////////////
//// Company: none
//// Engineer: Halip Cosmin
//// 
//// Create Date: 04/21/2025 06:26:45 PM
//// Design Name: File Registers
//// Module Name: Registers_V2
//// Project Name: Risc-V
//// Target Devices: FPGA
//// Tool Versions: 2024.2
//// Description: 
//// 
//// Dependencies: 
//// 
//// Revision:
//// Revision 0.01 - File Created
//// Additional Comments:
//// 
////////////////////////////////////////////////////////////////////////////////////


//module Registers #(parameter DIMR = 64, RGNR=5, NRREG=32)(
//    input RegWrite, Rst, Clk,
//    input [DIMR-1:0] WD,
//    input [RGNR-1:0] WR, RR1, RR2,
//    output  [DIMR-1:0] RD1, RD2
//);

//    wire [NRREG-1:0] tmpLd;
//    wire [DIMR-1:0] tmpD [0:31];
// //   always@()
// //      tmpLd [0] = 0; 
//      generate
//        genvar c ;
//        for (c = 0; c <= 31; c = c + 1) begin
//        if(c==0) begin
//        singlereg64 x0(
//                .load(0),
//                .clk(Clk),
//                .rst(Rst),
//                .in(WD),
//                .out(tmpD[c])
//            );
//        end
        
//      else  
//        begin
//            singlereg64 xR(
//                .load(tmpLd[c]),
//                .clk(Clk),
//                .rst(Rst),
//                .in(WD),
//                .out(tmpD[c])
//            );
//        end
//        end
//    endgenerate  
     
//    dmuxr Dmux (
//        .sel(WR),
//        .dout(tmpLd),
//        .din(RegWrite)
//    );
             
//    muxr Mux1(
//        .sel(RR1),
//        .dout(RD1),
//        .din0(tmpD[0]),
//        .din1(tmpD[1]),
//        .din2(tmpD[2]),
//        .din3(tmpD[3]),
//        .din4(tmpD[4]),
//        .din5(tmpD[5]),
//        .din6(tmpD[6]),
//        .din7(tmpD[7]),
//        .din8(tmpD[8]),
//        .din9(tmpD[9]),
//        .din10(tmpD[10]),
//        .din11(tmpD[11]),
//        .din12(tmpD[12]),
//        .din13(tmpD[13]),
//        .din14(tmpD[14]),
//        .din15(tmpD[15]),
//        .din16(tmpD[16]),
//        .din17(tmpD[17]),
//        .din18(tmpD[18]),
//        .din19(tmpD[19]),
//        .din20(tmpD[20]),
//        .din21(tmpD[21]),
//        .din22(tmpD[22]),
//        .din23(tmpD[23]),
//        .din24(tmpD[24]),
//        .din25(tmpD[25]),
//        .din26(tmpD[26]),
//        .din27(tmpD[27]),
//        .din28(tmpD[28]),
//        .din29(tmpD[29]),
//        .din30(tmpD[30]),
//        .din31(tmpD[31])
//    );
              
//    muxr Mux2(
//        .sel(RR2),
//        .dout(RD2),
//        .din0(tmpD[0]),
//        .din1(tmpD[1]),
//        .din2(tmpD[2]),
//        .din3(tmpD[3]),
//        .din4(tmpD[4]),
//        .din5(tmpD[5]),
//        .din6(tmpD[6]),
//        .din7(tmpD[7]),
//        .din8(tmpD[8]),
//        .din9(tmpD[9]),
//        .din10(tmpD[10]),
//        .din11(tmpD[11]),
//        .din12(tmpD[12]),
//        .din13(tmpD[13]),
//        .din14(tmpD[14]),
//        .din15(tmpD[15]),
//        .din16(tmpD[16]),
//        .din17(tmpD[17]),
//        .din18(tmpD[18]),
//        .din19(tmpD[19]),
//        .din20(tmpD[20]),
//        .din21(tmpD[21]),
//        .din22(tmpD[22]),
//        .din23(tmpD[23]),
//        .din24(tmpD[24]),
//        .din25(tmpD[25]),
//        .din26(tmpD[26]),
//        .din27(tmpD[27]),
//        .din28(tmpD[28]),
//        .din29(tmpD[29]),
//        .din30(tmpD[30]),
//        .din31(tmpD[31])
//    );
     

//endmodule

module Registers #(parameter DIMR = 64, RGNR=5, NRREG=32)( //modulul unui registru pe 64 de biti
    input RegWrite, // semnalul de scriere in registru
    input Rst, Clk, // semnalele de reset si clock
    input [DIMR-1:0] WD, // intrarea in care scriem datele ce vrem scrise in registrii
    input [RGNR-1:0] WR, // intrarea ce detremina ce registru este scris
    input [RGNR-1:0] RR1, RR2, // intrarile pe care se scriu adresele registrilor selectati prin intermediul instructiunii
    output  [DIMR-1:0] RD1, RD2 // iesirile pe care se afla valorile de pe registrii selectati
);

    wire [NRREG-1:0] Dmux_reg; // semnalul ce leaga demultiplexorul de registrii
    wire [DIMR-1:0] reg_Mux [0:31]; // semnalul ce leaga registrii de cele 2 multiplexoare de la iesire
 
      generate // genereaza cei 32 de registrii
        genvar c ;
        for (c = 0; c <= 31; c = c + 1) begin
        if(c==0) begin // primul registru are mereu valoarea 0
        singlereg64 x0(
                .load(0),
                .clk(Clk),
                .rst(Rst),
                .in(WD),
                .out(reg_Mux[c])
            );
        end
        
      else  
        begin
            singlereg64 xR(
                .load(Dmux_reg[c]),
                .clk(Clk),
                .rst(Rst),
                .in(WD),
                .out(reg_Mux[c])
            );
        end
        end
    endgenerate  
     
    dmuxr Dmux ( // modulul demultiplexorului, ci acesta alegem ce registru este scirs
        .select(WR),
        .dout(Dmux_reg),
        .din(RegWrite)
    );
             
    muxr Mux1( // modulul multiplexorului pentru iesirea RD1
        .select(RR1),
        .dout(RD1),
        .din0(reg_Mux[0]),
        .din1(reg_Mux[1]),
        .din2(reg_Mux[2]),
        .din3(reg_Mux[3]),
        .din4(reg_Mux[4]),
        .din5(reg_Mux[5]),
        .din6(reg_Mux[6]),
        .din7(reg_Mux[7]),
        .din8(reg_Mux[8]),
        .din9(reg_Mux[9]),
        .din10(reg_Mux[10]),
        .din11(reg_Mux[11]),
        .din12(reg_Mux[12]),
        .din13(reg_Mux[13]),
        .din14(reg_Mux[14]),
        .din15(reg_Mux[15]),
        .din16(reg_Mux[16]),
        .din17(reg_Mux[17]),
        .din18(reg_Mux[18]),
        .din19(reg_Mux[19]),
        .din20(reg_Mux[20]),
        .din21(reg_Mux[21]),
        .din22(reg_Mux[22]),
        .din23(reg_Mux[23]),
        .din24(reg_Mux[24]),
        .din25(reg_Mux[25]),
        .din26(reg_Mux[26]),
        .din27(reg_Mux[27]),
        .din28(reg_Mux[28]),
        .din29(reg_Mux[29]),
        .din30(reg_Mux[30]),
        .din31(reg_Mux[31])
    );
              
    muxr Mux2( // modulul multiplexorului pentru iesirea RD2
        .select(RR2),
        .dout(RD2),
        .din0(reg_Mux[0]),
        .din1(reg_Mux[1]),
        .din2(reg_Mux[2]),
        .din3(reg_Mux[3]),
        .din4(reg_Mux[4]),
        .din5(reg_Mux[5]),
        .din6(reg_Mux[6]),
        .din7(reg_Mux[7]),
        .din8(reg_Mux[8]),
        .din9(reg_Mux[9]),
        .din10(reg_Mux[10]),
        .din11(reg_Mux[11]),
        .din12(reg_Mux[12]),
        .din13(reg_Mux[13]),
        .din14(reg_Mux[14]),
        .din15(reg_Mux[15]),
        .din16(reg_Mux[16]),
        .din17(reg_Mux[17]),
        .din18(reg_Mux[18]),
        .din19(reg_Mux[19]),
        .din20(reg_Mux[20]),
        .din21(reg_Mux[21]),
        .din22(reg_Mux[22]),
        .din23(reg_Mux[23]),
        .din24(reg_Mux[24]),
        .din25(reg_Mux[25]),
        .din26(reg_Mux[26]),
        .din27(reg_Mux[27]),
        .din28(reg_Mux[28]),
        .din29(reg_Mux[29]),
        .din30(reg_Mux[30]),
        .din31(reg_Mux[31])
    );
     

endmodule
