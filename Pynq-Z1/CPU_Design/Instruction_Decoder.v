
`timescale 1ns / 1ps

module instr_decoder #(
    parameter INSTR_WIDTH = 32
)(
    input  wire                   rstb_busy,
    input  wire [INSTR_WIDTH-1:0] instruction,

    output wire [1:0]        op,
    output wire              I,
    output wire              B,
    output wire                   reg_write,   // NEW: Connect to RegisterFile_0/write_en
    output wire                   halt,        // NEW: Connect to PC_0/halt (optional)
    output wire [2:0]        rd,
    output wire [2:0]        rs1,
    output wire [2:0]        rs2,
    output wire signed [5:0] immediate
);

// Instruction format:
//
// Instruction       16-bit hex    32-bit hex
// ADD R1, R2, R3       08C3        000008C3
// SUB R1, R2, R3       48C3        000048C3
// AND R1, R2, R3       88C3        000088C3
// MUL R1, R2, R3       C8C3        0000C8C3
// ADDI R1, R2, 5       28C5        000028C5
// SUBI R1, R2, 3       68C3        000068C3
// ANDI R1, R2, 7       A8C7        0000A8C7
// MULI R1, R2, 2       E8C2        0000E8C2
//
// Opcode: 00=ADD, 01=SUB, 10=AND, 11=MUL
//
// rstb_busy = 0 : Enable instruction decoding
// rstb_busy = 1 : Disable decoding and force outputs to zero

// Decode operation and instruction type
assign op = !rstb_busy ? instruction[15:14] : 2'b00;
assign I  = !rstb_busy ? instruction[13]    : 1'b0;
assign B  = !rstb_busy ? instruction[12]    : 1'b0;

// Decode destination and first source registers
assign rd  = !rstb_busy ? instruction[11:9] : 3'b000;
assign rs1 = !rstb_busy ? instruction[8:6]  : 3'b000;

// Select second source register:
// Branch instruction : RS2 is encoded in the RD field [11:9]
// Immediate instruction : No second source register
// Register instruction : RS2 is encoded in [5:3]
assign rs2 = !rstb_busy ?
             (B ? instruction[11:9] :
             (I ? 3'b000 : instruction[5:3])) : 3'b000;

// Decode signed 6-bit immediate:
// Used for immediate and branch instructions
// Zero for register-type instructions
assign immediate = (!rstb_busy && (B || I)) ?
                   $signed(instruction[5:0]) : 6'sd0;
                   
// 1. Write to RegisterFile ONLY for ALU R-type/I-type instructions (not Branches, not NOPs)
    assign reg_write = (!rstb_busy) && (!B) && (instruction != 32'd0);

    // 2. Assert halt when executing a self-branch (B == 1, rd == rs1, immediate == 0)
    assign halt = (!rstb_busy) && B && (rd == rs1) && (immediate == 6'sd0);           

endmodule
