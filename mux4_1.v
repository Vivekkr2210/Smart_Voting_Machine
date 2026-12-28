

module mux4_1 (
	input [7:0] data_in,
	input [1:0] sel,
	output reg [1:0] data_out
);

always @(*) begin
	data_out= data_in[sel*2 +: 2];

end

endmodule

