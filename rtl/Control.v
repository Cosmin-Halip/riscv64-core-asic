
////////////////////////////////////////////////////////////////////////////////////
//// Company: 
//// Engineer: 
//// 
//// Create Date: 05/03/2025 07:56:43 PM
//// Design Name: 
//// Module Name: Control_Unit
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

//module Control(

//    input   [9:0] opcode_f3,
//    output        RegWrite,
//    output        MemRead,
//    output        MemWrite,
//    output        MemtoReg,
//    output        ALUSrc,
//    output        Branch,
//    output        Jump,
//    output  [1:0] ALUop,
//    output  [2:0] MemSize,
//    output        JALR,
//    output  [1:0] RegWriteIn
//);
// reg RW,MREG, MR,MW,AS,B,J,Jalr;
// reg [1:0] AOP, RWI;
// reg [2:0] MS;
//    always@(*) begin
      
//         case (opcode_f3[6:0])
//            7'b0110011: begin // R-type
              
//         RW  = 1;
//        MR   = 0;
//        MW  = 0;
//        MREG  = 0;
//        AS    = 0;
//        B    = 0;
//        J      = 0;
//        AOP     = 2'b10;
//        MS    = 3'bx;
//        RWI = 2'b00;
//        Jalr = 1'b0;
//            end

//            7'b0010011: begin // I-type (ADDI, etc.)
             
//           RW  = 1;
//        MR   = 0;
//        MW  = 0;
//        MREG  = 0;
//        AS    = 1;
//        B    = 0;
//        J      = 0;
//        AOP     = 2'b11;
//        MS    = 3'bx;
//        RWI = 2'b00;
//        Jalr = 1'b0;
//            end

//            7'b0000011: begin // Load (e.g., LW)
           
//                RW  = 1;
//        MR   = 1;
//        MW  = 0;
//        MREG  = 1;
//        AS    = 1;
//        B    = 0;
//        J      = 0;
//        AOP     = 2'b00;
//        RWI = 2'b00;
//        Jalr = 1'b0;
//        case(opcode_f3[9:7])
//          3'b000: MS    = 3'b000;
//          3'b001: MS    = 3'b001;
//          3'b010: MS    = 3'b010;
//          3'b011: MS    = 3'b011;
//          3'b100: MS    = 3'b100;
//          3'b101: MS    = 3'b101;
//          3'b110: MS    = 3'b110;
//          default: MS    = 3'bxxx;
//        endcase
      
//            end

//            7'b0100011: begin // Store (e.g., SW)
            
//                RW  = 0;
//        MR   = 0;
//        MW  = 1;
//        MREG  = 0;
//        AS    = 1;
//        B    = 0;
//        J      = 0;
//        AOP     = 2'b00;
//        RWI = 2'b00;
//        Jalr = 1'b0;
//         case(opcode_f3[9:7])
//          3'b000: MS    = 3'b000;
//          3'b001: MS    = 3'b001;
//          3'b010: MS    = 3'b010;
//          3'b111: MS    = 3'b111;
//          default: MS    = 3'bxxx;
//        endcase
//            end
            

//            7'b1100011: begin // Branch (e.g., BEQ)
             
//                RW  = 0;
//        MR   = 0;
//        MW  = 0;
//        MREG  = 0;
//        AS    = 0;
//        B    = 1;
//        J      = 0;
//        AOP     = 2'b01;
//        MS    = 3'bx;
//        RWI = 2'b00;
//        Jalr = 1'b0;
//            end
            
            
//              7'b1100111: begin // JALR
             
//        RW  = 1;
//        MR   = 0;
//        MW  = 0;
//        MREG  = 0;
//        AS    = 1;
//        B    = 0;
//        J      = 0;
//        AOP     = 2'b11;
//        MS    = 3'bx;
//        RWI = 2'b01;
//        Jalr = 1'b1;
//            end

//            7'b1101111: begin // JAL
        
//                RW  = 1;
//        MR   = 0;
//        MW  = 0;
//        MREG  = 0;
//        AS    = 0;
//        B    = 0;
//        J      = 1;
//        AOP     = 2'bx;
//        MS    = 3'bx;
//        Jalr = 1'b0;
//        RWI = 2'b01;
//            end

////            7'b1100111: begin // JALR
                
////        RW  = 1;
////        MR   = 0;
////        MW  = 0;
////        MREG  = 0;
////        AS    = 1;
////        B    = 0;
////        J      = 1;
////        AOP     = 2'b00;
////        MS    = 3'bx;
////            end

