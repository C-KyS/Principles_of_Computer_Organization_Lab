//Ö¸ÁîÒëÂëÆ÷Ä£¿é
module IDI(
	input [31:0] inst,
	output reg [4:0] rs1,rs2,rd,
	output reg [31:0] imm32,
	output reg [6:0] opcode,
	output reg [2:0] funct3,
	output reg [6:0] funct7
	);

	reg [5:0] I_fmt;
	
	always@(*)
	begin
		//Ò»¼¶ÒëÂë
		opcode=inst[6:0];
		rs1=inst[19:15];
		rs2=inst[24:20];
		rd=inst[11:7];
		funct3=inst[14:12];
		funct7=inst[31:25];
				
		case(opcode)
			7'b0010011: I_fmt=6'b1000000;//I1
			7'b0000011: I_fmt=6'b1000000;//I2
			7'b0100011: I_fmt=6'b0100000;//S
			7'b1100011: I_fmt=6'b0010000;//B
			7'b0110111: I_fmt=6'b0001000;//U
			7'b0010111:	I_fmt=6'b0001000;//U
			7'b1101111: I_fmt=6'b0000100;//J1
			7'b1100111: I_fmt=6'b0000100;//J2
			7'b0110011: I_fmt=6'b0000010;//R
			default: 
				I_fmt=0;
		endcase
		case(I_fmt)
			6'b0000010: imm32=0;
			6'b1000000: imm32={{20{inst[31]}},inst[31:20]};//I1.I2
			6'b1000000: imm32={{20{inst[31]}},inst[31:25],inst[11:7]};//S
			6'b0010000: imm32={{20{inst[31]}},inst[7],inst[30:25],inst[11:8],1'b0};//B
			6'b0001000: imm32={inst[31:12],{12{1'b0}}};//U
			6'b0000100: imm32={{12{inst[31]}},inst[19:12],inst[20],inst[30:21],1'b0};//J1,I2
			default: 
				imm32=0;
		endcase	
	end
endmodule
