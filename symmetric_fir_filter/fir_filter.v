`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    09:21:15 04/10/2026 
// Design Name: 
// Module Name:    fir_filter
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
module fir_filter #(
    parameter N = 5,
    parameter WIDTH = 5
)(
    input clk,
    input rst,
    input signed [WIDTH-1:0] x_in,
    output reg signed [2*WIDTH+2:0] y_out
);

reg signed [WIDTH+N:0] b [0:N-1];
integer j;

initial begin
    b[0] = 1;
    for (j = 0; j < N-1; j = j + 1) begin
        b[j+1] = (b[j] * (N - 1 - j)) / (j + 1);
    end
end

reg signed [WIDTH-1:0] x [0:N-1];
integer i;

reg signed [2*WIDTH+2:0] temp;

always @(posedge clk or posedge rst) begin
    if (rst) begin
        for (i = 0; i < N; i = i + 1)
            x[i] <= 0;

        y_out <= 0;
    end 
    else begin
        for (i = N-1; i > 0; i = i - 1)
            x[i] <= x[i-1];

        x[0] <= x_in;

        temp = 0;

        for (i = 0; i < N/2; i = i + 1) begin
            temp = temp + b[i] * (x[i] + x[N-1-i]);
        end

        if (N % 2 == 1) begin
            temp = temp + b[N/2] * x[N/2];
        end

        y_out <= temp >> (N-1);
    end
end

endmodule