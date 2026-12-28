`timescale 1ns / 1ps

module smart_voting_top_tb;

    // inputs

    reg clk;
    reg rst_n;
    reg [1:0] sel;
    reg vote_btn;

    // outputs

    wire [7:0] count_A;
    wire [7:0] count_B;
    wire [7:0] count_C;
    wire [7:0] count_D;

    // Instantiate the Unit Under Test (UUT)

    smart_voting_top uut (
        .clk(clk),
        .rst_n(rst_n),
        .sel(sel),
        .vote_btn(vote_btn),
        .count_A(count_A),
        .count_B(count_B),
        .count_C(count_C),
        .count_D(count_D)
    );

    // Clock generation

    initial begin
        clk = 0;
        forever #5 clk = ~clk; // 100MHz clock
    end

    // Test sequence

    initial begin
        // Initialize inputs
        rst_n = 0;
        sel = 2'b00;
        vote_btn = 0;

        // Wait for global reset
        #10;
        rst_n = 1;

        // Test voting for candidate A
        sel = 2'b00; // Select candidate A
        #10;
        vote_btn = 1; // Press vote button
        #10;
        vote_btn = 0; // Release vote button

        // Test voting for candidate B
        sel = 2'b01; // Select candidate B
        #10;
        vote_btn = 1; // Press vote button
        #10;
        vote_btn = 0; // Release vote button

        // Test voting for candidate C
        sel = 2'b10; // Select candidate C
        #10;
        vote_btn = 1; // Press vote button
        #10;
        vote_btn = 0; // Release vote button

        // Test voting for candidate D
        sel = 2'b11; // Select candidate D
        #10;
        vote_btn = 1; // Press vote button
        #10;
        vote_btn = 0; // Release vote button

        // Finish simulation
        #20;
        $finish;
    end

    initial begin 
        $dumpfile("smart_voting_top.vcd");
        $dumpvars(0, smart_voting_top_tb);  

    // display the count
    
        $monitor("Time: %0t | Count A: %0d | Count B: %0d | Count C: %0d | Count D: %0d", 
                  $time, count_A, count_B, count_C, count_D);
    end

endmodule
