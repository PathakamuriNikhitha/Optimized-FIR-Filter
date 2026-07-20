`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    09:21:15 04/10/2026  
// Design Name: 
// Module Name:    fir_avg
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
module fir_avg #(
    parameter N = 4,
    parameter WIDTH = 8,
    parameter SHIFT = $clog2(N)   // log2(N)
)(
    input clk,
    input rst,
    input signed [WIDTH-1:0] x_in,
    output reg signed [WIDTH-1:0] y_out
);

// Shift register
reg signed [WIDTH-1:0] x [0:N-1];

integer i;
reg signed [WIDTH+SHIFT:0] sum;

always @(posedge clk or posedge rst) begin
    if (rst) begin
        for (i = 0; i < N; i = i + 1)
            x[i] <= 0;
        y_out <= 0;
    end else begin
        // Shift
        for (i = N-1; i > 0; i = i - 1)
            x[i] <= x[i-1];

        x[0] <= x_in;

        // Sum
        sum = 0;
        for (i = 0; i < N; i = i + 1)
            sum = sum + x[i];

        // Average
        y_out <= sum >> SHIFT;
    end
end

endmodule