`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    15:29:14 05/06/2025 
// Design Name: 
// Module Name:    changechoose 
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
module changechoose(
	input wire [1:0] MW_Data_s,//数据选择
	output reg [31:0] input_num//预先供选择的数据
    );
	always@(MW_Data_s)
	begin
		case(MW_Data_s)
			0:begin input_num=32'h01234567;end
			1:begin input_num=32'h76543210;end
			2:begin input_num=32'h89abcdef;end
			3:begin input_num=32'hfedcba98;end
 		endcase
	end


endmodule
