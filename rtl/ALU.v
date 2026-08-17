
////localparam AND_ANDI = 5'b00000;

//module ALU #(parameter DIM = 64) // DIM -> parametru ce defineste dimensiunea registrilor si a rezultatului
//   (
//    input [DIM-1:0] RD1,  // Valoarea luata din primul registru
//    input [DIM-1:0] RD2_Imm, // Valoarea din al doilea registru selectat sau o valoare imediata
//    input [4:0]  ALU_control, // intrare din ALU_CONTROL 
//    output [DIM-1:0] ALU_result, // rezultatul care este transmis in memoria de date sau registrii
//    output Zero // bit folosit pentru salturi de adresa          
//);

//  reg  [DIM-1:0] result;
//  //reg signed [DIM-1:0] RD1_S, RD2_S;
  
//  reg zerr;
//    always@(*) begin
//        zerr = 0;
//     //   RD1_S = RD1;
//    //    RD2_S = RD2_Imm;
//        case (ALU_control)
//            5'b00000: result = RD1 & RD2_Imm;                // AND, ANDI
//            5'b00001: result = RD1 | RD2_Imm;                // OR, ORI
//            5'b00010: result = RD1 + RD2_Imm;                // ADD, ADDI, LW,LH,LB,LD,SW,SH,SB,SD,  JALR
//            5'b0011: result = RD2_Imm << 4'd12;  // for LUI
//            5'b00100: zerr = $signed(RD1) < $signed(RD2_Imm); // for BLT
//            5'b00101: zerr = $signed(RD1) >= $signed(RD2_Imm); // for BGE
//            5'b00110: begin
//              result = RD1 - RD2_Imm;                // SUB, BEQ
//              zerr = ((RD1 - RD2_Imm) == 64'b0);
//            end
//            5'b00111: result = ($signed(RD1) < $signed(RD2_Imm)) ? 64'd1 : 64'd0; // SLT
//            5'b01000: result = RD1 ^ RD2_Imm;                // XOR
//            5'b01001: result = RD1 << RD2_Imm[5:0];          // SLL, SLLI
//            5'b01010: result = RD1 >> RD2_Imm[5:0];          // SRL, SRLI
//            5'b01011: result = $signed(RD1) >>> RD2_Imm[5:0];// SRA, SRAI
//            5'b01100: zerr = RD1 < RD2_Imm;  // for BLTU
//            5'b01101: zerr = RD1 >= RD2_Imm; // for BGEU          
//            5'b01110:begin
//              result = RD1 - RD2_Imm;                // BNE
//              zerr = ((RD1 - RD2_Imm) != 64'b0);
//            end
//            5'b01111: result = RD2_Imm;                    //  for LUI and AP
//            5'b10000: result <= RD1 * RD2_Imm; // for MUL    
//            5'b10001: result <= RD1 / RD2_Imm; // for DIV 
//            5'b10010: result <= RD1 % RD2_Imm; // for REM  
  
//            default: result = 64'dx;
//        endcase
//    end
    
      
//    assign Zero = zerr;
    
//    assign ALU_result = result;
    
    
//endmodule

