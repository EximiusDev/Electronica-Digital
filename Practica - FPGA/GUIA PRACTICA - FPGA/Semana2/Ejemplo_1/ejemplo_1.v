module ejemplo_1 (
    //ports
    input wire a, /// entradas 
    input wire b,
    output reg s /// registro ("salida")
);
always @(a,b) begin // cada vez que cambie a o b llamamos al proceso
    if(a==1)begin
        if(b==1)begin
            s=1;
        end
        else
            s=0;
    end
    else
    s=0;
    
end
    
endmodule