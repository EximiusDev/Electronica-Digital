//`define DUMPSTR(X) `"x.vcd`"
//`timescale 100 ns/10 ns
`define DUMPSTR(x) `"x.vcd`" // para todos los archivos, crea el archivo .vcd
`timescale 100 ns / 10 ns // tiempo de simulacion


module ej_9b_tb ( );

    parameter DURATION = 10;

    reg test_a, test_b, test_c, test_d;
    wire test_x;

    ej_9b UUT_ej_9b8(
    .a(test_a),
    .b(test_b),
    .c(test_c),
    .d(test_d),
    .x(test_x)
    );

    integer i;
    reg [3:0] i_b;

    initial begin
        $dumpfile(`DUMPSTR(`VCD_OUTPUT));
        $dumpvars(0, ej_9b_tb);

        for( i=0; i<16; i = i+1) begin
            #1
            i_b = i;
            test_a = i_b[3];
            test_b = i_b[2];
            test_c = i_b[1];
            test_d = i_b[0];
        end

        #10
        // #(DURATION) $display("Fin de la simulacion"); //pone el mensaje en la terminal
        $finish;

    end 

endmodule

/// NO ANDA FALTA CORREGIR