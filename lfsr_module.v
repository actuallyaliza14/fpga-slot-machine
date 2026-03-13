`timescale 1ns / 1ps
module lfsr_module(
    input clk,
    input reset,
    input enable,
    output reg [3:0] random_output
);
    wire info_return;

    // XOR from bit 2 and 3 to get random number generations
    assign info_return = random_output[3] ^ random_output[2];

    always @(posedge clk or posedge reset) begin
        if (reset)
            random_output <= 4'b1010;  // starting value after reset aka seed value, set as dec 10
        else if (enable)
            random_output <= {random_output[2:0], info_return};  // shifts value then adds new random bit 
    end
endmodule

