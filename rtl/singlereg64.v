//// registru parametrizabil, incarcare PARALELA - iesire PARALELA

//module singlereg64 #(  parameter N = 64 )	 // N = dimensiunea registrului 
//(
//	input clk,                     // semnal sincronizare; activ pe front pozitiv
//	input rst,                     // comanda initializare; sincron, activ pe 1	
	
//	input load,                      // comanda incarcare; sincron,  activ pe 1		
//	input [N-1:0] in,               // intrare de date
	
//	output[N-1:0] out                // iesire de date
	
//);
  
  
  
//reg[N-1:0] tmp;	                     // starea (continutul) registrului



//always@(posedge clk,posedge rst)  

//	if(rst)
	
//		//tmp <= {N{1'b0}};    // operatie de initializare
//		tmp <= 64'b0;
//	else 
	
//        if(load)	        		 // operatie incarcare 
        
//            tmp <= in;                    // a datei in registru     
	
//assign out = tmp;                          // comportament iesire

//endmodule

module singlereg64 #(  parameter N = 64 )( // modulul unui registru pe 64 de biti

	input clk,        // semnalul de clock                     
	input rst,        // semnalul de reset            	
	input load,       // semnalul ce determina incarcarea de date              	 
	input [N-1:0] in, // semnalul de intrare a datelor               
	
	output[N-1:0] out // semnalul de iesire a datelor                 
	
);
  
     reg [N-1:0] dreg; // semnalul de tip reg folosit pentru a transmite datele de a intrare la iesire	                    

     always@(posedge clk ,posedge rst) // always secvential  
	   if(rst) // conditie cand reset este activ
		  dreg <= 64'b0;
	   else 
          if(load) // conditie sa se realizeze scrierea	        		         
            dreg <= in;             
                                	
     assign out = dreg; // iesirea aut primeste valoarea lui dreg                        

endmodule
