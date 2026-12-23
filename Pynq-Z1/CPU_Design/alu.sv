module alu #(
    parameter WIDTH = 32
)(
    input  wire [WIDTH-1:0] a, b,
    input  wire [1:0]       op,
    input  wire             Branch,
    output reg  [WIDTH-1:0] result,
    output reg              branch_taken
);
    always @(*) begin
        // defaults prevent latches
        result       = {WIDTH{1'b0}};
        branch_taken = 1'b0;

        case ({Branch, op})
            3'b000: result = a + b;
            3'b001: result = a - b;
            3'b010: result = a & b;
            3'b011: result = a * b;
            3'b100: branch_taken = (a == b);                   // BEQ
            3'b101: branch_taken = (a != b);                   // BNE
            3'b110: branch_taken = ($signed(a) <  $signed(b)); // BLT
            3'b111: branch_taken = ($signed(a) >= $signed(b)); // BGE
        endcase
    end
endmodule
