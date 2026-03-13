module main(
    input clk,              // clk pin W5 for 100 MHz
    input reset,            // reset button w/ pin V17
    input button_to_spin,   // spin button w/ pin U18
    output led_winner,      // win LED w/ pin U16
    output [3:0] slot1,     // slot1 output to LEDs
    output [3:0] slot2,     // slot2 output to LEDs
    output [3:0] slot3,     // slot3 output to LEDs
    output cpu_W            // cpu write enable (debug LED)
);

    wire [3:0] a1, a2, a3;
    wire enable;
    wire [1:0] debug_state;  // fsm debug leds

    // FSM to manage game states
    fsm_module fsm(
        .clk(clk),
        .reset(reset),
        .spin_button(button_to_spin),
        .enable_slot_spin(enable),
        .debug_state(debug_state)
    );

    // Instantiate 3 LFSRs for slot reels
    lfsr_module l1(.clk(clk), .reset(reset), .enable(enable), .random_output(a1));
    lfsr_module l2(.clk(clk), .reset(reset), .enable(enable), .random_output(a2));
    lfsr_module l3(.clk(clk), .reset(reset), .enable(enable), .random_output(a3));

    // checking for winning condition
    comparator_module comp(
        .slot1(a1),        
        .slot2(a2),
        .slot3(a3),
        .winner(led_winner)
    );

    // output as leds
    assign slot1 = a1;
    assign slot2 = a2;
    assign slot3 = a3;

    // testing w/ soft ip core for simulation
    cpu_module cpu(
        .clk(clk),
        .reset(reset),
        .cpu_W(cpu_W)  // Only using this output for debug LED
    );

endmodule
