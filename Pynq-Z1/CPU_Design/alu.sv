`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/09/2026 01:28:33 PM
// Design Name: 
// Module Name: alu
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module alu#(
    parameter WIDTH =32)(
        input wire  [WIDTH-1:0]     a,b,
        input wire  [1:0]           op,
        input wire                  Branch,
        output reg [WIDTH-1:0]      result,
        output wire                 branch_taken
    );
    localparam  OP_ADD  =   2'b00;
    localparam  OP_SUB  =   2'b01;
    localparam  OP_AND  =   2'b10;
    localparam  OP_MUL  =   2'b11;

    always@(*) begin
        //result = {(WIDTH-1){1'b0}};
        case(op)
            OP_ADD:
                result = {{WIDTH{1'b0}}, a}
                       + {{WIDTH{1'b0}}, b};

            OP_SUB:
                result = {{WIDTH{1'b0}}, a}
                       - {{WIDTH{1'b0}}, b};

            OP_AND:
                result = {{WIDTH{1'b0}}, (a & b)};

            OP_MUL:
                result = a * b;

            default:
                result = {(WIDTH-1){1'b0}};
        endcase
    end
     // Branch condition: equality comparison
    //      - Branch = 0 ? branch_taken = 0
    //      - Branch = 1, a == b ? branch_taken = 1
    //      - Branch = 1, a != b ? branch_taken = 0
    assign branch_taken = Branch && (a == b);

    endmodule
