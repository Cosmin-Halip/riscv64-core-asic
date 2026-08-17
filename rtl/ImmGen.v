
//module ImmGen  #(  parameter DIM = 64 )(

//    input [(DIM/2)-1:0] instr,  
//    output [DIM-1:0] imm_out
//   // output [6:0] OP
//);

//    reg [6:0] opcode; 
//    reg [DIM-1:0] imm_outt;
    

     
//    always@(*) begin
//        opcode = instr [6:0];
//        case (opcode)
//            7'b0010011, 7'b0000011, 7'b1100111: begin 
//                // I-type (ADDI, LD, JALR)
//                imm_outt <= {{52{instr[31]}}, instr[31:20]}; 
//            end

//            7'b0100011: begin 
//                // S-type (SW, SH, SB)
//                imm_outt <= {{52{instr[31]}}, instr[31:25], instr[11:7]}; 
//            end

//            7'b1100011: begin 
//                // SB-type 
//              // imm_outt <= {{51{instr[31]}}, instr[31], instr[7], instr[30:25], instr[11:8], 1'b0}; 
//                imm_outt <= {{52{instr[31]}}, instr[31], instr[7], instr[30:25], instr[11:8]}; 
//            end

//            7'b0110111, 7'b0010111: begin 
//                // U-type (LUI, AUIPC)
//                imm_outt <= {{32{instr[31]}},instr[31:12], 12'b0}; 
//            //    imm_outt <= {{44{instr[31]}},instr[31:12]}; 
//            end

//            7'b1101111: begin 
//                // UJ-type (JAL)
//              //  imm_outt <= {{43{instr[31]}}, instr[31], instr[19:12], instr[20], instr[30:21], 1'b0};
//                 imm_outt <= {{44{instr[31]}}, instr[31], instr[19:12], instr[20], instr[30:21]};
//            end
            
            
     
////            // UJ-type: JAL
////            7'b0110111: begin
////                // Extract and assemble the bits: [20|10:1|11|19:12] << 1
               
////                imm_outt = {{13{instr[31]}},instr[19:12],instr[20],instr[30:21]};
              
////            end


//            default: begin
//                imm_outt <= 64'b0; 
//            end
//        endcase
//    end
    
//    assign imm_out = imm_outt;
//  //  assign OP = opcode;
//endmodule


module ImmGen  #(  parameter DIM = 64 )(  // Modulul generatorului de valori imediate

    input [(DIM/2)-1:0] Instruction,  // intrarea prin care se primeste instructiunea curenta
    output [DIM-1:0] immediate_out  // iesirea modulului prin care se propaga valoarea imediata in functie de tipul instructiunii
  
);

    reg [6:0] opcode; // variabila de tip reg care primeste primi 7 biti ai instructiunii ce reprezinta opcode-ul, dupa acesta ne dam seama ce tip de instructiune folosim
    reg [DIM-1:0] imm_outt; // variabila de tip reg prin intermediul careia se da la iesitre valoarea imediata
    

     
    always@(*) begin
        opcode = Instruction [6:0];
        case (opcode)
            7'b0010011, 7'b0000011, 7'b1100111, 7'b0011011: begin 
                // I-type (ADDI, LD, JALR, ADDIW)
                 imm_outt = {{52{Instruction[31]}}, Instruction[31:20]}; 
                 //immediate[11:0]  rs1   funct3    rd    opcode
                 //   12 bits     5 bits  3 bits  5 bits  7 bits
            end

            7'b0100011: begin 
                // S-type (SW, SH, SB)
                 imm_outt = {{52{Instruction[31]}}, Instruction[31:25], Instruction[11:7]}; 
                 //immediate[11:5]  rs2     rs1   funct3  immediate[4:0]  opcode
                 //   7 bits      5 bits  5 bits  3 bits    5 bits        7 bits
            end

            7'b1100011: begin 
                // SB-type 
                 imm_outt = {{52{Instruction[31]}}, Instruction[31], Instruction[7], Instruction[30:25], Instruction[11:8]}; 
                 //immediate[12,10:5]  rs2     rs1   funct3  immediate[4:1,11]  opcode
                 //     7 bits       5 bits  5 bits  3 bits       5 bits        7 bits
            end

            7'b0110111, 7'b0010111: begin 
                // U-type (LUI, AUIPC)              
                 imm_outt = {{44{Instruction[31]}},Instruction[31:12]}; 
                 //immediate[20,10:1,11,19:12]  rsd     opcode
                 //           20 bits           5 bits   7 bits
            end

            7'b1101111: begin 
                // UJ-type (JAL)              
                 imm_outt = {{44{Instruction[31]}}, Instruction[31], Instruction[19:12], Instruction[20], Instruction[30:21]};
                 //immediate[31:12]  rsd     opcode
                 //    20 bits      5 bits   7 bits
            end            

            default: begin
                 imm_outt = 64'b0; //in cazurile inexistente, valoarea imediata este 0
            end
      endcase
    end
    
    assign immediate_out = imm_outt;
 
endmodule

