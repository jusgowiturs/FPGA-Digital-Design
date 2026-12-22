module PC #(
	parameter int ADDR_WIDTH = 32
) (
	input  logic             clk,
	input  logic             reset_n,
	input  logic             branch,
	//input  logic [ADDR_WIDTH-1:0] branch_offset,
	input  logic signed [5:0]       branch_offset,
	output logic [ADDR_WIDTH-1:0] address
);

	always @(posedge clk or negedge reset_n) begin
		if (reset_n==1'b0)
			address <= '0;
		else if (branch)
			//address <= address + branch_offset;
			// sign-extend the 6-bit offset to ADDR_WIDTH bits, then shift left by 2
			address <= address +
               ({{(ADDR_WIDTH-6){branch_offset[5]}}, branch_offset} << 2);
		else
			address <= address + ADDR_WIDTH'(4);
	end

endmodule
