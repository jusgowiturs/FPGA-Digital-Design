`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/15/2026 10:56:55 AM
// Design Name: 
// Module Name: MUX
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


module MUX#(WIDTH=32)(input wire[WIDTH-1:0] I_0,I_1,
input wire S,output wire[WIDTH-1:0] Arg2);
assign Arg2 = S? I_1:I_0; //I_1 is sign extended IMmediate Value, I_0 is Reg Scr2 Data Value
endmodule
