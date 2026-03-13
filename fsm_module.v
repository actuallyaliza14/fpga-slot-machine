module fsm_module(
    input clk,
    input reset,
    input spin_button,
    output reg enable_slot_spin,
    output reg [1:0] debug_state   // fsm state leds for debug
);

    // diff fsm states
    parameter spin_wait      = 2'b00;
    parameter slot_spinning  = 2'b01;
    parameter spin_pause     = 2'b10;

    reg [1:0] state1;

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            state1 <= spin_wait;
            enable_slot_spin <= 0;
            debug_state <= spin_wait;  // set debug to reset state
        end else begin
            case (state1)
                spin_wait: begin
                    enable_slot_spin <= 0;
                    if (spin_button)
                        state1 <= slot_spinning;
                end
                slot_spinning: begin
                    enable_slot_spin <= 1;
                    state1 <= spin_pause;
                end
                spin_pause: begin
                    enable_slot_spin <= 0;
                    if (!spin_button)
                        state1 <= spin_wait;
                end
                default: state1 <= spin_wait;
            endcase

            debug_state <= state1;  // update debug output always
        end
    end
endmodule
