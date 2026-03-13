`timescale 1ns / 1ps
module testbench;

    // testbench signals to connect to device under test (dut)
    reg clk = 0;
    reg reset = 1;
    reg button_to_spin = 0;
    wire led_winner;
    wire [3:0] slot1, slot2, slot3;

    // starting the main module
    main uut (
        .clk(clk),
        .reset(reset),
        .button_to_spin(button_to_spin),
        .led_winner(led_winner),
        .slot1(slot1),
        .slot2(slot2),
        .slot3(slot3)
    );

    // generating the clock with a 10ns period aka 100 MHz
    always #5 clk = ~clk;

    initial begin
        $display("Time\tBTN\tSLOT1\tSLOT2\tSLOT3\tWIN");
        $monitor("%0t\t%b\t%b\t%b\t%b\t%b", $time, button_to_spin, slot1, slot2, slot3, led_winner);

        // resetting the system
        #10 reset = 0;

        // spin 1 for slot 1
        #20 button_to_spin = 1;
        #10 button_to_spin = 0;

        // spin 2 for slot 2
        #40 button_to_spin = 1;
        #10 button_to_spin = 0;

        // spin 3 for slot 3
        #60 button_to_spin = 1;
        #10 button_to_spin = 0;

        // simulation end
        #100 $finish;
    end

endmodule

