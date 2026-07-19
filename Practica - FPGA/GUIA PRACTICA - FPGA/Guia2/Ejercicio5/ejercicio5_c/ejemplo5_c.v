// Ejercicio 2 Gual 2

module ejemplo5_c (
    input wire a,
    input wire b,
    input wire c,
    output wire x
);
/*
wire a_neg = ~a; // porque las entradas estan negadas por construccion del FPGA
wire b_neg = ~b; 
wire c_neg = ~c; 
*/


// assign x = ((a&b) | (a&(b|c)) | (b& (b|c)) );
assign x = a&(b|c) | b&(1|c);
    
endmodule