`timescale 1ns/1ps

module vote_register_tb;

reg clk;
reg rst_n;
reg en;
reg [3:0] decoded_vote;

wire [3:0] registered_vote;
wire [3:0] vote_pulse;

vote_register dut (
    .clk(clk),
    .rst_n(rst_n),
    .en(en),
    .decoded_vote(decoded_vote),
    .registered_vote(registered_vote),
    .vote_pulse(vote_pulse)
);

always #5 clk = ~clk;

initial begin

    clk = 0;
    rst_n = 0;
    en = 0;
    decoded_vote = 0;

    #12;
    rst_n = 1;

    @(negedge clk);
    en = 1;
    decoded_vote = 4'b0100;

    @(negedge clk);
    en = 0;
    decoded_vote = 4'b0001;

    repeat (2) @(negedge clk);

    en = 1;
    decoded_vote = 4'b1000;

    @(negedge clk);
    en = 0;

    #10;
    $finish;

end

initial begin
    $monitor("Time=%0t rst_n=%b en=%b decoded=%b registered=%b",
             $time, rst_n, en, decoded_vote, registered_vote);

    $dumpfile("vote_register_tb.vcd");
    $dumpvars(0, vote_register_tb);
end

endmodule