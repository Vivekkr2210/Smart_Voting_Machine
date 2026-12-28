`timescale 1ns/1ps

module decoder2_4_tb;

reg [1:0] candidate;
reg enable;

wire [3:0] decoded_vote;

decoder2_4 dut (
    .enable(enable),
    .data_in(candidate),
    .data_out(decoded_vote)
);

initial begin

    enable = 0;
    candidate = 0;
    #10;

    enable = 1;

    candidate = 2'b00;
    #10;

    candidate = 2'b01;
    #10;

    candidate = 2'b10;
    #10;

    candidate = 2'b11;
    #10;

    enable = 0;
    #10;

    $finish;

end

initial begin
    $monitor("Time=%0t enable=%b candidate=%b decoded_vote=%b",
             $time, enable, candidate, decoded_vote);
end

endmodule
