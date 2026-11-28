// Nexys A7 top-level. Keep/reuse your existing XDC VGA + clock pin mappings.
// Map rst to a spare switch (e.g. SW15), or tie low if you don't need it.
module vga_top (
    input logic clk, rst,
    input logic btnU, btnD, btnL, btnR, btnC,
    output logic HSync, VSync,
    output logic [3:0] R, G, B
);
    logic clk_div;
    // Keep pixel clock alive even when SW15 resets the game.
    clk_divider divider (.clk(clk), .rst(1'b0), .clk_div(clk_div));

    logic up, down, left, right, center_pulse;
    input_buttons buttons (
        .clk(clk_div),.rst(rst),.btnU(btnU),.btnD(btnD),.btnL(btnL),
        .btnR(btnR),.btnC(btnC),.up(up),.down(down),
        .left(left),.right(right),.center_pulse(center_pulse)
    );

    logic [2:0] state,round_no;
    logic [3:0] photo_id;
    logic [7:0] guess_id,hover_id;
    logic [14:0] total_score;
    logic [12:0] round_points,live_points;
    logic [15:0] round_distance,live_distance;
    logic [9:0] cursor_x,cursor_y;
    logic letter_mode;
    logic [4:0] letter_id;
    logic [7:0] alphabetical_index;

    map_cursor cursor (
        .clk(clk_div),.rst(rst),.active(state == 3'd2),
        .up(up),.down(down),.left(left),.right(right),
        .center_pulse(center_pulse),
        .cursor_x(cursor_x),.cursor_y(cursor_y),.hover_id(hover_id),
        .letter_mode(letter_mode),.letter_id(letter_id),
        .alphabetical_index(alphabetical_index)
    );

    score_lookup score (
        .clk(clk_div),.photo_id(photo_id),.guess_id(hover_id),
        .distance_km(live_distance),.points(live_points)
    );

    game_controller game (
        .clk(clk_div),.rst(rst),.center_pulse(center_pulse),.hover_id(hover_id),
        .letter_mode(letter_mode),
        .live_distance(live_distance),.live_points(live_points),
        .state(state),.round_no(round_no),.photo_id(photo_id),
        .guess_id(guess_id),.total_score(total_score),
        .round_points(round_points),.round_distance(round_distance)
    );

    logic [18:0] addr;
    logic [11:0] pixel;
    image_rom img (.clk_div(clk_div),.addr(addr),.photo_id(photo_id),.pixel(pixel));

    vga_controller video (
        .clk_div(clk_div),.pixel(pixel),.photo_id(photo_id),
        .state(state),.round_no(round_no),.guess_id(guess_id),
        .hover_id(hover_id),.total_score(total_score),
        .round_points(round_points),.round_distance(round_distance),
        .cursor_x(cursor_x),.cursor_y(cursor_y),
        .letter_mode(letter_mode),.letter_id(letter_id),
        .alphabetical_index(alphabetical_index),
        .addr(addr),.HSync(HSync),.VSync(VSync),.R(R),.G(G),.B(B)
    );
endmodule
