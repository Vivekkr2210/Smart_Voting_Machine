module vote_register (
    input wire clk,
    input wire rst_n,
    input wire en,

    input wire [3:0] decoded_vote,

    output reg [3:0] registered_vote,
    output reg [3:0] vote_pulse
);

always @(posedge clk or negedge rst_n) begin

    if (!rst_n) begin
        registered_vote <= 4'b0000;
        vote_pulse      <= 4'b0000;
    end

    else begin

        vote_pulse <= 4'b0000;

        if (en) begin
            registered_vote <= decoded_vote;
            vote_pulse      <= decoded_vote;
        end

    end

end

endmodule
