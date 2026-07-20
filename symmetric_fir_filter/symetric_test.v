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
// Create Date:   09:47:30 04/10/2026
// Design Name:   symetric_test
// Module Name:   C:/Users/Student/Desktop/124AI0048/fir_filter.v
// Project Name:  fir_filter
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: fir_filter
//
// Dependencies:
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
//
////////////////////////////////////////////////////////////////////////////////

module symetric_test;

	// Inputs
	reg clk;
	reg rst;
	reg [4:0] x_in;

	// Outputs
	wire [12:0] y_out;

	// Instantiate the Unit Under Test (UUT)
	fir_filter uut (
		.clk(clk), 
		.rst(rst), 
		.x_in(x_in), 
		.y_out(y_out)
	);

    always #25 clk = ~clk;
	initial begin
		clk = 0;
    rst = 1;
    x_in = 0;

    // Apply reset
    #50;
    rst = 0;

    // Apply input sequence
    x_in = 1; #50;
    x_in = 10; #50;
    x_in = 2; #50;
    x_in = 9; #50;
    x_in = 3; #50;
    x_in = 8; #50;
    x_in = 0; #50;

	end
      
endmodule

