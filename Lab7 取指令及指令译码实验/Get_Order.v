//取指令模块
module Get_Order(
	input IR_Write,//IR写控制信号，按键
	input PC_Write,//PC写控制信号，按键
	input [31:0] IR,
	input clk_im,
	input clk_n,
	output reg [31:0] PC,
	output reg [31:0] inst
	);
	
	initial
	begin
		PC=0;
	end
	always@(posedge clk_im or posedge clk_n)
	begin
		if(IR_Write==1)
		begin
			inst<=IR;
			PC<=PC+4;
		end
		else if(clk_n==1)
		begin
			PC<=0;
		end
	end

endmodule