//      7'b0110111: begin // LUI

//        RW  = 1;
//        MR   = 0;
//        MW  = 0;
//        MREG  = 1;
//        AS    = 1;
//        B    = 0;
//        J      = 0;
//        AOP     = 2'bX;
//        MS    = 3'bx;
//        Jalr = 1'b0;
//        RWI = 2'b00;
        
//            end

//            7'b0010111: begin // AUIPC
            
//        RW  = 1;
//        MR   = 0;
//        MW  = 0;
//        MREG  = 1;
//        AS    = 1;
//        B    = 0;
//        J      = 0;
//        AOP     = 2'bX;
//        MS    = 3'bx;
//        Jalr = 1'b0;
//        RWI = 2'b10;
           
//        end

//            default:  begin
//        RW  = 0;
//        MR   = 0;
//        MW  = 0;
//        MREG  = 0;
//        AS    = 0;
//        B    = 0;
//        J      = 0;
//        AOP     = 2'bx;
//        MS    = 3'bx; 
//        Jalr = 1'b0;
//        RWI = 2'b00;
//        end
//        endcase
//    end
    
   
//    assign   RegWrite = RW;
//    assign   MemRead = MR;
//    assign   MemWrite = MW;
//    assign   MemtoReg = MREG;
//    assign   ALUSrc = AS;
//    assign   Branch = B;
//    assign   Jump = J;
//    assign   ALUop = AOP;
//    assign   MemSize = MS;
//    assign   RegWriteIn = RWI;
//    assign   JALR = Jalr;
    
    
    
    
//endmodule

