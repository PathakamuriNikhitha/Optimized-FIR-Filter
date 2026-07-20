`timescale 1ns / 1ps

///////////////////////////////////////////////////////////////////
//
// Project Name : FIR Filter
// Saloni Sahoo (124CS0018)
// Siddhi Biyani (124AI0048)
// Nikhita (124AI0051)
//
// Department: Computer Science Engineering
// Semester: 4
// Subject: CS2006 (Computer Organization and Architecture)
// Faculty: Prof. Ashok Kumar Turuk
//
////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   09:34:48 04/10/2026 
// Design Name:   average_test
// Module Name:   C:/Users/Student/Desktop/124AI0048/fir_avg.v
// Project Name:  fir_filter
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: fir_avg
//
// Dependencies:
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
////////////////////////////////////////////////////////////////////////////////

module average_test;

	// Inputs
	reg clk;
	reg rst;
	reg [7:0] x_in;

	// Outputs
	wire [7:0] y_out;

	// Instantiate the Unit Under Test (UUT)
	fir_avg uut (
		.clk(clk), 
		.rst(rst), 
		.x_in(x_in), 
		.y_out(y_out)
	);

    always #50 clk = ~clk;
	initial begin
		clk = 0;
    rst = 1;
    x_in = 0;
    #100;
    rst = 0;
    x_in = 1; #100;
    x_in = 10; #100;
    x_in = 2; #100;
    x_in = 9; #100;
    x_in = 3; #100;
    x_in = 8; #100;
    x_in = 0; #100;

	end
      
endmodule

