`define DUMPSTR(x) `"x.vcd`" // para todos los archivos, crea el archivo .vcd
`timescale 100 ns / 10 ns // tiempo de simulacion

module and_1_bit_tb ( );
    
    parameter DURATION = 10; // cada ciclo tiene 10 de duracion
    
    reg clk = 0; // Registro de clock inicializado en 0
    always #0.5 clk = ~clk; // cada media duracion de ciclo cambia el valor del clock

    reg test_a, test_b; // registro de nombre test_a
    wire test_x;  // cablr de nombre test_x

    and_1_bit UUT_and_1_bit( //pongo un nombre al modulo and_1_bit llamado UUT_and_1_bit para la simulacion
        .a(test_a), // pongo el la entrada a con test_a
        .b(test_b),
        .x(test_x)
    );

    // Necesario para el for
    /*
    integer i; // 
    reg [1:0] i_b; // registro de 2^(1) o 2 bits llamado i_b
    //
    */
    

    initial begin
        $dumpfile(`DUMPSTR(`VCD_OUTPUT)); // genera el archivo de salida de la simulacion
        $dumpvars(0, and_1_bit_tb); // guarda todo los datos temporales del modulo and_1_bit(0 =  todo)
        
        //

        #1 // espero un ciclo para empezar la secuencia
        test_a = 0; test_b = 0; // pongo a el regustro test_a y test_b en 0
        #1  // espero un ciclo
        test_a = 0; test_b = 1;
        #1
        test_a = 1; test_b = 0;
        #1   // espero un ciclo
        test_a = 1; test_b = 1;

        #10

        /*
        for (i=0; i<4; i=i+1) 
    begin
        //$display ("Current loop # %0d", i); // muestro en la terminal
        //$display ("Current loop # %0b", i); // muestro en la terminal
        
        #1
        i_b = i; // convierto un entero en binario
        test_a = i_b[1]; //
        test_b = i_b[0];
    end
    */

        #(DURATION) $display("Fin de la simulacion"); //pone el mensaje en la terminal
        $finish; // termina la simulacion
    end
endmodule