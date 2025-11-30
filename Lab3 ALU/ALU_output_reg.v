`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    15:22:44 04/22/2025 
// Design Name: 
// Module Name:    ALU_output_reg 
// Project Name: 
// Target Devices: 
// Tool versions: 
// Description: 
//
// Dependencies: 
//
// Revision: 
// Revision 0.01 - File Created
// Additional Comments: 
//
//////////////////////////////////////////////////////////////////////////////////
module ALU_output_reg(
	input [32:0]ALU_res,//ALU计算得到的结果
	input [3:0]ALU_flags,//ALU计算得到的标志寄存器flags
	input clk,//标志寄存器FR、计算结果F寄存器时钟信号
	input rst_,//复位时钟信号，低有效
		
	output reg[31:0]output_F,//结果寄存器，存放计算结果
	output reg[3:0]output_FR//标志寄存器，存放flags结果
    );
	
	always@(posedge rst_ or posedge clk)begin
		if(rst_)begin//复位
			output_F<=32'b0;
			output_FR<=4'b1000;
		end
		else begin
			output_F<=ALU_res[31:0];
			output_FR<=ALU_flags;
		end
	end

endmodule
