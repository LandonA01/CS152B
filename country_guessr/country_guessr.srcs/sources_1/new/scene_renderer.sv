// CountryGuessr VGA scene drawing: shared font/ROM path for every name.
// Guessing uses a list of 197 alphabetic
// countries (16 per page), plus a map preview of the selected reference point.
module scene_renderer (
    input  logic clk_div,
    input  logic [9:0] x, y,
    input  logic [11:0] photo_rgb,
    input  logic [2:0] state, round_no,
    input  logic [3:0] photo_id,
    input  logic [7:0] guess_id, hover_id,
    input  logic [9:0] cursor_x, cursor_y,
    input  logic letter_mode,
    input  logic [4:0] letter_id,
    input  logic [7:0] alphabetical_index,
    input  logic [14:0] total_score,
    input  logic [12:0] round_points,
    input  logic [15:0] round_distance,
    output logic [11:0] rgb
);
    import country_data_pkg::*;
    typedef enum logic [2:0] {START, PHOTO, GUESS, RESULT, FINISHED} state_t;
    localparam int MAP_X=30, MAP_Y=106, MAP_W=280, MAP_H=210;
    localparam int LIST_X=346, LIST_Y=80, LIST_W=288, ROW_H=22;

    (* rom_style="distributed" *) logic world_land [0:9799];
    (* rom_style="distributed" *) logic [7:0] names [0:4727];
    initial begin
        $readmemh("world_map.mem", world_land);
        $readmemh("country_names.mem", names);
    end

    `include "font_functions.svh"
    `include "text_strings.svh"

    function automatic logic [7:0] country_char(input logic [7:0] id, input integer index);
        if (id < 8'd197 && index >= 0 && index < 24)
            country_char = names[(int'(id) * 24) + index];
        else
            country_char = " ";
    endfunction

    // A single shared asynchronous country-name ROM reader is used for
    // selector, answer and guessed names. No 48-character cache is needed.

    // 16-bit binary -> 5 decimal digits, without a runtime division by 10.
    function automatic logic [19:0] bcd5(input logic [15:0] binary);
        logic [19:0] val;
        integer i,j;
        begin
            val='0;
            for (i=15;i>=0;i=i-1) begin
                for (j=0;j<5;j=j+1)
                    if(val[j*4 +: 4]>=4'd5)
                        val[j*4 +: 4]=val[j*4 +: 4]+4'd3;
                val={val[18:0],binary[i]};
            end
            bcd5=val;
        end
    endfunction

    function automatic logic [7:0] bcd_digit(input logic [19:0] bcd, input integer digit);
        bcd_digit=8'd48+{4'd0,bcd[19-digit*4 -: 4]};
    endfunction

    // Static UI phrases for the two gameplay screens.
    function automatic logic [7:0] ui_char(input logic [3:0] message, input integer pos);
        ui_char = " ";
        case(message)
            4'd0: case(pos)
                0: ui_char=8'h43;
                1: ui_char=8'h48;
                2: ui_char=8'h4F;
                3: ui_char=8'h4F;
                4: ui_char=8'h53;
                5: ui_char=8'h45;
                7: ui_char=8'h41;
                9: ui_char=8'h43;
                10: ui_char=8'h4F;
                11: ui_char=8'h55;
                12: ui_char=8'h4E;
                13: ui_char=8'h54;
                14: ui_char=8'h52;
                15: ui_char=8'h59;
                18: ui_char=8'h52;
                19: ui_char=8'h4F;
                20: ui_char=8'h55;
                21: ui_char=8'h4E;
                22: ui_char=8'h44;
                24: ui_char=8'h30;
                25: ui_char=8'h2F;
                26: ui_char=8'h35;
                29: ui_char=8'h53;
                30: ui_char=8'h43;
                31: ui_char=8'h4F;
                32: ui_char=8'h52;
                33: ui_char=8'h45;
                35: ui_char=8'h30;
                36: ui_char=8'h30;
                37: ui_char=8'h30;
                38: ui_char=8'h30;
                39: ui_char=8'h30;
                default: ui_char=" ";
            endcase
            4'd1: case(pos)
                0: ui_char=8'h50;
                1: ui_char=8'h41;
                2: ui_char=8'h47;
                3: ui_char=8'h45;
                5: ui_char=8'h30;
                6: ui_char=8'h30;
                8: ui_char=8'h2F;
                10: ui_char=8'h31;
                11: ui_char=8'h33;
                15: ui_char=8'h41;
                16: ui_char=8'h4C;
                17: ui_char=8'h4C;
                19: ui_char=8'h31;
                20: ui_char=8'h39;
                21: ui_char=8'h37;
                23: ui_char=8'h43;
                24: ui_char=8'h4F;
                25: ui_char=8'h55;
                26: ui_char=8'h4E;
                27: ui_char=8'h54;
                28: ui_char=8'h52;
                29: ui_char=8'h49;
                30: ui_char=8'h45;
                31: ui_char=8'h53;
                default: ui_char=" ";
            endcase
            4'd2: case(pos)
                0: ui_char=8'h48;
                1: ui_char=8'h49;
                2: ui_char=8'h47;
                3: ui_char=8'h48;
                4: ui_char=8'h4C;
                5: ui_char=8'h49;
                6: ui_char=8'h47;
                7: ui_char=8'h48;
                8: ui_char=8'h54;
                9: ui_char=8'h3A;
                default: ui_char=" ";
            endcase
            4'd3: case(pos)
                0: ui_char=8'h55;
                1: ui_char=8'h50;
                2: ui_char=8'h2F;
                3: ui_char=8'h44;
                4: ui_char=8'h4F;
                5: ui_char=8'h57;
                6: ui_char=8'h4E;
                8: ui_char=8'h4D;
                9: ui_char=8'h4F;
                10: ui_char=8'h56;
                11: ui_char=8'h45;
                14: ui_char=8'h4C;
                15: ui_char=8'h45;
                16: ui_char=8'h46;
                17: ui_char=8'h54;
                18: ui_char=8'h2F;
                19: ui_char=8'h52;
                20: ui_char=8'h49;
                21: ui_char=8'h47;
                22: ui_char=8'h48;
                23: ui_char=8'h54;
                25: ui_char=8'h50;
                26: ui_char=8'h41;
                27: ui_char=8'h47;
                28: ui_char=8'h45;
                31: ui_char=8'h43;
                32: ui_char=8'h45;
                33: ui_char=8'h4E;
                34: ui_char=8'h54;
                35: ui_char=8'h45;
                36: ui_char=8'h52;
                38: ui_char=8'h47;
                39: ui_char=8'h55;
                40: ui_char=8'h45;
                41: ui_char=8'h53;
                42: ui_char=8'h53;
                default: ui_char=" ";
            endcase
            4'd4: case(pos)
                0: ui_char=8'h52;
                1: ui_char=8'h4F;
                2: ui_char=8'h55;
                3: ui_char=8'h4E;
                4: ui_char=8'h44;
                6: ui_char=8'h30;
                8: ui_char=8'h52;
                9: ui_char=8'h45;
                10: ui_char=8'h53;
                11: ui_char=8'h55;
                12: ui_char=8'h4C;
                13: ui_char=8'h54;
                default: ui_char=" ";
            endcase
            4'd5: case(pos)
                0: ui_char=8'h41;
                1: ui_char=8'h4E;
                2: ui_char=8'h53;
                3: ui_char=8'h57;
                4: ui_char=8'h45;
                5: ui_char=8'h52;
                6: ui_char=8'h3A;
                default: ui_char=" ";
            endcase
            4'd6: case(pos)
                0: ui_char=8'h47;
                1: ui_char=8'h55;
                2: ui_char=8'h45;
                3: ui_char=8'h53;
                4: ui_char=8'h53;
                5: ui_char=8'h45;
                6: ui_char=8'h44;
                7: ui_char=8'h3A;
                default: ui_char=" ";
            endcase
            4'd7: case(pos)
                0: ui_char=8'h44;
                1: ui_char=8'h49;
                2: ui_char=8'h53;
                3: ui_char=8'h54;
                5: ui_char=8'h30;
                6: ui_char=8'h30;
                7: ui_char=8'h30;
                8: ui_char=8'h30;
                9: ui_char=8'h30;
                11: ui_char=8'h4B;
                12: ui_char=8'h4D;
                15: ui_char=8'h50;
                16: ui_char=8'h4F;
                17: ui_char=8'h49;
                18: ui_char=8'h4E;
                19: ui_char=8'h54;
                20: ui_char=8'h53;
                22: ui_char=8'h30;
                23: ui_char=8'h30;
                24: ui_char=8'h30;
                25: ui_char=8'h30;
                26: ui_char=8'h30;
                default: ui_char=" ";
            endcase
            4'd9: case(pos)
                0: ui_char=8'h43;
                1: ui_char=8'h48;
                2: ui_char=8'h4F;
                3: ui_char=8'h4F;
                4: ui_char=8'h53;
                5: ui_char=8'h45;
                7: ui_char=8'h46;
                8: ui_char=8'h49;
                9: ui_char=8'h52;
                10: ui_char=8'h53;
                11: ui_char=8'h54;
                13: ui_char=8'h4C;
                14: ui_char=8'h45;
                15: ui_char=8'h54;
                16: ui_char=8'h54;
                17: ui_char=8'h45;
                18: ui_char=8'h52;
                default: ui_char=" ";
            endcase
            4'd10: case(pos)
                0: ui_char=8'h4C;
                1: ui_char=8'h45;
                2: ui_char=8'h54;
                3: ui_char=8'h54;
                4: ui_char=8'h45;
                5: ui_char=8'h52;
                7: ui_char=8'h41;
                10: ui_char=8'h43;
                11: ui_char=8'h48;
                12: ui_char=8'h4F;
                13: ui_char=8'h4F;
                14: ui_char=8'h53;
                15: ui_char=8'h45;
                17: ui_char=8'h43;
                18: ui_char=8'h4F;
                19: ui_char=8'h55;
                20: ui_char=8'h4E;
                21: ui_char=8'h54;
                22: ui_char=8'h52;
                23: ui_char=8'h59;
                default: ui_char=" ";
            endcase
            4'd11: case(pos)
                0: ui_char=8'h53;
                1: ui_char=8'h45;
                2: ui_char=8'h4C;
                3: ui_char=8'h45;
                4: ui_char=8'h43;
                5: ui_char=8'h54;
                7: ui_char=8'h41;
                9: ui_char=8'h4C;
                10: ui_char=8'h45;
                11: ui_char=8'h54;
                12: ui_char=8'h54;
                13: ui_char=8'h45;
                14: ui_char=8'h52;
                16: ui_char=8'h41;
                17: ui_char=8'h42;
                18: ui_char=8'h4F;
                19: ui_char=8'h56;
                20: ui_char=8'h45;
                default: ui_char=" ";
            endcase
            4'd12: case(pos)
                0: ui_char=8'h43;
                1: ui_char=8'h45;
                2: ui_char=8'h4E;
                3: ui_char=8'h54;
                4: ui_char=8'h45;
                5: ui_char=8'h52;
                7: ui_char=8'h54;
                8: ui_char=8'h4F;
                10: ui_char=8'h4F;
                11: ui_char=8'h50;
                12: ui_char=8'h45;
                13: ui_char=8'h4E;
                15: ui_char=8'h4C;
                16: ui_char=8'h45;
                17: ui_char=8'h54;
                18: ui_char=8'h54;
                19: ui_char=8'h45;
                20: ui_char=8'h52;
                default: ui_char=" ";
            endcase
            4'd13: case(pos)
                0: ui_char=8'h41;
                1: ui_char=8'h52;
                2: ui_char=8'h52;
                3: ui_char=8'h4F;
                4: ui_char=8'h57;
                5: ui_char=8'h53;
                7: ui_char=8'h4D;
                8: ui_char=8'h4F;
                9: ui_char=8'h56;
                10: ui_char=8'h45;
                14: ui_char=8'h43;
                15: ui_char=8'h45;
                16: ui_char=8'h4E;
                17: ui_char=8'h54;
                18: ui_char=8'h45;
                19: ui_char=8'h52;
                21: ui_char=8'h4F;
                22: ui_char=8'h50;
                23: ui_char=8'h45;
                24: ui_char=8'h4E;
                default: ui_char=" ";
            endcase
            4'd14: case(pos)
                0: ui_char=8'h55;
                1: ui_char=8'h50;
                3: ui_char=8'h44;
                4: ui_char=8'h4F;
                5: ui_char=8'h57;
                6: ui_char=8'h4E;
                8: ui_char=8'h4D;
                9: ui_char=8'h4F;
                10: ui_char=8'h56;
                11: ui_char=8'h45;
                15: ui_char=8'h4C;
                16: ui_char=8'h45;
                17: ui_char=8'h46;
                18: ui_char=8'h54;
                20: ui_char=8'h42;
                21: ui_char=8'h41;
                22: ui_char=8'h43;
                23: ui_char=8'h4B;
                27: ui_char=8'h43;
                28: ui_char=8'h45;
                29: ui_char=8'h4E;
                30: ui_char=8'h54;
                31: ui_char=8'h45;
                32: ui_char=8'h52;
                34: ui_char=8'h47;
                35: ui_char=8'h55;
                36: ui_char=8'h45;
                37: ui_char=8'h53;
                38: ui_char=8'h53;
                default: ui_char=" ";
            endcase
            4'd8: case(pos)
                0: ui_char=8'h54;
                1: ui_char=8'h4F;
                2: ui_char=8'h54;
                3: ui_char=8'h41;
                4: ui_char=8'h4C;
                6: ui_char=8'h30;
                7: ui_char=8'h30;
                8: ui_char=8'h30;
                9: ui_char=8'h30;
                10: ui_char=8'h30;
                14: ui_char=8'h43;
                15: ui_char=8'h45;
                16: ui_char=8'h4E;
                17: ui_char=8'h54;
                18: ui_char=8'h45;
                19: ui_char=8'h52;
                21: ui_char=8'h46;
                22: ui_char=8'h4F;
                23: ui_char=8'h52;
                25: ui_char=8'h4E;
                26: ui_char=8'h45;
                27: ui_char=8'h58;
                28: ui_char=8'h54;
                30: ui_char=8'h52;
                31: ui_char=8'h4F;
                32: ui_char=8'h55;
                33: ui_char=8'h4E;
                34: ui_char=8'h44;
                default: ui_char=" ";
            endcase
        endcase
    endfunction

    function automatic integer line_y(input logic [2:0] st, input integer line);
        begin
            line_y=700;
            case (st)
                START: case(line)
                    0:line_y=100; 1:line_y=160; 2:line_y=220; 3:line_y=280;
                endcase
                PHOTO: case(line)
                    0:line_y=12; 1:line_y=450;
                endcase
                GUESS: case(line)
                    0:line_y=12; 1:line_y=52; 2:line_y=346; 3:line_y=376;
                    4:line_y=452;
                endcase
                RESULT: case(line)
                    0:line_y=12; 1:line_y=336; 2:line_y=365;
                    3:line_y=396; 4:line_y=450;
                endcase
                FINISHED: case(line)
                    0:line_y=110; 1:line_y=170; 2:line_y=230; 3:line_y=290;
                endcase
            endcase
        end
    endfunction

    function automatic logic [7:0] line_char(
        input logic [2:0] st, input integer line, input integer pos,
        input logic [2:0] round_num, input logic [3:0] image_id,
        input logic [7:0] selected_id, input logic [7:0] submitted_id,
        input logic is_letter_mode, input logic [4:0] selected_letter,
        input logic [19:0] total_bcd, points_bcd, distance_bcd
    );
        logic [7:0] ch;
        begin
            ch = " ";
            case (st)
                START: ch=static_char(5'(line),pos);
                PHOTO: begin
                    ch=static_char(5'(line+4),pos);
                    if (line==0) begin
                        if(pos==6) ch=8'd48+{5'd0,round_num};
                        if(pos>=19 && pos<24) ch=bcd_digit(total_bcd,pos-19);
                    end
                end
                FINISHED: begin
                    ch=static_char(5'(line+13),pos);
                    if (line==1 && pos>=12 && pos<17)
                        ch=bcd_digit(total_bcd,pos-12);
                end
                GUESS: begin
                    case(line)
                        0: begin
                            ch=ui_char(4'd0,pos);
                            if(pos==24) ch=8'd48+{5'd0,round_num};
                            if(pos>=35 && pos<40) ch=bcd_digit(total_bcd,pos-35);
                        end
                        1: begin
                            ch=ui_char(is_letter_mode ? 4'd9 : 4'd10,pos);
                            if(!is_letter_mode && pos==7)
                                ch=8'd65+{3'd0,selected_letter};
                        end
                        2: ch=ui_char(is_letter_mode ? 4'd11 : 4'd2,pos);
                        3: begin
                            if(is_letter_mode)
                                ch=ui_char(4'd12,pos);
                            else
                                ch = " "; // Selected country drawn by shared ROM below.
                        end
                        4: ch=ui_char(is_letter_mode ? 4'd13 : 4'd14,pos);
                    endcase
                end
                RESULT: begin
                    case(line)
                        0: begin
                            ch=ui_char(4'd4,pos);
                            if(pos==6) ch=8'd48+{5'd0,round_num};
                        end
                        1: ch=ui_char(4'd5,pos);
                        2: ch=ui_char(4'd6,pos);
                        3: begin
                            ch=ui_char(4'd7,pos);
                            if(pos>=5 && pos<10) ch=bcd_digit(distance_bcd,pos-5);
                            if(pos>=22 && pos<27) ch=bcd_digit(points_bcd,pos-22);
                        end
                        4: begin
                            ch=ui_char(4'd8,pos);
                            if(pos>=6 && pos<11) ch=bcd_digit(total_bcd,pos-6);
                        end
                    endcase
                end
            endcase
            line_char=ch;
        end
    endfunction

    logic [19:0] total_bcd, points_bcd, distance_bcd;
    assign total_bcd = bcd5({1'b0,total_score});
    assign points_bcd = bcd5({3'b0,round_points});
    assign distance_bcd = bcd5(round_distance);

    // One character ROM read and one font decoder for ALL screens.
    // The former implementation had independent RESULT and GUESS text engines;
    // this shares the proven selector path instead of making another copy.
    logic glyph_on, glyph_highlight;
    logic list_box, selected_row, alpha_box, selected_letter;
    logic [7:0] draw_char, draw_name_id;
    logic [4:0] font_bits;
    logic read_country_name;
    integer draw_name_pos, draw_fx, draw_fy;
    integer l, text_y, test_y, active_line, pos;
    integer row_num, local_x, local_y;
    logic [7:0] list_start_idx, list_count_idx, list_idx;
    integer alpha_x, alpha_y, alpha_col, alpha_row, alpha_fx, alpha_fy;
    logic [7:0] list_id;
    logic [4:0] cell_letter;
    logic in_text, in_list, in_alpha;

    always_comb begin
        glyph_on = 1'b0;
        glyph_highlight = 1'b0;
        list_box = 1'b0;
        selected_row = 1'b0;
        alpha_box = 1'b0;
        selected_letter = 1'b0;
        draw_char = " ";
        draw_name_id = 8'd0;
        read_country_name = 1'b0;
        draw_name_pos = 0;
        draw_fx = 0;
        draw_fy = 0;
        font_bits = '0;
        l=0; text_y=700; test_y=700; active_line=0; pos=0;
        row_num=0;local_x=0;local_y=0;
        list_start_idx=8'd0;list_count_idx=8'd0;list_idx=8'd0;
        alpha_x=0;alpha_y=0;alpha_col=0;alpha_row=0;
        alpha_fx=0;alpha_fy=0;cell_letter='0;
        list_id='0; in_text=1'b0;in_list=1'b0;in_alpha=1'b0;

        // Text headers, instructions, result labels and running scores.
        // Find the active row first; a single font decoder draws its glyph.
        for (l=0;l<5;l=l+1) begin
            test_y=line_y(state,l);
            if(x>=16 && x<632 && y>=test_y && y<test_y+14 &&
                !(state==GUESS && (l==2 || l==3) && x>=316)) begin
                in_text=1'b1;
                active_line=l;
                text_y=test_y;
            end
        end
        if(in_text) begin
            pos=(int'(x)-16)/12;
            draw_fx=((int'(x)-16)%12)/2;
            draw_fy=(int'(y)-text_y)/2;
            draw_char=line_char(state,active_line,pos,round_no,photo_id,
                                hover_id,guess_id,letter_mode,letter_id,
                                total_bcd,points_bcd,distance_bcd);
            // Directly select the desired country name on RESULT, sharing
            // the exact ROM and glyph decoder used for country selection.
            if(state==RESULT && active_line==1 && pos>=8 && pos<32) begin
                read_country_name=1'b1;
                draw_name_id=photo_country(photo_id);
                draw_name_pos=pos-8;
            end else if(state==RESULT && active_line==2 && pos>=9 && pos<33) begin
                read_country_name=1'b1;
                draw_name_id=guess_id;
                draw_name_pos=pos-9;
            end else if(state==GUESS && !letter_mode && active_line==3 && pos<24) begin
                read_country_name=1'b1;
                draw_name_id=hover_id;
                draw_name_pos=pos;
            end
        end

        // Alphabetically filtered country list: up to 16 visible rows.
        list_start_idx = alphabet_start(letter_id);
        list_count_idx = alphabet_count(letter_id);
        if (state==GUESS && !letter_mode && x>=LIST_X &&
            x<LIST_X+LIST_W && y>=LIST_Y && y<LIST_Y+ROW_H*16) begin
            local_x=int'(x)-LIST_X;
            local_y=int'(y)-LIST_Y;
            row_num=local_y/ROW_H;
            // Masking the low four bits makes a 16-row page; no divider.
            list_idx=list_start_idx +
                ((alphabetical_index-list_start_idx) & 8'hF0) + 8'(row_num);
            list_box=(list_idx < list_start_idx + list_count_idx);
            selected_row=(list_idx == alphabetical_index);
            if(list_box && (local_y%ROW_H)<14) begin
                in_list=1'b1;
                pos=local_x/12;
                draw_fx=(local_x%12)/2;
                draw_fy=(local_y%ROW_H)/2;
                if(pos==0 && selected_row)
                    draw_char=">";
                else if(pos>=2 && pos<24) begin
                    read_country_name=1'b1;
                    list_id=alphabet_country(list_idx);
                    draw_name_id=list_id;
                    draw_name_pos=pos-2;
                end else
                    draw_char=" ";
                glyph_highlight=selected_row;
            end
        end

        // Two rows of thirteen first-letter choices.
        if(state==GUESS && letter_mode && x>=LIST_X &&
           x<LIST_X+286 && y>=142 && y<234) begin
            alpha_x=int'(x)-LIST_X;
            alpha_y=int'(y)-142;
            alpha_col=alpha_x/22;
            alpha_row=alpha_y/46;
            cell_letter=5'(alpha_row*13+alpha_col);
            alpha_box=1'b1;
            selected_letter=(cell_letter==letter_id);
            if((alpha_x%22)>=6 && (alpha_x%22)<16 &&
               (alpha_y%46)>=9 && (alpha_y%46)<23) begin
                in_alpha=1'b1;
                read_country_name=1'b0;
                draw_char=8'd65+{3'd0,cell_letter};
                draw_fx=((alpha_x%22)-6)/2;
                draw_fy=((alpha_y%46)-9)/2;
                glyph_highlight=selected_letter;
            end
        end

        // The ONLY country-name ROM access in the renderer, independent of
        // screen. Result, list, and hover name use exactly the same path.
        if(read_country_name)
            draw_char=country_char(draw_name_id,draw_name_pos);
        if(in_text || in_list || in_alpha) begin
            if(draw_fx<5 && draw_fy<7) begin
                font_bits=font_row(draw_char,3'(draw_fy));
                glyph_on=font_bits[4-draw_fx];
            end
        end
    end

    logic on_map, land_at_pixel, sel_mark, answer_mark, guess_mark;
    integer mx,my;
    logic [9:0] selected_x,selected_y,answer_x,answer_y,guessed_x,guessed_y;
    logic [9:0] dx,dy;
    assign selected_x = cursor_x;
    assign selected_y = cursor_y;
    assign answer_x = country_x(photo_country(photo_id));
    assign answer_y = country_y(photo_country(photo_id));
    assign guessed_x = country_x(guess_id);
    assign guessed_y = country_y(guess_id);

    always_comb begin
        on_map=1'b0;
        land_at_pixel=1'b0;
        sel_mark=1'b0;answer_mark=1'b0;guess_mark=1'b0;
        mx=0;my=0;dx=0;dy=0;
        rgb=12'h012;
        case(state)
            PHOTO: begin
                rgb=photo_rgb;
                if(y<34 || y>=444) rgb=12'h112;
            end
            GUESS,RESULT: begin
                rgb=12'h123;
                on_map=(x>=MAP_X && x<MAP_X+MAP_W && y>=MAP_Y && y<MAP_Y+MAP_H);
                if(on_map) begin
                    mx=(int'(x)-MAP_X)/2;
                    my=(int'(y)-MAP_Y)/3;
                    land_at_pixel=world_land[my*140+mx];
                    rgb=land_at_pixel ? 12'h486 : 12'h145;
                    if((mx%10)==0 || (my%10)==0)
                        rgb=land_at_pixel ? 12'h597 : 12'h256;
                    if(state==GUESS && !letter_mode) begin
                        dx=(x>selected_x)?x-selected_x:selected_x-x;
                        dy=(y>selected_y)?y-selected_y:selected_y-y;
                        sel_mark=(dx<=6 && dy<=6 && (dx>=4 || dy>=4)) ||
                                 (dx<=1 && dy<=10) || (dy<=1 && dx<=10);
                        if(sel_mark) rgb=12'hFF0;
                    end else if (state==RESULT) begin
                        dx=(x>answer_x)?x-answer_x:answer_x-x;
                        dy=(y>answer_y)?y-answer_y:answer_y-y;
                        answer_mark=(dx<=5 && dy<=5);
                        if(answer_mark) rgb=12'h0F2; // correct country: green
                        dx=(x>guessed_x)?x-guessed_x:guessed_x-x;
                        dy=(y>guessed_y)?y-guessed_y:guessed_y-y;
                        guess_mark=(dx<=8 && dy<=8 && (dx>=5 || dy>=5));
                        if(guess_mark) rgb=12'h0FF; // guess: cyan ring
                    end
                end
                if(y<40 || y>=440) rgb=12'h112;
                if(state==GUESS && list_box && selected_row) rgb=12'h346;
                if(state==GUESS && alpha_box && selected_letter) rgb=12'h346;
            end
            default: begin
                rgb=((y/32)%2==0) ? 12'h123 : 12'h112;
            end
        endcase
        if(glyph_on) rgb=glyph_highlight ? 12'hFF0 : 12'hFFF;
    end
endmodule
