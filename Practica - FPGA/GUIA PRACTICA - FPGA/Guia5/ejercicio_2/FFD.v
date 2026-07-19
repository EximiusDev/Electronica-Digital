/// Ejercicio 2 Flip Flop D

module FFD (
    input clk, d, ///ver si esta bien
    output reg q
);

always @(posedge clk) begin

    q = d;
    
end

endmodule