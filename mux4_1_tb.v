`timescale 1ns/1ps

module mux4_1_tb;

reg [1:0] in0, in1, in2, in3;
reg [1:0] sel;

wire [1:0] y;

mux4_1 dut (
    .data_in({in3, in2, in1, in0}),
    .sel(sel),
    .data_out(y)
);

initial begin

    in0 = 2'b00;
    in1 = 2'b01;
    in2 = 2'b10;
    in3 = 2'b11;

    sel = 2'b00;
    #10;

    sel = 2'b01;
    #10;

    sel = 2'b10;
    #10;

    sel = 2'b11;
    #10;

    $finish;

end

initial begin
    $monitor("Time=%0t sel=%b selected_candidate=%b",
             $time, sel, y);
end

endmodule
