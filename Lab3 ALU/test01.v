`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   10:10:55 04/23/2025
// Design Name:   TOP
// Module Name:   C:/CYH/COALab/Lab1/Lab1_ALU/test08.v
// Project Name:  Lab1_ALU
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

module test01;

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
		rst_ = 1;
		Data = 0;
		clk_A = 0;
		clk_B = 0;
		clk_F = 0;

		// Wait 100 ns for global reset to finish
		#100;
        
		// Add stimulus here
		rst_ = 0;#100
		
		Data = 32'H8000_0003;#100
		clk_A = 1;#100
		
		Data = 32'H0000_0001;#100
		clk_B = 1;#100
		
		Data = 32'H0000_0008;#100
		clk_F = 1;
		#1000;
		
		rst_ = 1;#100;
	end
    always #0.001 clk_LED = ~clk_LED;  
endmodule

