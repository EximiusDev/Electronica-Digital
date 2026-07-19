module priority(
    input [7:0] ocho_entradas,
    output [3:0] BCD
);

always @(*) begin
    if (ocho_entradas[7]) BCD = 4b1000;
    else if (ocho_entradas[6]) BCD = 4b0111
    
end

endmodule