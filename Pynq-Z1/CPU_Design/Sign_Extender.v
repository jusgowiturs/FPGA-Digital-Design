`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/15/2026 10:20:43 AM
// Design Name: 
// Module Name: Sign_Extender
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


module Sign_Extender#(DATA_WIDTH = 32,Immediate_Width=6)( input wire [Immediate_Width-1:0] immediate_input,
output wire[DATA_WIDTH-1:0] extended_Arg2);
assign extended_Arg2 = {{(DATA_WIDTH-Immediate_Width){immediate_input[Immediate_Width-1]}}, immediate_input};

//{{{DATA_WIDTH-6}{1'b[0]}},immdiate_input}
//assign extended_Arg2 = {26'b0,immediate_input};
endmodule
