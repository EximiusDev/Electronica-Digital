module ejerc_3c(
    input wire a,
    input wire b,
    input wire c,
    input wire d,
    output wire x
);


assign x = ((~a&~b&~c) | (~a&~c&~d) | (b&c&d) | (a&b&c) | (~a&~b&c&~d) | (a&b&~c&d) | (a&~b&~c&~d) | (a&~b&c&d));
//assign x = ((a|b|~c|~d) & (a|~b|c|~d) & (a|~b|~c|d) & (~a|~b|c|d) & (~a|b|c|~d) & (~a|b|~c|d));

endmodule;