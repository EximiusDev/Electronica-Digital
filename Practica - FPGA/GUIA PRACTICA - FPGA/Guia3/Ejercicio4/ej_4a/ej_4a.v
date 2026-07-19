module ej_4a(
    input [3:0] bus_entrada,
    output [2:0] bus_salida
    /*
    input wire a,
    input wire b,
    input wire c,
    input wire d,
    output wire x2,
    output wire x1,
    output wire x0
    */
);
wire d3 = bus_entrada[3];
wire d2 = bus_entrada[2];
wire d1 = bus_entrada[1];
wire d0 = bus_entrada[0];

wire p1 = bus_salida[0];
wire p2 = bus_salida[1];
wire p3 = bus_salida[2];
/*
wire d3 = a;
wire d2 = b;
wire d1 = c;
wire d0 = d;
*/
// P1
assign p1 = d3 ^ d2 ^ d0;    
assign p2 = d3 ^ d1 ^ d0; 
assign p3 = d2 ^ d1 ^ d0; 

endmodule



















/*
module Ej3_A(
    input wire a,
    input wire b,
    input wire c,
    input wire d,
    output wire x
);

assign x = a & b & c & d;


endmodule
*/