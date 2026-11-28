// 5 rounds, max 5000/round. Current photo never repeats within a game.
// States: 0 start, 1 photo, 2 guess/map, 3 result, 4 final score.
module game_controller (
    input  logic clk, rst,
    input  logic center_pulse, letter_mode,
    input  logic [7:0] hover_id,
    input  logic [15:0] live_distance,
    input  logic [12:0] live_points,
    output logic [2:0] state = 3'd0,
    output logic [2:0] round_no = 3'd1,
    output logic [3:0] photo_id = 4'd0,
    output logic [7:0] guess_id = 8'd0,
    output logic [14:0] total_score = 15'd0,
    output logic [12:0] round_points = 13'd0,
    output logic [15:0] round_distance = 16'd0
);
    typedef enum logic [2:0] {START, PHOTO, GUESS, RESULT, FINISHED} state_t;
    logic [9:0] used_photos = '0;
    logic [7:0] lfsr = 8'hA5;
    logic [3:0] next_photo;

    // Prefer a pseudorandom candidate; if already used, scan forward until free.
    function automatic [3:0] choose_unused(input [3:0] seed, input [9:0] used);
        integer base, j, candidate;
        logic found;
        begin
            base = seed;
            if (base >= 10) base = base - 10;
            found = 1'b0;
            choose_unused = 4'd0;
            for (j=0; j<10; j=j+1) begin
                candidate = base+j;
                if (candidate>=10) candidate = candidate-10;
                if (!found && !used[candidate]) begin
                    choose_unused = candidate[3:0];
                    found = 1'b1;
                end
            end
        end
    endfunction

    always_comb next_photo = choose_unused(lfsr[3:0], used_photos);

    always_ff @(posedge clk) begin
        if (rst) begin
            state <= START;
            round_no <= 3'd1;
            photo_id <= 0;
            guess_id <= 0;
            total_score <= 0;
            round_points <= 0;
            round_distance <= 0;
            used_photos <= '0;
            lfsr <= 8'hA5;
        end else begin
            // Advances every cycle; player timing influences round selection.
            lfsr <= {lfsr[6:0],lfsr[7]^lfsr[5]^lfsr[4]^lfsr[3]};

            if (center_pulse) begin
                case (state)
                    START: begin
                        state <= PHOTO;
                        round_no <= 3'd1;
                        total_score <= 0;
                        round_points <= 0;
                        round_distance <= 0;
                        used_photos <= 10'b1 << choose_unused(lfsr[3:0],10'b0);
                        photo_id <= choose_unused(lfsr[3:0],10'b0);
                    end
                    PHOTO: state <= GUESS;
                    GUESS: if (!letter_mode) begin
                        guess_id <= hover_id;
                        round_points <= live_points;
                        round_distance <= live_distance;
                        total_score <= total_score + live_points;
                        state <= RESULT;
                    end
                    RESULT: begin
                        if (round_no == 3'd5) begin
                            state <= FINISHED;
                        end else begin
                            photo_id <= next_photo;
                            used_photos[next_photo] <= 1'b1;
                            round_no <= round_no + 1'b1;
                            state <= PHOTO;
                        end
                    end
                    FINISHED: state <= START;
                    default: state <= START;
                endcase
            end
        end
    end
endmodule
