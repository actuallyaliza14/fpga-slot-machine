`timescale 1ns / 1ps
module cpu_module( 
    input clk,
    input reset,
    output reg [7:0] cpu_D,       // testing w/ fake data to write 
    output reg [7:0] cpu_A,       // testing w/ fake address 
    output reg cpu_W              // having toggle w/ write 
);
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            cpu_D <= 8'b00000000;
            cpu_A <= 8'b00000000;
            cpu_W <= 0;
        end else begin
            cpu_D <= 8'b10101010;          // testing w/ fake data
            cpu_A <= 8'b00000001;          // testing w/ fake address
            cpu_W <= ~cpu_W;               // having toggle on each clock cycle
        end
    end
endmodule

