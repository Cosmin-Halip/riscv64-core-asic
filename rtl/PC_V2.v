
//module PC_V2 (  input           clk,
//                input           rst,
//                input [63:0]     read_reg,
//                output [63:0]   read_data
//           );

//reg [63:0] registers;
////integer i;
////initial begin registers = 64'b0; end

//always @ (posedge clk) begin

//    if (rst) begin
//      ///  for (i = 0; i < 31; i = i+1) begin
//            registers <= 64'b0;
//       end
//    //   end
//         else begin
//   //       for (i = 0; i < 31; i = i+1)begin
//            registers <= read_reg;
//         end 
//  //  end
//end


////assign rdata = (sel & ~wr) ? register[addr] : 0;
//  assign read_data = registers;
 
//endmodule

  module PC_V2 #(parameter DIM = 64)( // modulul registrului Program Counter 

        input         clk, // semnal de clock
        input         rst, // semnal de reset
        input  [DIM-1:0] read_reg, // semnal de intrare de unde primim adresa urmatoarei instructiuni
        input  [DIM-1:0] Outside_instr, // semnalul prin care introducem o instructiune la alegere sa fie executata
        input         Instr_dec, // bitul ce determina selectia instructiunii alese in loc sa se ia urmatoarea instructiune
       
        output [DIM-1:0] read_data // semanlul de iesire de unde dam daresa instructiunii cirente
        
   );

    reg [DIM-1:0] registers; // variabila de tip reg ce reprezinta registrul

    always @ (posedge clk) begin // always secvential
         if (rst) begin // cazul i care reset este activ
    
             registers <= 64'h80;
            
         end
         else if (Instr_dec) begin
         
            registers <= Outside_instr;
            
         end
         else begin
   
            registers <= read_reg; // punem in registru valoarea de la intrare
            
         end 
    end

  assign read_data = registers; // valoarea din registru este data laiesire
 
endmodule

