module vote_counter #(
    parameter WIDTH = 8
)(
    input wire clk,
    input wire rst_n,

    input wire [3:0] vote_pulse,

    output reg [WIDTH-1:0] count_A,
    output reg [WIDTH-1:0] count_B,
    output reg [WIDTH-1:0] count_C,
    output reg [WIDTH-1:0] count_D
);

always @(posedge clk or negedge rst_n) begin

    if (!rst_n) begin

        count_A <= 0;
        count_B <= 0;
        count_C <= 0;
        count_D <= 0;

    end

    else begin

        if (vote_pulse[0])
            count_A <= count_A + 1'b1;

        if (vote_pulse[1])
            count_B <= count_B + 1'b1;

        if (vote_pulse[2])
            count_C <= count_C + 1'b1;

        if (vote_pulse[3])
            count_D <= count_D + 1'b1;

    end

end

endmodule
