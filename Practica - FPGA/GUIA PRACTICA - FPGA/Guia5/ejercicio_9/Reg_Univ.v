/// Ejercicio 9 Registro Universal de 4 bits. con Flip Flop D

// ESTA INCOMPLETO

// ESTA INCOMPLETO
// ESTA INCOMPLETO
// ESTA INCOMPLETO
// ESTA INCOMPLETO
// ESTA INCOMPLETO
// ESTA INCOMPLETO
// ESTA INCOMPLETO
// ESTA INCOMPLETO
// ESTA INCOMPLETO
// ESTA INCOMPLETO
// ESTA INCOMPLETO






























module Reg_Univ (
    input [2:0] selec, // multiplexor de 4 a 1
    input clk,
    input [3:0] bus_ent,
    output reg [3:0] bus_sal // tiene que ser si o si reg
);
/*
reg q0, q1, q2, q3;
q3 = bus_sal[3]; // no se puede hacer esto
q2 = bus_sal[2];
q1 = bus_sal[1];
qo = bus_sal[0];
*/

// "reutilizo" (lo integro en un case) el 8 (para para carga y salida serie) y el 6 para paralelo con el case para el multiplexor

always @(posedge clk) begin
    //
    /// Forma con if
    
    if(selec[0] == 0)
        if(selec == 2'b00)
            bus_sal <= bus_sal;
        else // if (selec==b10)
        begin
            /*
            salida = q0;
            q0 = q1;
            q1 = q2;
            q2 = q3;
            q3 = entrada; // falta agregar entrada
            */
        end
    else
        if(selec == 2'b11)
            bus_sal <= bus_ent;
        else //(selec==b01)
        begin
            // desplazo a la derecha
            /*
            salida = q3;
            q3 = q2;
            q2 = q1;
            q1 = q0;
            qo = entrada;
            */
            end
        //*/

    // alternativa con case
        /*
    case(selec) /// uso el wire selec (bus de 4 bits)
        
        2'b11 : bus_sal <= bus_ent;
        2'b10 : q <= 1;
        2'b01 : q <= 0;
        2'b00 : bus_sal <= bus_sal;
    endcase
    */
end


endmodule