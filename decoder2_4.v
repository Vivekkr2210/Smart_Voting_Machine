 

module decoder2_4 (
	input [1:0] data_in,
	input enable,
	output reg [3:0] data_out
);

always @(*) begin
	data_out = 4'd0;
	if (enable) begin
	
		case(data_in) 
			2'd0: data_out = 4'b0001;
			2'd1: data_out = 4'b0010;
			2'd2: data_out = 4'b0100;
			2'd3: data_out = 4'b1000;
			
			default: data_out = 4'b0000;
		endcase
	end
end

endmodule

