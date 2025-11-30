module REGS_ALU(
	input clk_LED,//数码管时钟信号
	input clk,//写入时钟信号（按键控制）
	input rst,//清零信号
	
   input [4:0]R_Addr_A,//A读端口寄存器地址
   input [4:0]R_Addr_B,//B读端口寄存器地址
   input [4:0]W_Addr,//写寄存器地址
	input Write_Reg,//读写控制信号
	
   //output [31:0]R_Data_A,//A端口读出数据
   //output [31:0]R_Data_B,//B端口读出数据

   input [3:0] OP,//运算操作符编码
	
	output [3:0]FLAGS,//运算标志寄存器结果   
   //output [31:0]ALU_F,//运算结果F
	
	output [3:0]which,//数码管片选
	output [7:0]seg//数码管段选
	);
    
	 REGS REGS_1(rst, clk, Write_Reg, R_Addr_A, R_Addr_B, W_Addr, ALU_F, R_Data_A, R_Data_B);
	  
	 ALU ALU_1(OP, R_Data_A, R_Data_B, ALU_F, FLAGS);
	 //assign W_Data = ALU_F;
	 Display led1(clk_LED,ALU_F,which,seg);
	 
endmodule
