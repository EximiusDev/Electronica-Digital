module ej_9b(
    input wire a,
    input wire b,
    input wire c,
    input wire d,
    output wire x
);

assign x = (a | b) & (a | ~b | ~c) & (b | c | ~d ) & (~a | b | ~c | d);
//assign x = (a&b) | (~a & ~b & c) | (~b & ~c & d) | (a & c & d);
endmodule

/// NO ANDA FALTA CORREGIR