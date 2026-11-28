// Two-stage, 197-country menu for the Nexys A7.
// GUESS starts in LETTER mode: arrows pick A-Z, BTNC opens that group.
// COUNTRY mode: UP/DOWN choose, RIGHT skips 8, LEFT returns to letters.
// BTNC on a country submits the guess (handled by game_controller).
module map_cursor (
    input  logic clk, rst, active,
    input  logic up, down, left, right, center_pulse,
    output logic [9:0] cursor_x, cursor_y,
    output logic [7:0] hover_id,
    output logic letter_mode = 1'b1,
    output logic [4:0] letter_id = 5'd0,
    output logic [7:0] alphabetical_index = 8'd0
);
    import country_data_pkg::*;

    localparam logic [21:0] REPEAT_TICKS = 22'd3_750_000;
    logic [21:0] repeat_cnt = 22'd0;
    logic [3:0] previous = '0;
    logic [3:0] directions;
    logic new_direction;
    logic [7:0] group_first, group_count, group_last;
    assign directions = {right, left, down, up};
    assign new_direction = |(directions & ~previous);
    assign group_first = alphabet_start(letter_id);
    assign group_count = alphabet_count(letter_id);
    assign group_last = group_first + group_count - 8'd1;

    always_ff @(posedge clk) begin
        if (rst || !active) begin
            letter_mode <= 1'b1;
            letter_id <= 5'd0;
            alphabetical_index <= 8'd0;
            repeat_cnt <= '0;
            previous <= '0;
        end else begin
            previous <= directions;
            if (center_pulse && letter_mode && group_count != 0) begin
                letter_mode <= 1'b0;
                alphabetical_index <= group_first;
                repeat_cnt <= '0;
            end else if (directions == 4'b0000) begin
                repeat_cnt <= '0;
            end else if (new_direction || repeat_cnt == 0) begin
                repeat_cnt <= REPEAT_TICKS;
                if (letter_mode) begin
                    if (up && letter_id >= 5'd13)
                        letter_id <= letter_id - 5'd13;
                    else if (down && letter_id < 5'd13)
                        letter_id <= letter_id + 5'd13;
                    else if (left && (letter_id % 5'd13) != 0)
                        letter_id <= letter_id - 5'd1;
                    else if (right && (letter_id % 5'd13) != 5'd12)
                        letter_id <= letter_id + 5'd1;
                end else begin
                    if (left) begin
                        letter_mode <= 1'b1;
                    end else if (up && alphabetical_index > group_first) begin
                        alphabetical_index <= alphabetical_index - 8'd1;
                    end else if (down && alphabetical_index < group_last) begin
                        alphabetical_index <= alphabetical_index + 8'd1;
                    end else if (right) begin
                        if ({1'b0,alphabetical_index} + 9'd8 <= {1'b0,group_last})
                            alphabetical_index <= alphabetical_index + 8'd8;
                        else
                            alphabetical_index <= group_last;
                    end
                end
            end else begin
                repeat_cnt <= repeat_cnt - 1'b1;
            end
        end
    end

    assign hover_id = alphabet_country(alphabetical_index);
    assign cursor_x = country_x(hover_id);
    assign cursor_y = country_y(hover_id);
endmodule
