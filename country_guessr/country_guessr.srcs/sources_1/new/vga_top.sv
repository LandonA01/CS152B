`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/16/2026 11:32:38 AM
// Design Name: 
// Module Name: vga_top
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module vga_top(
        input logic clk, rst, button,
        input logic [3:0] sw, //for photo_id selection
        output logic HSync, VSync,
        output logic [3:0] R, G, B
    );
    
    logic clk_div;
    
    
    clk_divider clk_div_1 
    (
        .clk(clk),
        .rst(rst),
        .clk_div(clk_div)
    );
    
    logic [18:0] addr;
    logic [11:0] pixel;
    
    logic [3:0] photo_id = (sw < 10) ? sw: 4'd0;
    
   
   vga_controller vga_1 
   (
    .clk_div(clk_div),
     .pixel(pixel),
     .photo_id(photo_id),
    .HSync(HSync),
    .VSync(VSync),
    .R(R),
    .G(G),
    .B(B),
    .addr(addr)
   );
    
    
    image_rom rom_1 (
    .clk_div(clk_div),
    .addr(addr),
    .photo_id(photo_id),
    .pixel(pixel)
    );
    
    
  
endmodule
