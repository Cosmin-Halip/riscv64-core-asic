
//module PC_sistem(
//    input clk,rst,  // semnale de clock si reset pentrul registrul de selectie a instructiunilor PC( Program Counter)
// //   input [63:0] pass4,  // pasul de trecere de la o instructiune la alta
//    input [63:0] inshift,
//    input zero,
//    input Branch,
//    input Jump,
//    input Jalr,
//    input  [63:0] aluout,
//    output [63:0] address, PCout
//);




//wire [63:0] wire2,wire3,wire4,wire5,wire6,nextinst;

//PC_V2 PC (           .clk(clk),
//                     .rst(rst),
//                     .read_reg(nextinst),
//                     .read_data(wire2)
//           );

//   Add ADD_pass4(
//  .A(wire2),
//  .B(64'd4),
//  .SUM(wire3)
//);


// Add ADD_Imm(
//  .A(wire2),
//  .B(wire4),
//  .SUM(wire5)
//);


// shift_left_1 Shift_by_1_alignment (
//          .shift_in(inshift), 
//          .shift_out(wire4)
//);


// Mux MUX_Select_inst(
//       .in0(wire3), 
//       .in1(wire5), 
//       .select((Branch & zero) ^ Jump), 
//       .out(wire6)
//  );
  
//   Mux MUX_for_JALR(
//       .in0(wire6), 
//       .in1(aluout), 
//       .select(Jalr), 
//       .out(nextinst)
//  );
//  assign address = nextinst; 
//  assign PCout = wire2;
//endmodule

 module PC_sistem #(parameter DIM = 64)(
    
    input clk,rst,  // semnale de clock si reset pentrul registrul de selectie a instructiunilor PC( Program Counter)
    input [DIM-1:0] inshift, // semnalul de intrare a modulului de shift
    input zero, // semnalul care determina daca conditia de a se realiza branch este indeplinita sau nu
    input Branch, // semnalul de realizare a instructiunilor de branch
    input Jump, // semnalul de realizare a instructiunii de jump
    input Jalr, // semnalul de realizare a instrctiunii JALR
    input  [DIM-1:0] aluout, // iesirea din ALU care este folosita pentru anumite instructiuni
    input  [DIM-1:0] Outside_instr, // semnalul prin care introducem o instructiune la alegere sa fie executata
    input         Instr_dec, // bitul ce determina selectia instructiunii alese in loc sa se ia urmatoarea instructiune
    
    output [DIM-1:0] address, PCout // semnalele de verificare a numaratorului pentru instructiuni
);

    wire [DIM-1:0] wire2,wire3,wire4,wire5,wire6,nextinst; // semnale de conectare a modulelor

     PC_V2 PC (  // modulu registrului PC( Program Counter)
             
        .clk(clk),
        .rst(rst),
        .read_reg(nextinst),
        .read_data(wire2),
        .Outside_instr(Outside_instr),
        .Instr_dec(Instr_dec)
        
     );

     Add ADD_pass4(  // modulul sumatorului care determina urmatoarea instructiune
      
        .A(wire2),
        .B(64'd4),
        .SUM(wire3)
         
     );


     Add ADD_Imm( // modulul sumatorului care determina urmatoarea instructiune in functie de valoarea imediata
     
        .A(wire2),
        .B(wire4),
        .SUM(wire5)
        
     );


     shift_left_1 Shift_by_1_alignment ( // modulul blocului de shift
     
        .shift_in(inshift), 
        .shift_out(wire4)
        
     );

     Mux MUX_Select_inst( // modulul multiplexorului care selecteaza daca se realizeaza jump/branch sau se ia urmatoarea instructiune
     
        .input0(wire3), 
        .input1(wire5), 
        .bit_select((Branch & zero) ^ Jump), 
        .output_mux(wire6)
        
     );
  
     Mux MUX_for_JALR( // modulul multiplexorului care selecteaza daca se realizeaza JALR sau nu
     
        .input0(wire6), 
        .input1(aluout), 
        .bit_select(Jalr), 
        .output_mux(nextinst)
        
     );
     
    assign address = nextinst; //iesire pentru verificarea instructiunii urmatoare
    assign PCout = wire2; // iesire pentru verificarea instructiunii curente
  

endmodule
