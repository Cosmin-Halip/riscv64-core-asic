//`timescale 1ns / 1ps
////////////////////////////////////////////////////////////////////////////////////
//// Company: 
//// Engineer: 
//// 
//// Create Date: 05/23/2025 07:01:29 AM
//// Design Name: 
//// Module Name: ALU_sistem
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


//module ALU_sistem #(parameter DIM = 64)(

//    input   [9:0] opcode_f3,
//    output        RegWrite,
//    output        MemRead,
//    output        MemWrite,
//    output        MemtoReg,
//    output        ALUSrc,
//    output        Branch,
//    output        Jump,
//   // output  [1:0] ALUop,
//    output  [2:0] MemSize,
//    output        JALR,
//    output  [1:0] RegWriteIn,
//  //  input [1:0]  ALUop,
//    input [4:0]  instrf3f7b5,
// //    output[3:0]   ALU_control,
//    input [DIM-1:0] RD1,  
//    input [DIM-1:0] RD2_Imm, 
// //   input [3:0]  ALU_control, 
//    output [DIM-1:0] ALU_result, 
//    output Zero
    
//    );
//   wire [1:0] ALUop;
//   wire [4:0] ALU_control; 
    
//     Control Control(

//    .opcode_f3(opcode_f3),
//    .RegWrite(RegWrite),
//    .MemRead(MemRead),
//    .MemWrite(MemWrite),
//    .MemtoReg(MemtoReg),
//    .ALUSrc(ALUSrc),
//    .Branch(Branch),
//    .Jump(Jump),
//    .ALUop(ALUop),
//    .MemSize(MemSize),
//    .JALR(JALR),
//    .RegWriteIn(RegWriteIn)
//);




//    ALU_Control ALU_Control(
    
//    .ALUop(ALUop),
//    .instrf3f7b5(instrf3f7b5),
//    .ALU_control(ALU_control)
    
//);


// ALU ALU(
//    .RD1(RD1), 
//    .RD2_Imm(RD2_Imm), 
//    .ALU_control(ALU_control), 
//    .ALU_result(ALU_result), 
//    .Zero(Zero)     
//);
    
    
//endmodule


module ALU_sistem #(parameter DIM = 64)( // modulul ce uneste Control, ALU_Control si ALU

  // semnale apartinand de Control
    input   [9:0] opcode_f3,
    output        RegWrite,
    output        MemRead,
    output        MemWrite,
    output        MemtoReg,
    output        ALUSrc,
    output        Branch,
    output        Jump,  
    output  [2:0] MemSize,
    output        JALR,
    output  [1:0] RegWriteIn,

  // semnal apartinand de ALU_Control
    input [4:0]  instrf3f7b5,
    
  // semnale apartinand de ALU
    input [DIM-1:0] RD1,  
    input [DIM-1:0] RD2_Imm, 
    output [DIM-1:0] ALU_result, 
    output Zero
    
    );
   wire [2:0] ALUop; // semnal ce conecteaza Control de ALU_Control
   wire [4:0] ALU_control; // semnal ce conecteaza ALU_Control de ALU
    
     Control Control( // modulul blocului Control

    .opcode_f3(opcode_f3),
    .RegWrite(RegWrite),
    .MemRead(MemRead),
    .MemWrite(MemWrite),
    .MemtoReg(MemtoReg),
    .ALUSrc(ALUSrc),
    .Branch(Branch),
    .Jump(Jump),
    .ALUop(ALUop),
    .MemSize(MemSize),
    .JALR(JALR),
    .RegWriteIn(RegWriteIn)
);

    ALU_Control ALU_Control( // modulul blocului ALU_Control
    
    .ALUop(ALUop),
    .instrf3f7b5(instrf3f7b5),
    .ALU_control(ALU_control)
    
);


 ALU ALU( // modulul blocului ALU
    .RD1(RD1), 
    .RD2_Imm(RD2_Imm), 
    .ALU_control(ALU_control), 
    .ALU_result(ALU_result), 
    .Zero(Zero)     
);
    
    
endmodule
