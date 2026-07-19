// Ejercicio 1 Flip Flop JK


module FFJK(
    input j, k,
    output reg q
);
/*
initial begin
    q <= 1;
end*/

always@(*) begin
    //
    if(j==0)
        if(k==0)
            q <= q;
        else
            q <= 0;
    else
    if(k==0)
        q<=1;
        else
            q <= ~q;
end

endmodule