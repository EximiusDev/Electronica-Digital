`define DUMPSTR(x) `"x.vcd`" // para todos los archivos, crea el archivo .vcd
`timescale 100 ns / 10 ns // tiempo de simulacion

module ejerc_3c_tb ( );

        parameter DURATION = 10;

    /*
    reg clk = 0;
    */

    reg test_a, test_b, test_c, test_d;
    wire test_x;

    ejerc_3c UUT_ejerc_3c(
    .a(test_a),
    .b(test_b),
    .c(test_c),
    .d(test_d),
    .x(test_x)
    );

    integer i;
reg [3:0] i_b;

    initial begin
        $dumpfile(`DUMPSTR(`VCD_OUTPUT)); // genera el archivo de salida de la simulacion
        $dumpvars(0, ejerc_3c_tb); // guarda todo los datos temporales del modulo and_1_bit(0 =  todo)
        
        //
        /*
        #1 // espero un ciclo para empezar la secuencia
        test_a = 0; test_b = 0; test_c = 0; test_d = 0;// pongo a el regustro test_a y test_b en 0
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
        */
        
        for(i=0; i<16; i = i+1) begin
            #1
            i_b = i;
            test_a = i_b[3];
            test_b = i_b[2];
            test_c = i_b[1];
            test_d = i_b[0];
            //#1
        end

        #10 // siempre va antes de algo

        // #(DURATION) $display("Fin de la simulacion"); //pone el mensaje en la terminal
        $finish; // termina la simulacion

    end

endmodule