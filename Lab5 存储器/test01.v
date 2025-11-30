`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   16:01:54 05/06/2025
// Design Name:   RAM_B
// Module Name:   C:/CYH/COALab/Lab4/Lab4_1/test01.v
// Project Name:  Lab4_1
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: RAM_B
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
	reg clka;
	reg [0:0] wea;
	reg [5:0] addra;
	reg [31:0] dina;

	// Outputs
	wire [31:0] douta;

	// Instantiate the Unit Under Test (UUT)
	RAM_B uut (
		.clka(clka), 
		.wea(wea), 
		.addra(addra), 
		.dina(dina), 
		.douta(douta)
	);

	initial begin
		// Initialize Inputs
		clka = 0;//时钟信号
		wea = 0;//读写选择
		addra = 0;//地址选择
		dina = 0;//输入数据

		// Wait 100 ns for global reset to finish
		#100;
        
		// Add stimulus here
		//输出0数据
		clka = 1;#100;
		clka = 0;#100;
		
		//输出1数据
		addra=5'b00001;#100;
		clka = 1;#100;
		clka = 0;#100;
		
		//输出2数据
		addra=5'b00010;#100;
		clka = 1;#100;
		clka = 0;#100;
		
		//给0数据覆盖为01234567
		wea = 1;
		addra = 0;
		dina = 32'h01234567;#100;
		clka = 1;#100;
		clka = 0;#100;
		
		//重新输出0数据
		wea = 0;
		clka = 1;#100;
		clka = 0;#100;
		
	end
      
endmodule

