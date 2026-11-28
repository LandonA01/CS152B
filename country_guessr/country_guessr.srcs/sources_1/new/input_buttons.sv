// Two flip-flop synchronizers, held-button cursor input, and one-shot center.
// Center is rate limited to avoid accidental double submission on mechanical bounce.
module input_buttons (
    input  logic clk, rst,
    input  logic btnU, btnD, btnL, btnR, btnC,
    output logic up, down, left, right,
    output logic center_pulse
);
    (* ASYNC_REG = "TRUE" *) logic [4:0] meta = '0;
    (* ASYNC_REG = "TRUE" *) logic [4:0] sync = '0;
    logic center_prev = 1'b0;
    logic [21:0] cooldown = '0;

    always_ff @(posedge clk) begin
        meta <= {btnC,btnR,btnL,btnD,btnU};
        sync <= meta;
        if (rst) begin
            center_prev <= 1'b0;
            cooldown <= '0;
        end else begin
            center_prev <= sync[4];
            if (cooldown != 0) cooldown <= cooldown - 1'b1;
            if (center_pulse) cooldown <= 22'd2_500_000;  // 100 ms @ 25 MHz
        end
    end
    assign {right,left,down,up} = sync[3:0];
    assign center_pulse = sync[4] && !center_prev && cooldown == 0;
endmodule
