/// Ejercicio 2 Flip Flop D

`define DUMPSTR(x) `"x.vcd`" // para todos los archivos, crea el archivo .vcd
`timescale 100 ns / 10 ns // tiempo de simulacion

module FFD_tb ();

    parameter DURATION = 10;

    //reg test_j, test_k, test_clk;
    //wire test_q;
    reg clk, d;
    wire q;

    FFD UUT_ffjk(
        .clk(clk),
        // .clk(test_clk),
        .d(d),
        .q(q)
    );

always #5 clk = ~clk;
always #10 d = ~d;

initial begin

    $dumpfile(`DUMPSTR(`VCD_OUTPUT));
    $dumpvars(0, FFD_tb);

    #(DURATION) $display ("test complete");
    
    clk = 0;
    d=0;
    #100;
    $finish;
end

endmodule