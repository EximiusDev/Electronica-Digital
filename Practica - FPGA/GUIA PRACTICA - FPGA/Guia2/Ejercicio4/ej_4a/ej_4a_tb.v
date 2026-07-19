`define DUMPSTR(x) `"x.vcd`" // para todos los archivos, crea el archivo .vcd
`timescale 100 ns / 10 ns // tiempo de simulacion

module ej_4a_tb ( );

        parameter DURATION = 10;

    /*
    reg clk = 0;
    */

    reg test_a, test_b, test_c, test_d, test_e, test_f;
    wire test_x;

    ej_4a UUT_ej_4a(
    .a(test_a),
    .b(test_b),
    .c(test_c),
    .d(test_d),
    .e(test_e),
    .f(test_f),
    .x(test_x)
    );

    integer i;
reg [5:0] i_b;

    initial begin
        $dumpfile(`DUMPSTR(`VCD_OUTPUT)); // genera el archivo de salida de la simulacion
        $dumpvars(0, ej_4a_tb); // guarda todo los datos temporales del modulo and_1_bit(0 =  todo)
        
        
        for(i=0; i<64; i = i+1) begin
            #1
            i_b = i;
            test_a = i_b[5];
            test_b = i_b[4];
            test_c = i_b[3];
            test_d = i_b[2];
            test_e = i_b[1];
            test_f = i_b[0];
            //#1
        end

        #10 // siempre va antes de algo

        // #(DURATION) $display("Fin de la simulacion"); //pone el mensaje en la terminal
        $finish; // termina la simulacion

    end

endmodule