module Control( // modulul unitatii de control care seteaza bitii necesari realizarii instructiunii dorite

    input   [9:0] opcode_f3, // intrarea modulului prin care primeste opcode-ul si funct 3 din instructiune
    output        RegWrite,  // bitul ce determina scrierea in registri
    output        MemRead,   // bitul ce determina citirea din memorie
    output        MemWrite,  // bitul ce determina scrierea in memorie
    output        MemtoReg,  // bitul ce determina scrierea in registru din memorie
    output        ALUSrc,    // bitul ce determina daca UAL foloseste valoarea din registru sau valoarea imediata
    output        Branch,    // bitul ce determina orice instructiune de tip branch
    output        Jump,      // bitul ce determina instructiunea jump
    output  [2:0] ALUop,     // setul de biti care intra in Alu_Control si determina tipul de instructiune
    output  [2:0] MemSize,   // setul de biti ce determina dimensiunea pe care se face citirea sau scrierea(bite/half-word/word/doubleword)
    output        JALR,      // bitul ce determina cand se realizeaza instructiunea JALR
    output  [1:0] RegWriteIn // setul de biti ce determina ce se scrie in registrii
);

   // semnale folosode pentru a da valori la iesire 
   reg RW, MREG, MR, MW, AS, B, J, Jalr;
   reg [2:0] AOP;
   reg [1:0] RWI;
   reg [2:0] MS;
   
      always@(*) begin   // always combinational
         case (opcode_f3[6:0])  
         
       7'b0110011: begin // R-type
              
         RW   = 1;      // RegWrite
         MR   = 0;      // MemRead
         MW   = 0;      // MemWrite
         MREG = 0;      // MemtoReg
         AS   = 0;      //ALUSrc
         B    = 0;      //Branch
         J    = 0;      // Jump
         AOP  = 3'b010; // ALUop
         MS   = 3'bx;   //MemSize
         RWI  = 2'b00;  // RegWriteIn
         Jalr = 1'b0;   // JALR
         
       end

       7'b0111011: begin // R-type (ADDW, SUBW, MULW, REMW, DIVW)
              
         RW   = 1;      // RegWrite
         MR   = 0;      // MemRead
         MW   = 0;      // MemWrite
         MREG = 0;      // MemtoReg
         AS   = 0;      //ALUSrc
         B    = 0;      //Branch
         J    = 0;      // Jump
         AOP  = 3'b110; // ALUop
         MS   = 3'bx;   //MemSize
         RWI  = 2'b00;  // RegWriteIn
         Jalr = 1'b0;   // JALR
         
       end

       7'b0010011: begin // I-type (ADDI, etc.)
             
         RW   = 1;
         MR   = 0;
         MW   = 0;
         MREG = 0;
         AS   = 1;
         B    = 0;
         J    = 0;
         AOP  = 3'b011;
         MS   = 3'bx;
         RWI  = 2'b00;
         Jalr = 1'b0;
         
       end

       7'b0011011: begin // I-type (ADDIW, SLLIW, SRAIW)
             
         RW   = 1;
         MR   = 0;
         MW   = 0;
         MREG = 0;
         AS   = 1;
         B    = 0;
         J    = 0;
         AOP  = 3'b101;
         MS   = 3'bx;
         RWI  = 2'b00;
         Jalr = 1'b0;
         
       end

       7'b0000011: begin // Load 
           
         RW   = 1;
         MR   = 1;
         MW   = 0;
         MREG = 1;
         AS   = 1;
         B    = 0;
         J    = 0;
         AOP  = 3'b000;
         RWI  = 2'b00;
         Jalr = 1'b0;
         case(opcode_f3[9:7]) // in functie de funct 3 se decide dimensiunea
            3'b000: MS  = 3'b000;
            3'b001: MS  = 3'b001;
            3'b010: MS  = 3'b010;
            3'b011: MS  = 3'b011;
            3'b100: MS  = 3'b100;
            3'b101: MS  = 3'b101;
            3'b110: MS  = 3'b110;
            default: MS = 3'bxxx;
         endcase
      end

      7'b0100011: begin // Store ( SD )
            
         RW   = 0;
         MR   = 0;
         MW   = 1;
         MREG = 0;
         AS   = 1;
         B    = 0;
         J    = 0;
         AOP  = 3'b000;
         RWI  = 2'b00;
         Jalr = 1'b0;
         case(opcode_f3[9:7])
            3'b000: MS  = 3'b000;
            3'b001: MS  = 3'b001;
            3'b010: MS  = 3'b010;
            3'b111: MS  = 3'b111;
            default: MS = 3'bxxx;
         endcase
      end
            
      7'b1100011: begin // Branch 
             
         RW   = 0;
         MR   = 0;
         MW   = 0;
         MREG = 0;
         AS   = 0;
         B    = 1;
         J    = 0;
         AOP  = 3'b001;
         MS   = 3'bx;
         RWI  = 2'b00;
         Jalr = 1'b0;
         
      end
                   
      7'b1100111: begin // JALR
             
         RW   = 1;
         MR   = 0;
         MW   = 0;
         MREG = 0;
         AS   = 1;
         B    = 0;
         J    = 0;
         AOP  = 3'b011;
         MS   = 3'bx;
         RWI  = 2'b01;
         Jalr = 1'b1;
         
      end
            
      7'b1101111: begin // JAL
        
         RW   = 1;
         MR   = 0;
         MW   = 0;
         MREG = 0;
         AS   = 0;
         B    = 0;
         J    = 1;
         AOP  = 3'bx;
         MS   = 3'bx;
         Jalr = 1'b0;
         RWI  = 2'b01;
            
      end

      7'b0110111: begin // LUI

        RW   = 1;
        MR   = 0;
        MW   = 0;
        MREG = 0;
        AS   = 1;
        B    = 0;
        J    = 0;
        AOP  = 3'b100;
        MS   = 3'bx;
        Jalr = 1'b0;
        RWI  = 2'b00;
        
      end

      7'b0010111: begin // AUIPC
            
        RW   = 1;
        MR   = 0;
        MW   = 0;
        MREG = 0;
        AS   = 1;
        B    = 0;
        J    = 0;
        AOP  = 3'b100;
        MS   = 3'bx;
        Jalr = 1'b0;
        RWI  = 2'b10;
           
        end

      default:  begin
            
        RW   = 0;
        MR   = 0;
        MW   = 0;
        MREG = 0;
        AS   = 0;
        B    = 0;
        J    = 0;
        AOP  = 3'bx;
        MS   = 3'bx; 
        Jalr = 1'b0;
        RWI  = 2'b00;
        
      end
    endcase
  end
  
     // punerea rezultatelor la iesire  
    assign   RegWrite = RW;
    assign   MemRead = MR;
    assign   MemWrite = MW;
    assign   MemtoReg = MREG;
    assign   ALUSrc = AS;
    assign   Branch = B;
    assign   Jump = J;
    assign   ALUop = AOP;
    assign   MemSize = MS;
    assign   RegWriteIn = RWI;
    assign   JALR = Jalr;
       
endmodule
