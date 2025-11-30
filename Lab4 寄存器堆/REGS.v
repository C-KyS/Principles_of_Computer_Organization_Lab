`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    20:37:17 04/29/2025 
// Design Name: 
// Module Name:    REGS 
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
module REGS(
	input rst,//清零信号
	
	input clk,//写入时钟信号（按键开关）
   input Write_Reg,//写控制信号（逻辑开关）
   input [4:0]R_Addr_A,//A端口读寄存器地址
   input [4:0]R_Addr_B,//B端口读寄存器地址
   input [4:0]W_Addr,//写寄存器地址
   input [31:0]W_Data,//写入数据
	
	output [31:0]R_Data_A,//A端口读出数据    
	output [31:0]R_Data_B//B端口读出数据
	);
	integer i;
	reg[31:0] REG_Files[0:31];//定义32个32位寄存器  
	initial REG_Files[0]<=32'h00000000;//x0寄存器数值为全0
	initial REG_Files[1]<=32'h80000001;//x1寄存器数值设为8000_0011
	initial REG_Files[2]<=32'h00000001;//x2寄存器数值设为0000_0001
	initial
		for(i=3;i<32;i=i+1) REG_Files[i]<=0;//其余寄存器数值设为全0
		
   always@(posedge clk or posedge rst)
		begin
        if(rst)//复位信号有效
				for(i=0;i<32;i=i+1) REG_Files[i]<=0;
        else
            if(Write_Reg) REG_Files[W_Addr]<=W_Data;
		end
    
	assign R_Data_A=REG_Files[R_Addr_A];
   assign R_Data_B=REG_Files[R_Addr_B];
	
endmodule
