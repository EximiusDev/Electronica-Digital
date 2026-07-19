`define DUMPSTR(x) `"x.vcd`" // para todos los archivos, crea el archivo .vcd
`timescale 100 ns / 10 ns // tiempo de simulacion

module ejemplo2_nor_tb ( );

        parameter DURATION = 10;

    /*
    reg clk = 0;
    */

    reg test_a, test_b, test_c;
    wire test_x;

    ejemplo2_nor UUT_ejemplo2_nor(
    .a(test_a),
    .b(test_b),
    .c(test_c),
    .x(test_x)
    );

    initial begin
        $dumpfile(`DUMPSTR(`VCD_OUTPUT)); // genera el archivo de salida de la simulacion
        $dumpvars(0, ejemplo2_nor_tb); // guarda todo los datos temporales del modulo and_1_bit(0 =  todo)
        
        //

        #1 // espero un ciclo para empezar la secuencia
        test_a = 0; test_b = 0; test_c = 0;// pongo a el regustro test_a y test_b en 0
        #1  // espero un ciclo
        test_a = 0; test_b = 0;  test_c = 1;
        #1
        test_a = 0; test_b = 1;  test_c = 0;
        #1  // espero un ciclo
        test_a = 0; test_b = 1;  test_c = 1;
        
        #1
        test_a = 1; test_b = 0; test_c = 0;
        #1
        test_a = 1; test_b = 0; test_c = 1;
        #1
        test_a = 1; test_b = 1; test_c = 0;
        #1
        test_a = 1; test_b = 1; test_c = 1;


        #10
        // #(DURATION) $display("Fin de la simulacion"); //pone el mensaje en la terminal
        $finish; // termina la simulacion

    end

endmodule