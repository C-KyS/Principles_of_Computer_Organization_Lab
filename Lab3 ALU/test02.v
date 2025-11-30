`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   14:27:15 04/29/2025
// Design Name:   TOP
// Module Name:   C:/CYH/COALab/Lab1/Lab1_3/test02.v
// Project Name:  Lab1_3
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: TOP
//
// Dependencies:
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
////////////////////////////////////////////////////////////////////////////////

module test02;

	// Inputs
	reg clk_LED;
	reg rst_;
	reg [31:0] Data;
	reg clk_A;
	reg clk_B;
	reg clk_F;

	// Outputs
	wire [3:0] output_FR;
	wire [2:0] which;
	wire [7:0] seg;

	// Instantiate the Unit Under Test (UUT)
	TOP uut (
		.clk_LED(clk_LED), 
		.rst_(rst_), 
		.Data(Data), 
		.clk_A(clk_A), 
		.clk_B(clk_B), 
		.clk_F(clk_F), 
		.output_FR(output_FR), 
		.which(which), 
		.seg(seg)
	);

	initial begin
		// Initialize Inputs
		clk_LED = 0;
		rst_ = 0;
		Data = 0;
		clk_A = 0;
		clk_B = 0;
		clk_F = 0;

		// Wait 100 ns for global reset to finish
		#100;
        
		// Add stimulus here

	end
      
endmodule

