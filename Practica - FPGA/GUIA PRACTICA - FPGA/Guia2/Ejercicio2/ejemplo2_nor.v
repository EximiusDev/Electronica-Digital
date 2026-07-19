// Ejercicio 2 Gual 2

module ejemplo2_nor (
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

assign x = a | b | c; // or = | /// esta al revez

    
endmodule