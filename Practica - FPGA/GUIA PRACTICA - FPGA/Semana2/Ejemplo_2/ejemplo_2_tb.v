// HECHO POR LA PROFE

`default_nettype none
`define DUMPSTR(x) `"x.vcd`"
`timescale 100 ns / 10 ns

module ejemplo_2_tb();

parameter DURATION = 10;

reg clk = 0;
always #0.5 clk = ~clk;

reg [3:0] test_a, test_b, test_comp;
wire [3:0] test_s;

ejemplo_2 UUT (
    .a(test_a),
    .b(test_b),
    .comp(test_comp),
    .s(test_s)
);

integer i;
reg [1:0] i_b;

initial begin

    $dumpfile(`DUMPSTR(`VCD_OUTPUT));
    $dumpvars(0, ejemplo_2_tb);

  //  for (i=0; i<4; i=i+1)
  /*  begin
        $display ("Current loop # %0d", i);
        $display ("Current loop # %0b", i);*/
        
        #1 // espera 1 ciclos de reloj
        test_a = 4'b0011; // entrada de 4 bits = (0011)
        test_b = 4'b1100;
        test_comp = 4'b1011;
        #5 // espera 5 ciclos de reloj
        test_comp = 4'b1000;

 //end

    #(DURATION) $display("End of simulation");
    $finish;
end

endmodule