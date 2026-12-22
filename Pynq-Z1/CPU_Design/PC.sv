module PC #(
    parameter ADDR_WIDTH = 32
) (
    input  wire                   clk,
    input  wire                   reset_n,
    input  wire                   en,
    input  wire                   halt,     
    input  wire                   branch,
    input  wire signed [5:0]      branch_offset,
    output reg  [ADDR_WIDTH-1:0]  address
);

    // Sign-extend 6-bit branch_offset to ADDR_WIDTH and shift left by 2
    wire [ADDR_WIDTH-1:0] offset_ext = {{(ADDR_WIDTH-6){branch_offset[5]}}, branch_offset} << 2;
    wire [ADDR_WIDTH-1:0] next_address;
    always @(posedge clk or negedge reset_n) begin
        if (reset_n == 1'b0) begin
            address <= 32'h00000000; // The First Instruction lies at 0x40000000 (32 bit Wide)
        end else if (en && !halt) begin
            
                address<=next_address;
            
        end
        
//            if (branch)
//                address <= address + offset_ext;
//            else
//                address <= address + 32'd4;
//        end
//    end
end
    assign next_address = branch?(address+offset_ext):address + 32'd4;
    
endmodule
