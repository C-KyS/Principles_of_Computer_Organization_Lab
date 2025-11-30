`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    15:45:38 04/22/2025 
// Design Name: 
// Module Name:    TOP 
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
module TOP(
	input clk_LED,//数码管时钟信号
	
	input rst_,//复位时钟信号
	
	input [31:0]Data,//输入
	input clk_A,//A时钟信号
	input clk_B,//B时钟信号
	input clk_F,//FR寄存器、F结果寄存器时钟信号
	
	output [3:0]output_FR,//输出FR标志寄存器结果
	output [3:0]which,//数码管片选
	output [7:0]seg//数码管段选
    );
	wire[31:0]A;
	wire[31:0]B;
	wire[31:0]ALU_OP;
	wire[31:0]res;
	
	wire[3:0]FR;//临时标志计算结果
	wire[31:0]F; 
	reg[31:0]F_out;//运算结果数据
	
	
	ALU_input_reg inputA(Data,clk_A,rst_,A);//A暂存
	ALU_input_reg inputB(Data,clk_B,rst_,B);//B暂存
	//ALU_input_reg inputALU_OP(Data,clk_F,rst_,ALU_OP);//ALU_OP暂存
	
	ALU_mul ALU1(Data,A,B,res,FR);//ALU运算
	
	
	ALU_output_reg output1(res,FR,clk_F,rst_,F,output_FR);//暂存运算F结果，输出FR结果
	
	Display led1(clk_LED,F_out[31:0],which,seg);
	
	
	always@(*)begin
		F_out=F;
	end
endmodule
