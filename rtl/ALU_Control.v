
////////////////////////////////////////////////////////////////////////////////////
//// Company: 
//// Engineer: 
//// 
//// Create Date: 05/23/2025 06:57:50 AM
//// Design Name: 
//// Module Name: ALU_Control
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


//module   ALU_Control 
//(
//    input [1:0]  ALUop,
//    input [4:0]  instrf3f7b5,  //Instruction [25,30,14-12]  30 pt sra si sub si 25 pt mul,div,rem
    
//    output[4:0]   ALU_control
    
//);


//reg [4:0] ver; 
  
  
//always@(*) begin
    
//         case (ALUop) 
         
//           2'b00: ver   = 5'b00010;      // Load/Store -> ADD
           
//           2'b01:  
//            case (instrf3f7b5[2:0]) 
            
//            3'b000: ver =   5'b00110;    //   Branch -> SUB
            
//            3'b001: ver =   5'b01110;    //   BNE -> SUB
            
//            3'b100: ver =   5'b00100;    //   BLT 
            
//            3'b101: ver =   5'b00101;    //   BGE 
            
//            3'b110: ver =   5'b01100;    //   BLTU 
            
//            3'b111: ver =   5'b01101;    //   BGEU 
            
//            default: ver =  5'b01111;
            
//           endcase            
//           2'b10:   begin               // ---> R-type
              
//               case (instrf3f7b5) 
                   
//                  5'b00000: ver= 5'b00010;    // --->ADD
                    
//                  5'b01000: ver= 5'b00110;    // --->SUB
                    
//                  5'b00111: ver= 5'b00000;    // --->AND
                     
//                  5'b00110: ver= 5'b00001;    // --->OR
                                    
//                  5'b00100: ver= 5'b01000;    // --->XOR              
                  
//                  5'b00001: ver= 5'b01001;    // --->SLL
                    
//                  5'b00101: ver= 5'b01010;    // --->SRL
                    
//                  5'b01101: ver= 5'b01011;    // --->SRA
                    
//                  5'b00010: ver= 5'b00111;    // --->SLT
                    
//                  5'b10000: ver= 5'b10000;    // --->MUL
                    
//                  5'b10100: ver= 5'b10001;    // --->DIV
                    
//                  5'b10110: ver= 5'b10010;    // --->REM
                     
//                  default: ver= 5'b01111;    
                    
//             endcase                        
//        end
        
//           2'b11: begin      // --->I-type                
//               case( instrf3f7b5[2:0] )
                                 
//                   3'b000: ver= 5'b00010;    // --->ADDI/JALR
                    
//                   3'b111: ver= 5'b00000;    // --->ANDI
                    
//                   3'b110: ver= 5'b00001;    // --->ORI
                    
//                   3'b100: ver= 5'b01000;    // --->XORI
                                                       
//                   3'b001: ver= 5'b01001;    // --->SLLI
                    
//                   3'b101: ver= instrf3f7b5[3] ? 5'b01011 : 5'b01010;    // --->SRAI/SRLI
                    
//                   3'b010: ver= 5'b00111;    // --->SLTI
                   
//                 //  3'b000: ver= 5'b00010;    // --->JALR
                    
//                   default: ver=5'b01111;
                    
//            endcase  
//         end
            
//          default: ver=5'b01111;
            
//      endcase
//    end
        
//assign ALU_control  = ver;
    
    
    
//   endmodule

