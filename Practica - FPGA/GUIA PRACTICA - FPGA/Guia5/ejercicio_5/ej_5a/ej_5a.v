/// Ejercicio 5a - Flip Flop JK
//Resetear y setear el flip-flop de forma asincrónica;

module ej_5a (
    input clk, j, k, pr, ps, ///ver si esta bien
    output reg q
);

wire [3:0] rsjk = {pr, ps,j,k};

always @(posedge clk, posedge pr, posedge ps) begin
 // si pongo el JK en el always @ hago que sea asincronico
    
    /// Forma con if DESACTUALIZADO (EJERCICIO 1)
    /*
    if(j==0)
        if(k==0)
            q = q;
        else
            q = 0;        
    else
        if(k==0)
            q = 1;
        else
        q = ~q;
    */
    
    // alternativa con case

    casez(rsjk) /// uso el wire rsjk (bus de 4 bits)
        4'b1??? : q <= 0; /// los ? son para los no importa, para dar prioridad
        4'b01?? : q <= 1;
        4'b0000 : q <= q;
        4'b0001 : q <= 0;
        4'b0010 : q <= 1;
        4'b0011 : q <= ~q;
    endcase
    
end

endmodule