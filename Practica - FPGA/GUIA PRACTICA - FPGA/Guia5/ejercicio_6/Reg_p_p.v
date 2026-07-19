/// Ejercicio 6 Registro de 4 bits, paralelo a paralelo. con Flip Flop D

module Reg_p_p (
    input selec, // multiplexor de 2 a 1
    input clk,
    input [3:0] bus_ent,
    output reg [3:0] bus_sal // tiene que ser si o si reg
);

always @(posedge clk) begin
    if ( selec) // si selec == 1 
        bus_sal <= bus_ent; // pone un nuevo dato (viene de bus_ent)
    else
        bus_sal <= bus_sal; // retroalimenta la salida con la entrada
        // mantiene dato
end

endmodule