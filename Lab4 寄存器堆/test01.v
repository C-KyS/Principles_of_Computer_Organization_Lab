`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   21:54:42 04/29/2025
// Design Name:   REGS_ALU
// Module Name:   C:/CYH/COALab/Lab2/Lab2_1/test01.v
// Project Name:  Lab2_1
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: REGS_ALU
//
// Dependencies:
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
////////////////////////////////////////////////////////////////////////////////

module test01;

	// Inputs
	reg clk;
	reg rst;
	reg [4:0] R_Addr_A;
	reg [4:0] R_Addr_B;
	reg [4:0] W_Addr;
	reg Write_Reg;
	reg [3:0] OP;

	// Outputs
	wire [31:0] R_Data_A;
	wire [31:0] R_Data_B;
	wire [3:0] FLAGS;
	wire [31:0] ALU_F;

	// Instantiate the Unit Under Test (UUT)
	REGS_ALU uut (
		.clk(clk), 
		.rst(rst), 
		.R_Addr_A(R_Addr_A), 
		.R_Addr_B(R_Addr_B), 
		.W_Addr(W_Addr), 
		.Write_Reg(Write_Reg), 
		.R_Data_A(R_Data_A), 
		.R_Data_B(R_Data_B), 
		.OP(OP), 
		.FLAGS(FLAGS), 
		.ALU_F(ALU_F)
	);

	initial begin
		// Initialize Inputs
		clk = 0;
		rst = 0;
		R_Addr_A = 0;
		R_Addr_B = 0;
		W_Addr = 0;
		Write_Reg = 0;
		OP = 0;

		// Wait 100 ns for global reset to finish
		#100;
        
		// Add stimulus here
		rst=0;
		Write_Reg = 1;#100
		R_Addr_A = 5'b00001;#100
		R_Addr_B = 5'b00010;#100
		OP = 0;#100
		W_Addr = 5'b00011;#100
		clk = 1;#100
		
		rst=1;#100;
	end
      
endmodule

