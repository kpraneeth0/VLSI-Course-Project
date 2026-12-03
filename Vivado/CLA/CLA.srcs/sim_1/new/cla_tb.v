`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/15/2026 02:00:01 PM
// Design Name: 
// Module Name: cla_tb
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



module tb_cla_4bit;
    reg  [3:0] A, B;
    reg        Cin;
    wire [3:0] S;
    wire       Cout;

    cla uut (.A(A), .B(B), .Cin(Cin), .S(S), .Cout(Cout));

    initial begin
        A = 4'b0000; B = 4'b0000; Cin = 0; #10;
        A = 4'b0101; B = 4'b0011; Cin = 0; #10; 
        A = 4'b1111; B = 4'b0000; Cin = 1; #10;
        A = 4'b1010; B = 4'b0111; Cin = 1; #10; 
        $finish;
    end
endmodule