module   ALU_Control ( // modulul unitatii de control a lui ALU care determina cu ajutorul semnalului de la control si a instructiunii ce operatie va fi executata

    input [2:0]  ALUop,  // intrarea ce determina 
    input [4:0]  instrf3f7b5,  //Instruction [25,30,14-12]  30 pt sra si sub si 25 pt mul,div,rem
    
    output[4:0]   ALU_control // semnalul de iesire ce determina operatia rezalizata de ALU
    
);
   // parametrii locali folositi pentru usurinta intelegerii variantelor din case
   localparam L_S = 3'b000;
   localparam LUI_AUIPC = 3'b100;
   localparam Branch = 3'b001;
   /////////////
   localparam BEQ = 3'b000;
   localparam BNE = 3'b001;
   localparam BLT = 3'b100;
   localparam BGE = 3'b101;
   localparam BLTU = 3'b110;
   localparam BGEU = 3'b111;
   /////////////
   localparam R_TYPE = 3'b010;
   /////////////
   localparam ADD = 5'b00000;
   localparam SUB = 5'b01000;
   localparam AND = 5'b00111;
   localparam OR  = 5'b00110;
   localparam XOR = 5'b00100;
   localparam SLL = 5'b00001;
   localparam SRL = 5'b00101;
   localparam SRA = 5'b01101;
   localparam SLT = 5'b00010;
   localparam MUL = 5'b10000;
   localparam DIV = 5'b10100;
   localparam REM = 5'b10110;   
   //////////////
   localparam I_TYPE = 3'b011;
    /////////////
   localparam ADDI_JALR = 3'b000;
   localparam ANDI = 3'b111;
   localparam ORI = 3'b110;
   localparam XORI = 3'b100;
   localparam SLLI = 3'b001;
   localparam SRAI_SRLI = 3'b101;
   localparam SLTI = 3'b010;
   /////////////////////
   localparam I_TYPE_W = 3'b101;
   /////////////////////
   localparam ADDIW = 3'b000;
   localparam SLLIW = 3'b001;
   localparam SRAIW = 3'b101;
   ///////////////////////
   localparam R_TYPE_W = 3'b110;
   //////////////////////
   localparam ADDW = 5'b00000;
   localparam SUBW = 5'b01000;
   localparam MULW = 5'b10000;
   localparam DIVW = 5'b10100;
   localparam REMW = 5'b10110;

    reg [4:0] ver; // variabila de tip reg c\a carei valori se duce la iesire
  
    always@(*) begin  // always combinational
         case (ALUop) 
         
           L_S: ver   = 5'b00010;      // Load/Store -> ADD
           
           LUI_AUIPC: ver = 5'b00011;  //  LUI si AUIPC
           
           Branch:  
            case (instrf3f7b5[2:0]) 
            
            BEQ: ver =   5'b00110;    //   BEQ -> SUB
            
            BNE: ver =   5'b01110;    //   BNE -> SUB
            
            BLT: ver =   5'b00100;    //   BLT 
            
            BGE: ver =   5'b00101;    //   BGE 
            
            BLTU: ver =   5'b01100;    //   BLTU 
            
            BGEU: ver =   5'b01101;    //   BGEU 
            
            default: ver =  5'b01111;
            
           endcase      
                 
           R_TYPE:   begin               // ---> R-type
              
               case (instrf3f7b5) 
                   
                  ADD: ver= 5'b00010;    // --->ADD
                    
                  SUB: ver= 5'b00110;    // --->SUB
                    
                  AND: ver= 5'b00000;    // --->AND
                     
                  OR:  ver= 5'b00001;    // --->OR
                                    
                  XOR: ver= 5'b01000;    // --->XOR              
                  
                  SLL: ver= 5'b01001;    // --->SLL
                    
                  SRL: ver= 5'b01010;    // --->SRL
                    
                  SRA: ver= 5'b01011;    // --->SRA
                    
                  SLT: ver= 5'b00111;    // --->SLT
                    
                  MUL: ver= 5'b10000;    // --->MUL
                    
                  DIV: ver= 5'b10001;    // --->DIV
                    
                  REM: ver= 5'b10010;    // --->REM
                     
                  default: ver= 5'b01111;    
                    
             endcase                        
        end

        R_TYPE_W:   begin               // ---> R-type cu W
              
            case (instrf3f7b5) 
                
               ADDW: ver= 5'b10110;    // --->ADDW
                 
               SUBW: ver= 5'b10111;    // --->SUBW             
                 
               MULW: ver= 5'b11000;    // --->MULW
                 
               DIVW: ver= 5'b11001;    // --->DIVW
                 
               REMW: ver= 5'b11010;    // --->REMW
                  
               default: ver= 5'b01111;    
                 
          endcase                        
     end
        
           I_TYPE: begin      // --->I-type     
                      
               case( instrf3f7b5[2:0] )
                                 
                   ADDI_JALR: ver= 5'b00010;    // --->ADDI/JALR
                    
                   ANDI: ver= 5'b00000;    // --->ANDI
                    
                   ORI: ver= 5'b00001;    // --->ORI
                    
                   XORI: ver= 5'b01000;    // --->XORI
                                                       
                   SLLI: ver= 5'b01001;    // --->SLLI
                    
                   SRAI_SRLI: ver= instrf3f7b5[3] ? 5'b01011 : 5'b01010;    // --->SRAI/SRLI
                    
                   SLTI: ver= 5'b00111;    // --->SLTI
                                                        
                   default: ver=5'b01111;
                    
            endcase  
         end        

         I_TYPE_W: begin      // --->I-type cu W    
                      
            case( instrf3f7b5[2:0] )
                              
                ADDIW: ver= 5'b10011;    // --->ADDIW
                 
                SLLIW: ver= 5'b10100;    // --->SLLIW

                SRAIW: ver= 5'b10101;    // --->SRAIW
                                                     
                default: ver=5'b01111;
                 
         endcase  
      end
            
          default: ver=5'b01111;
            
      endcase
    end
        
    assign ALU_control  = ver;  // iesirea primeste valoarea variabilei ver
    
 endmodule

