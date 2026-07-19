/// Ejercicio 5 Flip Flop JK
///Resetear y setear el flip-flop de forma asincrónica;

`define DUMPSTR(x) `"x.vcd`" // para todos los archivos, crea el archivo .vcd
`timescale 100 ns / 10 ns // tiempo de simulacion

module ej_5a_tb ();

    parameter DURATION = 10;

    //reg test_j, test_k, test_clk;
    //wire test_q;
    reg clk, j, k, pr, ps;
    wire q;

    ej_5a UUT_ffjk(
        .clk(clk),
        // .clk(test_clk),
        .k(k),
        .j(j),
        .pr(pr),
        .ps(ps),
        .q(q)
    );

always #5 clk = ~clk;
always #10 {pr,ps,j,k} = {pr,ps,j,k} + 1;

initial begin

    $dumpfile(`DUMPSTR(`VCD_OUTPUT));
    $dumpvars(0, ej_5a_tb);

    #(DURATION) $display ("test complete");
    
    clk = 0;
    j=0;
    k=0;
    pr=0;
    ps=0;
    #100;
    $finish;
end

endmodule