module ALU #(parameter DIM = 64) // DIM -> parametru ce defineste dimensiunea registrilor si a rezultatului
   (
    input [DIM-1:0] RD1,  // Valoarea luata din primul registru
    input [DIM-1:0] RD2_Imm, // Valoarea din al doilea registru selectat sau o valoare imediata
    input [4:0]  ALU_control, // intrare din ALU_CONTROL 
    output [DIM-1:0] ALU_result, // rezultatul care este transmis in memoria de date sau registrii
    output Zero // bit folosit pentru salturi de adresa          
);
  localparam AND_ANDI = 5'b00000;
  localparam OR_ORI = 5'b00001;
  localparam ADD_ADDI_L_S_JALR = 5'b00010;
  localparam LUI_AUIPC = 5'b00011;
  localparam BLT = 5'b00100;
  localparam BGE = 5'b00101;
  localparam SUB_BEQ = 5'b00110;
  localparam SLT = 5'b00111;
  localparam XOR = 5'b01000;
  localparam SLL_SLLI = 5'b01001;
  localparam SRL_SRLI = 5'b01010;
  localparam SRA_SRAI = 5'b01011;
  localparam BLTU = 5'b01100;
  localparam BGEU = 5'b01101;
  localparam BNE = 5'b01110;
  localparam MUL = 5'b10000;
  localparam DIV = 5'b10001;
  localparam REM = 5'b10010;
  localparam ADDIW = 5'b10011;
  localparam SLLIW = 5'b10100;
  localparam SRAIW = 5'b10101;
  localparam ADDW = 5'b10110;
  localparam SUBW = 5'b10111;
  localparam MULW = 5'b11000;
  localparam DIVW = 5'b11001;
  localparam REMW = 5'b11010;
  reg  [DIM-1:0] result;  // variabila de tip reg care preia rezultatul realizat de ALU si pe care il dam la iesire
  reg zerr;  // variabila de tip reg folosita la instructiunea de branch
  reg [31:0] instw; // pentru instructiunile care trebuie realizate pe 32 de biti (ex:addiw, slliw, etc.)
  
    always@(*) begin // always combinational
        zerr   = 1'b0;
        result = {DIM{1'b0}};
        instw  = 32'b0;
        
        case (ALU_control)
            AND_ANDI: result = RD1 & RD2_Imm;                                // pentru AND, ANDI
            OR_ORI: result = RD1 | RD2_Imm;                                  // pentru OR, ORI
            ADD_ADDI_L_S_JALR: result = RD1 + RD2_Imm;                       // pentru ADD ,ADDI ,LW ,LH ,LB ,LD ,SW ,SH ,SB ,SD ,JALR
            LUI_AUIPC: result = RD2_Imm << 4'd12;                                  // pentru LUI si AUIPC
            BLT: zerr = $signed(RD1) < $signed(RD2_Imm);                     // pentru BLT
            BGE: zerr = $signed(RD1) >= $signed(RD2_Imm);                    // pentru BGE
            SUB_BEQ: begin                                                   // pentru SUB, BEQ
              result = RD1 - RD2_Imm;                                        // 
              zerr = ((RD1 - RD2_Imm) == 64'b0);
            end
            SLT: result = ($signed(RD1) < $signed(RD2_Imm)) ? 64'd1 : 64'd0; // pentru SLT
            XOR: result = RD1 ^ RD2_Imm;                                     // pentru XOR
            SLL_SLLI: result = RD1 << RD2_Imm[5:0];                          // pentru SLL, SLLI
            SRL_SRLI: result = RD1 >> RD2_Imm[5:0];                          // pentru SRL, SRLI
            SRA_SRAI: result = $signed(RD1) >>> RD2_Imm[5:0];                // pentru SRA, SRAI
            BLTU: zerr = RD1 < RD2_Imm;                                      // pentru BLTU
            BGEU: zerr = RD1 >= RD2_Imm;                                     // pentru BGEU          
            BNE:begin                                                        // pentru BNE
              result = RD1 - RD2_Imm;                
              zerr = ((RD1 - RD2_Imm) != 64'b0);
            end
            5'b01111: result = RD2_Imm;                                     //  caz cand nu trebuie?
          //  MUL: result = RD1 * RD2_Imm;                                    // pentru MUL    
         //   DIV: result = $signed(RD1) / $signed(RD2_Imm);                  // pentru DIV 
        //    REM: result = $signed(RD1) % $signed(RD2_Imm);                  // pentru REM  
            ADDIW: begin                                                    // pentru ADDIW
                instw  = RD1[31:0] + RD2_Imm[31:0];
                result = {{32{instw[31]}},instw};
            end
            SLLIW: begin                                                    // pentru SLL, SLLIW
              instw  = RD1[31:0] << RD2_Imm[4:0];
              result = {{32{instw[31]}},instw};
            end                      
            SRAIW: begin                                                    // pentru SRA, SRAIW
               instw  = $signed(RD1[31:0]) >>> RD2_Imm[4:0];
               result = {{32{instw[31]}},instw};
            end              
            ADDW: begin                                                   // pentru ADDW
              instw = RD1[31:0] + RD2_Imm[31:0];
              result = {{32{instw[31]}},instw};
            end
            SUBW: begin                                                   // pentru SUBW
              instw = RD1[31:0] - RD2_Imm[31:0];
              result = {{32{instw[31]}},instw};                                                              
            end
       //     MULW: begin                                                   // pentru MULW  
       //       instw = RD1[31:0] * RD2_Imm[31:0];
       //       result = {{32{instw[31]}},instw};
        //    end
       //     DIVW: begin                                                   // pentru DIVW
       //       instw = $signed(RD1[31:0]) / $signed(RD2_Imm[31:0]);
       //       result = {{32{instw[31]}},instw};
       //     end
      //      REMW: begin                                                  // pentru REMW 
       //       instw = RD1[31:0] % RD2_Imm[31:0];
       //       result = {{32{instw[31]}},instw};
       //     end
            default: result = 64'd0;                                         // pentru cazuri inexistente
        endcase
    end
         
    assign Zero = zerr;           // se da la iesire valoare lui zerr
    assign ALU_result = result;   // se da la iesire valoarea lui result
    
    
endmodule
