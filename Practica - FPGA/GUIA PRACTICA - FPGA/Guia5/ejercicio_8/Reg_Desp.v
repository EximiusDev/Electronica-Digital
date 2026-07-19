/// Ejercicio 8 Registro Desplazamiento a derecha o izquierda de 4 bits. Con entrada y salida serie. con Flip Flop D

module Reg_Desp (
    input selec,  // multiplexor de 2 a 1 , seleciono desp izq o der
    input clk,
    input entrada, // bus de entrada para desp de datos
    output reg salida // tiene que ser si o si reg
);

reg q0, q1, q2, q3;

always @(posedge clk) begin
    
    if ( selec) // si selec == 1 
        // desplazo a la derecha
        salida = q3;
        q3 = q2;
        q2 = q1;
        q1 = q0;
        qo = entrada;
        // 
    else
    // desplaza a la izquierda
        salida = q0;
        q0 = q1;
        q1 = q2;
        q2 = q3;
        q3 = entrada;

end

endmodule