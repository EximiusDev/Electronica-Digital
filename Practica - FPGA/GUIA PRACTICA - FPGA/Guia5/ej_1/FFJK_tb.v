// Ejercicio 1 Flip Flop JK


`define DUMPSTR(x) `"x.vcd`" // para todos los archivos, crea el archivo .vcd
`timescale 100 ns / 10 ns // tiempo de simulacion


module FFJK_tb ();

    parameter DURATION = 10;

    //reg test_j, test_k, test_clk;
    //wire test_q;
    reg  j, k;
    reg clk,
    wire q;

    FFJK UUT_ffjk(
        //.clk(clk),
        // .clk(test_clk),
        .k(k),
        .j(j),
        .q(q)
    );

always #5 clk = ~clk;
always #10 {j,k} = {j,k} + 1;

initial begin

    $dumpfile(`DUMPSTR(`VCD_OUTPUT));
    $dumpvars(0, FFJK_tb);

    #(DURATION) $display ("test complete");
    
    clk = 0;
    j=0;
    k=0;
    #100;
    $finish;
end

endmodule