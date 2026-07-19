module ej_4a(
    input wire a,
    input wire b,
    input wire c,
    input wire d,
    input wire e,
    input wire f,
    output wire x
);

 assign x = ~( (a & ~b) | (~c & d) | (e & f) );
//assign x = ( (~a | b) & (c | ~d) & (~e | ~f) );
//~

endmodule