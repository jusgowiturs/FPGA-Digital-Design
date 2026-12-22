module instr_decoder #(
    parameter int INSTR_WIDTH = 32
)(
    input  logic [INSTR_WIDTH-1:0] instruction,
    output logic [1:0]        op,
    output logic              I,
    output logic              B,
    output logic [2:0]        rd,
    output logic [2:0]        rs1,
    output logic [2:0]        rs2,
    output logic signed [5:0] immediate
);

// Instruction	16-bit hex	32-bit hex
// ADD R1, R2, R3	08C3	000008C3
// SUB R1, R2, R3	48C3	000048C3
// AND R1, R2, R3	88C3	000088C3
// MUL R1, R2, R3	C8C3	0000C8C3
// ADDI R1, R2, 5	28C5	000028C5
// SUBI R1, R2, 3	68C3	000068C3
// ANDI R1, R2, 7	A8C7	0000A8C7
// MULI R1, R2, 2	E8C2	0000E8C2

    assign op = instruction[15:14]; // Four Operation codes: 00=ADD, 01=SUB, 10=AND, 11=MUL or BRANCH BEQ,BNE,BLT,BGT
    assign I  = instruction[13];
    assign B  = instruction[12];

    assign rd  = instruction[11:9];
    assign rs1 = instruction[8:6];

    // always_comb begin
    //     rs2       = '0;
    //     immediate = '0;

    //      if (B) begin
    //         // Branch instruction
    //         // RD field is interpreted as RS2
    //         rs2       = instruction[11:9];
    //         immediate = $signed(instruction[5:0]);
    //     end

    //     else if (I) begin
    //         // Immediate instruction
    //         immediate = $signed(instruction[5:0]);
    //     end

    //     else begin
    //         // Register instruction
    //         rs2 = instruction[2:0];
    //     end

    // end
assign rs2       = B ? instruction[11:9] : (I ? 3'b000 : instruction[5:3]);
assign immediate = (B | I) ? $signed(instruction[5:0]) : 6'sd0;
endmodule