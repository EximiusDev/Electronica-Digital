//Ejercicio 1 Gual 2

module and_1_bit (
    input wire a,
    input wire b,
    output wire x
);
wire a_neg = ~a; // porque las entradas estan negadas por construccion del FPGA
wire b_neg = ~b; // porque las entradas estan negadas

//assign x = a & b; //ORIGINAL (Queda negado)
assign x = a_neg & b_neg; // APLICO NEGACION

endmodule