`timescale 1ns / 1ps
module comparator_module(
    input [3:0] slot1,
    input [3:0] slot2,
    input [3:0] slot3,
    output reg winner
);
    always @(*) begin
        if ((slot1 == slot2) && (slot2 == slot3))
            winner = 1;
        else
            winner = 0;
    end
endmodule

