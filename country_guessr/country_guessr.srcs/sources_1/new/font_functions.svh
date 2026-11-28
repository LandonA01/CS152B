// Generated tiny 5x7 uppercase character font.
function automatic logic [4:0] font_row(input logic [7:0] ch, input logic [2:0] row);
  font_row = 5'b00000;
  case (ch)
    8'h20: case(row)
      default: font_row = 0;
    endcase
    8'h41: case(row)
      3'd0: font_row = 5'b01110;
      3'd1: font_row = 5'b10001;
      3'd2: font_row = 5'b10001;
      3'd3: font_row = 5'b11111;
      3'd4: font_row = 5'b10001;
      3'd5: font_row = 5'b10001;
      3'd6: font_row = 5'b10001;
      default: font_row = 0;
    endcase
    8'h42: case(row)
      3'd0: font_row = 5'b11110;
      3'd1: font_row = 5'b10001;
      3'd2: font_row = 5'b10001;
      3'd3: font_row = 5'b11110;
      3'd4: font_row = 5'b10001;
      3'd5: font_row = 5'b10001;
      3'd6: font_row = 5'b11110;
      default: font_row = 0;
    endcase
    8'h43: case(row)
      3'd0: font_row = 5'b01111;
      3'd1: font_row = 5'b10000;
      3'd2: font_row = 5'b10000;
      3'd3: font_row = 5'b10000;
      3'd4: font_row = 5'b10000;
      3'd5: font_row = 5'b10000;
      3'd6: font_row = 5'b01111;
      default: font_row = 0;
    endcase
    8'h44: case(row)
      3'd0: font_row = 5'b11110;
      3'd1: font_row = 5'b10001;
      3'd2: font_row = 5'b10001;
      3'd3: font_row = 5'b10001;
      3'd4: font_row = 5'b10001;
      3'd5: font_row = 5'b10001;
      3'd6: font_row = 5'b11110;
      default: font_row = 0;
    endcase
    8'h45: case(row)
      3'd0: font_row = 5'b11111;
      3'd1: font_row = 5'b10000;
      3'd2: font_row = 5'b10000;
      3'd3: font_row = 5'b11110;
      3'd4: font_row = 5'b10000;
      3'd5: font_row = 5'b10000;
      3'd6: font_row = 5'b11111;
      default: font_row = 0;
    endcase
    8'h46: case(row)
      3'd0: font_row = 5'b11111;
      3'd1: font_row = 5'b10000;
      3'd2: font_row = 5'b10000;
      3'd3: font_row = 5'b11110;
      3'd4: font_row = 5'b10000;
      3'd5: font_row = 5'b10000;
      3'd6: font_row = 5'b10000;
      default: font_row = 0;
    endcase
    8'h47: case(row)
      3'd0: font_row = 5'b01111;
      3'd1: font_row = 5'b10000;
      3'd2: font_row = 5'b10000;
      3'd3: font_row = 5'b10111;
      3'd4: font_row = 5'b10001;
      3'd5: font_row = 5'b10001;
      3'd6: font_row = 5'b01111;
      default: font_row = 0;
    endcase
    8'h48: case(row)
      3'd0: font_row = 5'b10001;
      3'd1: font_row = 5'b10001;
      3'd2: font_row = 5'b10001;
      3'd3: font_row = 5'b11111;
      3'd4: font_row = 5'b10001;
      3'd5: font_row = 5'b10001;
      3'd6: font_row = 5'b10001;
      default: font_row = 0;
    endcase
    8'h49: case(row)
      3'd0: font_row = 5'b11111;
      3'd1: font_row = 5'b00100;
      3'd2: font_row = 5'b00100;
      3'd3: font_row = 5'b00100;
      3'd4: font_row = 5'b00100;
      3'd5: font_row = 5'b00100;
      3'd6: font_row = 5'b11111;
      default: font_row = 0;
    endcase
    8'h4A: case(row)
      3'd0: font_row = 5'b00111;
      3'd1: font_row = 5'b00010;
      3'd2: font_row = 5'b00010;
      3'd3: font_row = 5'b00010;
      3'd4: font_row = 5'b10010;
      3'd5: font_row = 5'b10010;
      3'd6: font_row = 5'b01100;
      default: font_row = 0;
    endcase
    8'h4B: case(row)
      3'd0: font_row = 5'b10001;
      3'd1: font_row = 5'b10010;
      3'd2: font_row = 5'b10100;
      3'd3: font_row = 5'b11000;
      3'd4: font_row = 5'b10100;
      3'd5: font_row = 5'b10010;
      3'd6: font_row = 5'b10001;
      default: font_row = 0;
    endcase
    8'h4C: case(row)
      3'd0: font_row = 5'b10000;
      3'd1: font_row = 5'b10000;
      3'd2: font_row = 5'b10000;
      3'd3: font_row = 5'b10000;
      3'd4: font_row = 5'b10000;
      3'd5: font_row = 5'b10000;
      3'd6: font_row = 5'b11111;
      default: font_row = 0;
    endcase
    8'h4D: case(row)
      3'd0: font_row = 5'b10001;
      3'd1: font_row = 5'b11011;
      3'd2: font_row = 5'b10101;
      3'd3: font_row = 5'b10101;
      3'd4: font_row = 5'b10001;
      3'd5: font_row = 5'b10001;
      3'd6: font_row = 5'b10001;
      default: font_row = 0;
    endcase
    8'h4E: case(row)
      3'd0: font_row = 5'b10001;
      3'd1: font_row = 5'b11001;
      3'd2: font_row = 5'b10101;
      3'd3: font_row = 5'b10011;
      3'd4: font_row = 5'b10001;
      3'd5: font_row = 5'b10001;
      3'd6: font_row = 5'b10001;
      default: font_row = 0;
    endcase
    8'h4F: case(row)
      3'd0: font_row = 5'b01110;
      3'd1: font_row = 5'b10001;
      3'd2: font_row = 5'b10001;
      3'd3: font_row = 5'b10001;
      3'd4: font_row = 5'b10001;
      3'd5: font_row = 5'b10001;
      3'd6: font_row = 5'b01110;
      default: font_row = 0;
    endcase
    8'h50: case(row)
      3'd0: font_row = 5'b11110;
      3'd1: font_row = 5'b10001;
      3'd2: font_row = 5'b10001;
      3'd3: font_row = 5'b11110;
      3'd4: font_row = 5'b10000;
      3'd5: font_row = 5'b10000;
      3'd6: font_row = 5'b10000;
      default: font_row = 0;
    endcase
    8'h51: case(row)
      3'd0: font_row = 5'b01110;
      3'd1: font_row = 5'b10001;
      3'd2: font_row = 5'b10001;
      3'd3: font_row = 5'b10001;
      3'd4: font_row = 5'b10101;
      3'd5: font_row = 5'b10010;
      3'd6: font_row = 5'b01101;
      default: font_row = 0;
    endcase
    8'h52: case(row)
      3'd0: font_row = 5'b11110;
      3'd1: font_row = 5'b10001;
      3'd2: font_row = 5'b10001;
      3'd3: font_row = 5'b11110;
      3'd4: font_row = 5'b10100;
      3'd5: font_row = 5'b10010;
      3'd6: font_row = 5'b10001;
      default: font_row = 0;
    endcase
    8'h53: case(row)
      3'd0: font_row = 5'b01111;
      3'd1: font_row = 5'b10000;
      3'd2: font_row = 5'b10000;
      3'd3: font_row = 5'b01110;
      3'd4: font_row = 5'b00001;
      3'd5: font_row = 5'b00001;
      3'd6: font_row = 5'b11110;
      default: font_row = 0;
    endcase
    8'h54: case(row)
      3'd0: font_row = 5'b11111;
      3'd1: font_row = 5'b00100;
      3'd2: font_row = 5'b00100;
      3'd3: font_row = 5'b00100;
      3'd4: font_row = 5'b00100;
      3'd5: font_row = 5'b00100;
      3'd6: font_row = 5'b00100;
      default: font_row = 0;
    endcase
    8'h55: case(row)
      3'd0: font_row = 5'b10001;
      3'd1: font_row = 5'b10001;
      3'd2: font_row = 5'b10001;
      3'd3: font_row = 5'b10001;
      3'd4: font_row = 5'b10001;
      3'd5: font_row = 5'b10001;
      3'd6: font_row = 5'b01110;
      default: font_row = 0;
    endcase
    8'h56: case(row)
      3'd0: font_row = 5'b10001;
      3'd1: font_row = 5'b10001;
      3'd2: font_row = 5'b10001;
      3'd3: font_row = 5'b10001;
      3'd4: font_row = 5'b10001;
      3'd5: font_row = 5'b01010;
      3'd6: font_row = 5'b00100;
      default: font_row = 0;
    endcase
    8'h57: case(row)
      3'd0: font_row = 5'b10001;
      3'd1: font_row = 5'b10001;
      3'd2: font_row = 5'b10001;
      3'd3: font_row = 5'b10101;
      3'd4: font_row = 5'b10101;
      3'd5: font_row = 5'b10101;
      3'd6: font_row = 5'b01010;
      default: font_row = 0;
    endcase
    8'h58: case(row)
      3'd0: font_row = 5'b10001;
      3'd1: font_row = 5'b10001;
      3'd2: font_row = 5'b01010;
      3'd3: font_row = 5'b00100;
      3'd4: font_row = 5'b01010;
      3'd5: font_row = 5'b10001;
      3'd6: font_row = 5'b10001;
      default: font_row = 0;
    endcase
    8'h59: case(row)
      3'd0: font_row = 5'b10001;
      3'd1: font_row = 5'b10001;
      3'd2: font_row = 5'b01010;
      3'd3: font_row = 5'b00100;
      3'd4: font_row = 5'b00100;
      3'd5: font_row = 5'b00100;
      3'd6: font_row = 5'b00100;
      default: font_row = 0;
    endcase
    8'h5A: case(row)
      3'd0: font_row = 5'b11111;
      3'd1: font_row = 5'b00001;
      3'd2: font_row = 5'b00010;
      3'd3: font_row = 5'b00100;
      3'd4: font_row = 5'b01000;
      3'd5: font_row = 5'b10000;
      3'd6: font_row = 5'b11111;
      default: font_row = 0;
    endcase
    8'h30: case(row)
      3'd0: font_row = 5'b01110;
      3'd1: font_row = 5'b10001;
      3'd2: font_row = 5'b10011;
      3'd3: font_row = 5'b10101;
      3'd4: font_row = 5'b11001;
      3'd5: font_row = 5'b10001;
      3'd6: font_row = 5'b01110;
      default: font_row = 0;
    endcase
    8'h31: case(row)
      3'd0: font_row = 5'b00100;
      3'd1: font_row = 5'b01100;
      3'd2: font_row = 5'b00100;
      3'd3: font_row = 5'b00100;
      3'd4: font_row = 5'b00100;
      3'd5: font_row = 5'b00100;
      3'd6: font_row = 5'b01110;
      default: font_row = 0;
    endcase
    8'h32: case(row)
      3'd0: font_row = 5'b01110;
      3'd1: font_row = 5'b10001;
      3'd2: font_row = 5'b00001;
      3'd3: font_row = 5'b00010;
      3'd4: font_row = 5'b00100;
      3'd5: font_row = 5'b01000;
      3'd6: font_row = 5'b11111;
      default: font_row = 0;
    endcase
    8'h33: case(row)
      3'd0: font_row = 5'b11110;
      3'd1: font_row = 5'b00001;
      3'd2: font_row = 5'b00001;
      3'd3: font_row = 5'b01110;
      3'd4: font_row = 5'b00001;
      3'd5: font_row = 5'b00001;
      3'd6: font_row = 5'b11110;
      default: font_row = 0;
    endcase
    8'h34: case(row)
      3'd0: font_row = 5'b00010;
      3'd1: font_row = 5'b00110;
      3'd2: font_row = 5'b01010;
      3'd3: font_row = 5'b10010;
      3'd4: font_row = 5'b11111;
      3'd5: font_row = 5'b00010;
      3'd6: font_row = 5'b00010;
      default: font_row = 0;
    endcase
    8'h35: case(row)
      3'd0: font_row = 5'b11111;
      3'd1: font_row = 5'b10000;
      3'd2: font_row = 5'b10000;
      3'd3: font_row = 5'b11110;
      3'd4: font_row = 5'b00001;
      3'd5: font_row = 5'b00001;
      3'd6: font_row = 5'b11110;
      default: font_row = 0;
    endcase
    8'h36: case(row)
      3'd0: font_row = 5'b01110;
      3'd1: font_row = 5'b10000;
      3'd2: font_row = 5'b10000;
      3'd3: font_row = 5'b11110;
      3'd4: font_row = 5'b10001;
      3'd5: font_row = 5'b10001;
      3'd6: font_row = 5'b01110;
      default: font_row = 0;
    endcase
    8'h37: case(row)
      3'd0: font_row = 5'b11111;
      3'd1: font_row = 5'b00001;
      3'd2: font_row = 5'b00010;
      3'd3: font_row = 5'b00100;
      3'd4: font_row = 5'b01000;
      3'd5: font_row = 5'b01000;
      3'd6: font_row = 5'b01000;
      default: font_row = 0;
    endcase
    8'h38: case(row)
      3'd0: font_row = 5'b01110;
      3'd1: font_row = 5'b10001;
      3'd2: font_row = 5'b10001;
      3'd3: font_row = 5'b01110;
      3'd4: font_row = 5'b10001;
      3'd5: font_row = 5'b10001;
      3'd6: font_row = 5'b01110;
      default: font_row = 0;
    endcase
    8'h39: case(row)
      3'd0: font_row = 5'b01110;
      3'd1: font_row = 5'b10001;
      3'd2: font_row = 5'b10001;
      3'd3: font_row = 5'b01111;
      3'd4: font_row = 5'b00001;
      3'd5: font_row = 5'b00001;
      3'd6: font_row = 5'b01110;
      default: font_row = 0;
    endcase
    8'h3A: case(row)
      3'd1: font_row = 5'b00100;
      3'd2: font_row = 5'b00100;
      3'd4: font_row = 5'b00100;
      3'd5: font_row = 5'b00100;
      default: font_row = 0;
    endcase
    8'h2F: case(row)
      3'd0: font_row = 5'b00001;
      3'd1: font_row = 5'b00001;
      3'd2: font_row = 5'b00010;
      3'd3: font_row = 5'b00100;
      3'd4: font_row = 5'b01000;
      3'd5: font_row = 5'b10000;
      3'd6: font_row = 5'b10000;
      default: font_row = 0;
    endcase
    8'h2D: case(row)
      3'd3: font_row = 5'b11111;
      default: font_row = 0;
    endcase
    8'h21: case(row)
      3'd0: font_row = 5'b00100;
      3'd1: font_row = 5'b00100;
      3'd2: font_row = 5'b00100;
      3'd3: font_row = 5'b00100;
      3'd4: font_row = 5'b00100;
      3'd6: font_row = 5'b00100;
      default: font_row = 0;
    endcase
    8'h2E: case(row)
      3'd5: font_row = 5'b01100;
      3'd6: font_row = 5'b01100;
      default: font_row = 0;
    endcase
    8'h3F: case(row)
      3'd0: font_row = 5'b01110;
      3'd1: font_row = 5'b10001;
      3'd2: font_row = 5'b00001;
      3'd3: font_row = 5'b00010;
      3'd4: font_row = 5'b00100;
      3'd6: font_row = 5'b00100;
      default: font_row = 0;
    endcase
    8'h3E: case(row) // '>' selection arrow
      3'd1: font_row = 5'b10000;
      3'd2: font_row = 5'b01000;
      3'd3: font_row = 5'b00100;
      3'd4: font_row = 5'b01000;
      3'd5: font_row = 5'b10000;
      default: font_row = 0;
    endcase
    default: font_row = 0;
  endcase
endfunction
