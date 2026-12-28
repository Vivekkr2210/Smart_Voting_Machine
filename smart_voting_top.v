module smart_voting_top #(
    parameter WIDTH = 8
)(
    input wire clk,
    input wire rst_n,
    input wire [1:0] sel,
    input wire vote_btn,

    output wire [WIDTH-1:0] count_A,
    output wire [WIDTH-1:0] count_B,
    output wire [WIDTH-1:0] count_C,
    output wire [WIDTH-1:0] count_D
);

// candidate id

wire [1:0] candidateA_id;
wire [1:0] candidateB_id;
wire [1:0] candidateC_id;
wire [1:0] candidateD_id;

assign candidateA_id = 2'b00;
assign candidateB_id = 2'b01;
assign candidateC_id = 2'b10;
assign candidateD_id = 2'b11;

// internal signals

wire [1:0] selected_candidate;
wire [3:0] decoded_vote;
wire [3:0] registered_vote;
wire [3:0] vote_pulse;

wire accept_vote;

// Button edge detection

reg vote_btn_prev;

always @(posedge clk or negedge rst_n) begin
    if (!rst_n)
        vote_btn_prev <= 1'b0;
    else
        vote_btn_prev <= vote_btn;
end

assign accept_vote = vote_btn & ~vote_btn_prev;

// Instantiate the modules
// block 1: Candidate Selection
mux4_1 candidate_selector (
    .data_in({candidateD_id, candidateC_id, candidateB_id, candidateA_id}),
    .sel(sel),
    .data_out(selected_candidate)
);      

// block 2: Vote Decoding
decoder2_4 vote_decoder (
    .enable(accept_vote),
    .data_in(selected_candidate),
    .data_out(decoded_vote)
);

// block 3: Vote Registration
vote_register vote_reg (
    .clk(clk),
    .rst_n(rst_n),
    .en(accept_vote),
    .decoded_vote(decoded_vote),
    .registered_vote(registered_vote),
    .vote_pulse(vote_pulse)
);  


// block 4: Vote Counting
vote_counter #(
    .WIDTH(WIDTH)
) vote_counter_inst (
    .clk(clk),
    .rst_n(rst_n),
    .vote_pulse(vote_pulse),
    .count_A(count_A),
    .count_B(count_B),
    .count_C(count_C),
    .count_D(count_D)
);

endmodule   
