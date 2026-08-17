/*`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/23/2025 09:06:12 AM
// Design Name: 
// Module Name: RISC_V_TOP
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module RISC_V_TOP(
    input clk,rst, 
    input [31:0] Instruction,
    input [63:0] Read_data,
    output [63:0] PCout, Address,Imm,RD1,RD2,RD2_Imm, ALU_result, Data_mux_out,
    output  zero, branch, jump, jalr, ALUsrc, MR, MW, MREG, RegWrite,
    output [2:0] MS,
    output [1:0] RWI
    );
    
   // wire [63:0] Imm, RD1,RD2, RD2_Imm,
    wire [63:0]RVOUT, WD, RD;
   //  wire RegWrite;
     wire [63:0] aluout;
   // wire [31:0] instruction;
  //  wire zero, branch, jump, jalr, ALUsrc, MR, MW, MREG;
 //   wire [2:0] MS;
  //  wire [1:0] RWI;
    assign Data_mux_out = RVOUT;
   // assign Read_data = RD;
   // assign Instruction = instruction;
    assign ALU_result = aluout;
    
    
    
    
    
    PC_sistem PC_sistem (
    
    .clk(clk),
    .rst(rst),
    .inshift(Imm),
    .zero(zero),
    .Branch(branch),
    .Jump(jump),
    .Jalr(jalr),
    .aluout(aluout),
    .address(Address),
    .PCout(PCout)
     
    );
    
    Registers Registers(
    
     .RegWrite(RegWrite), 
     .Rst(rst), 
     .Clk(clk),
     .WD(WD),
     .WR(Instruction[11:7]), 
     .RR1(Instruction[19:15]), 
     .RR2(Instruction[24:20]),
     .RD1(RD1), 
     .RD2(RD2)
    
    
    );
   ALU_sistem ALU_sistem(
    .opcode_f3({Instruction[14:12],Instruction[6:0]}),
    .RegWrite(RegWrite),
    .MemRead(MR),
    .MemWrite(MW),
    .MemtoReg(MREG),
    .ALUSrc(ALUsrc),
    .Branch(branch),
    .Jump(jump),
    .MemSize(MS),
    .JALR(jalr),
    .RegWriteIn(RWI),
    .instrf3f7b5({Instruction[25],Instruction[30],Instruction[14:12]}),
    .RD1(RD1),  
    .RD2_Imm(RD2_Imm), 
    .ALU_result(aluout), 
    .Zero(zero)
    );
    
//    Mems Mems(

//    .clk(rst),
//    .rst(clk),       
//    .memWrite(MW),
//    .memRead(MR),
//    .memSize(MS),
//    .address(aluout),
//    .Write_data(RD2),
//    .Read_data(RD),
//    .PC(PCout),
//    .Instruction(instruction)

//    );
    
    
    Mux3 Mux_reg(

    .RWI(RWI),
    .memtoreg(RVOUT),
    .pc4(PCout+64'd4),
    .pcimm12(PCout+RVOUT),
    .RegWrite(WD)

);



    ImmGen ImmGen (

    .instr(Instruction),  
    .imm_out(Imm)
   
);

   Mux Mux_ALU (
   
    .select(ALUsrc),
    .in0(RD2),
    .in1(Imm),
    .out(RD2_Imm)
       
   );
   
      Mux Mux_Data (
   
    .select(MREG),
    .in0(aluout),
    .in1(Read_data),
    .out(RVOUT)
       
   );
    
endmodule
*/


module RISC_V_TOP( // modulul procesorului RISC V fara memoriile de date si instructiuni atasate

    input clk,rst, // semnalele de clock si reset
    input [31:0] Instruction, // intrare conectata la memoria de instructiuni
    input [63:0] Read_data, // intrare conectata la memoria de date
    input  [63:0] Outside_instr, // semnalul prin care introducem o instructiune la alegere sa fie executata
    input         Instr_dec, // bitul ce determina selectia instructiunii alese in loc sa se ia urmatoarea instructiune
   
    // semnale de iesire folositoare in verifivarea procesorului
    output [63:0] PCout, Address,Imm,RD1,RD2,RD2_Imm, ALU_result, Data_mux_out,
    output  zero, branch, jump, jalr, ALUsrc, MR, MW, MREG, RegWrite,
    output [2:0] MS,
    output [1:0] RWI
    
    );
    
    // semnale pentru conectare a blocurilor
     wire [63:0]RVOUT, WD, RD; 
     wire [63:0] aluout;

  
    assign Data_mux_out = RVOUT; // iesirea din multiplexorul folosit pentru a decide daca se scrie in registru valoarea din memorie sau de l iesirea lui ALU  
    assign ALU_result = aluout; // semnalul de la iesirea modulului ALU
      
    PC_sistem PC_sistem ( // modulul sistemului ce calculeaza urmatoarea instructiune
    
      .clk(clk),
      .rst(rst),
      .Outside_instr(Outside_instr),
      .Instr_dec(Instr_dec),
      .inshift(Imm),
      .zero(zero),
      .Branch(branch),
      .Jump(jump),
      .Jalr(jalr),
      .aluout(aluout),
      .address(Address),
      .PCout(PCout)
     
    );
    
    Registers Registers( // modulul zonei de registrii din procesor
    
      .RegWrite(RegWrite), 
      .Rst(rst), 
      .Clk(clk),
      .WD(WD),
      .WR(Instruction[11:7]), 
      .RR1(Instruction[19:15]), 
      .RR2(Instruction[24:20]),
      .RD1(RD1), 
      .RD2(RD2)
      
    );
    
    ALU_sistem ALU_sistem( // modulul sistemului ce contine Control, ALU_Control si ALU
    
      .opcode_f3({Instruction[14:12],Instruction[6:0]}),
      .RegWrite(RegWrite),
      .MemRead(MR),
      .MemWrite(MW),
      .MemtoReg(MREG),
      .ALUSrc(ALUsrc),
      .Branch(branch),
      .Jump(jump),
      .MemSize(MS),
      .JALR(jalr),
      .RegWriteIn(RWI),
      .instrf3f7b5({Instruction[25],Instruction[30],Instruction[14:12]}),
      .RD1(RD1),  
      .RD2_Imm(RD2_Imm), 
      .ALU_result(aluout), 
      .Zero(zero)
    
    );
        
    Mux3 Mux_reg( // modulul multiplexorului de la intrarea zonei de registrii ce determina ce se scrie in registrii

      .RWI(RWI),
      .memtoreg(RVOUT),
      .pc4(PCout+64'd4),
      .pcimm12(PCout+RVOUT),
      .RegWrite(WD)

    );



    ImmGen ImmGen ( // modulul generatorului de valori imediate

      .Instruction(Instruction),  
      .immediate_out(Imm)
   
    );

    Mux Mux_ALU ( // modulul multiplexorului ce determina daca in ALU se foloseste valoarea din registru sau valoarea imediata
   
      .bit_select(ALUsrc),
      .input0(RD2),
      .input1(Imm),
      .output_mux(RD2_Imm)
       
    );
   
    Mux Mux_Data ( // modulul multiplexorului care da la iesire ori date din memorie, ori rezultatul de la iesirea lui ALU
      
      .bit_select(MREG),
      .input0(aluout),
      .input1(Read_data),
      .output_mux(RVOUT)
       
    );
    
endmodule
