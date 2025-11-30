`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    14:07:35 04/22/2025 
// Design Name: 
// Module Name:    ALU_mul 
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
module ALU_mul(
	input [31:0]ALU_OP,//四位功能选择线
	input	[31:0]A,//运算数A
	input [31:0]B,//运算数B
	
	output reg[32:0]F,//运算结果，这里选择33位作为临时运算结果，方便标志寄存器的计算
	output reg[3:0]flags//四位标志寄存器计算结果[ZF,SF,CF,OF]
    );
	
	always@(*)begin
		//根据ALU_OP的不同，选择不同的运算
		case(ALU_OP)
			32'h0000_0000://加法
			begin
				F<=A+B;
				flags[1]<=F[32];//CF
				flags[0]<=A[31]^B[31]^F[31]^F[32];//OF
			end
			
			4'b0001://左移
				F<=A<<B;
			32'H0000_0002://有符号比较
				F<=($signed(A)<$signed(B))?1:0;
			4'b0011://无符号比较
				F<=(A<B)?1:0;
			4'b0100://异或·
				F<=A^B;
			4'b0101://逻辑右移
				F<=A>>B;
			4'b0110://按位或
				F<=A|B;
			4'b0111://按位与
				F<=A&B;
			4'b1000://减法
			begin
				F<=A-B;
				flags[1]<=F[32];//CF
				flags[0]<=A[31]^B[31]^F[31]^F[32];//OF
			end

			4'b1101://算术右移
				F<=$signed(A) >>> B;
		endcase
		flags[3]<=(F==32'd0)?1:0;//ZF
		flags[2]<=F[31];//SF
	end

endmodule
