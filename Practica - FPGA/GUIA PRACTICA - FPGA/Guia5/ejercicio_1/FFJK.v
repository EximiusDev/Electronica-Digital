/// Ejercicio 1 Flip Flop JK

module FFJK (
    input clk, j, k, ///ver si esta bien
    output reg q
);

wire [1:0] JK = {j,k};

always @(posedge clk) begin
// always @(posedge clk, JK) begin // si pongo el JK en el always @ hago que sea asincronico
    
    /// Forma con if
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

    case(JK) /// uso el wire JK (bus de 2 bits)
        // asignacion en paralelo
        2'b11 : q <= ~q; // cuando JK de 2 bits tiene el valor b11 ( b11 = ambos bits en alto)
        2'b10 : q <= 1;
        2'b01 : q <= 0;
        2'b00 : q <= q;
        /* asignacion secuencial
        2'b11 : q = ~q;
        2'b10 : q = 1;
        2'b01 : q = 0;
        2'b00 : q = q;
        */
    endcase
    
end



endmodule