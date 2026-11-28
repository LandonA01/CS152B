// 640x480 @ nominal 25 MHz. NO VGA RESET, preserving the original behavior.
// One clock to read image BRAM, another clock to register RGB.
// HSync <= HSync_dly and VSync <= VSync_dly are retained.
module vga_controller (
    input logic clk_div,
    input logic [11:0] pixel,
    input logic [3:0] photo_id,
    input logic [2:0] state, round_no,
    input logic [7:0] guess_id, hover_id,
    input logic [14:0] total_score,
    input logic [12:0] round_points,
    input logic [15:0] round_distance,
    input logic [9:0] cursor_x, cursor_y,
    input logic letter_mode,
    input logic [4:0] letter_id,
    input logic [7:0] alphabetical_index,
    output logic HSync, VSync,
    output logic [3:0] R, G, B,
    output logic [18:0] addr
);
    logic [9:0] H_count = 0, V_count = 0;
    logic HSync_dly = 1'b1, VSync_dly = 1'b1;
    logic visible_dly = 1'b0;
    logic [9:0] H_count_dly = 0, V_count_dly = 0;
    logic [11:0] scene_rgb;

    logic visible;
    assign visible = (H_count < 640 && V_count < 480);
    logic [7:0] image_x;
    assign image_x = (H_count * 12'd3) >> 3;
    logic [7:0] image_y;
    assign image_y = (V_count * 12'd3) >> 3;

    // 10 photos x 43,200 indexed pixels, 19-bit global address.
    assign addr = (visible && state == 3'd1) ?
        (photo_id * 19'd43200 + image_y * 19'd240 + image_x) : 19'd0;

    scene_renderer renderer(
        .x(H_count_dly),.y(V_count_dly),.photo_rgb(pixel),
        .state(state),.round_no(round_no),.photo_id(photo_id),
        .guess_id(guess_id),.hover_id(hover_id),
        .cursor_x(cursor_x),.cursor_y(cursor_y),
        .letter_mode(letter_mode),.letter_id(letter_id),
        .alphabetical_index(alphabetical_index),.clk_div(clk_div),
        .total_score(total_score),.round_points(round_points),
        .round_distance(round_distance),.rgb(scene_rgb)
    );

    always_ff @(posedge clk_div) begin
        if (H_count == 10'd799) begin
            H_count <= 0;
            if (V_count == 10'd524) V_count <= 0;
            else V_count <= V_count + 1'b1;
        end else H_count <= H_count + 1'b1;

        HSync_dly <= ~(H_count >= 656 && H_count < 752);
        VSync_dly <= ~(V_count >= 490 && V_count < 492);
        HSync <= HSync_dly;
        VSync <= VSync_dly;

        H_count_dly <= H_count;
        V_count_dly <= V_count;
        visible_dly <= visible;
        if (visible_dly) begin
            R <= scene_rgb[11:8];
            G <= scene_rgb[7:4];
            B <= scene_rgb[3:0];
        end else begin
            R <= 0;
            G <= 0;
            B <= 0;
        end
    end
endmodule
