`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/16/2026 10:37:12 AM
// Design Name: 
// Module Name: vga_controller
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


module vga_controller
(
    input logic clk_div,
    input logic [3:0] photo_id,
    input logic [11:0] pixel,
    output logic HSync, VSync,
    output logic [3:0] R, G, B,
    output logic [18:0] addr
    );
    logic [9:0] H_count = 0;
    logic [9:0] V_count = 0;
    
    
    
    //HSync, VSync, v_count, h_count, clk, rst, 25MHz_clk
    //640 x 480 Display
    //60 HZ --> 25 MHz clock (need to divide the 100MHz clock) 
    
    
    //Horizontal
    //Active Region: 640 pixels
    //Front Porch: 16 pixels
    //Sync Pulse: 96 pixels
    //Back Porch: 48 pixels
    //TOTAL: 800 pixels / line
    //bits: 10 bits
    
    //Vertical
    //Active Region: 480 lines
    //Front Porch: 10 lines
    //Sync Pulse: 2 lines
    //Back Porch: 33 lines
    //TOTAL: 525 lines
    //bits: 10 bits
    
    
    
    //Parameterization --> Can I parameterize this somehow, without having a million parameters?
    
    logic HSync_dly = 1'b1;
    logic VSync_dly = 1'b1;
    
    //H_count and V_count
    
       always_ff @(posedge clk_div) begin
       
       
        //H_count
        if(H_count == 799) begin
            H_count <= '0;
            if (V_count == 524) begin
                V_count <= '0;
             end
           else begin
                V_count <= V_count + 1;
              end
            end         
        else begin 
            H_count <= H_count + 1;
        end
        HSync_dly <= ~(H_count >= 656 && H_count < 752);
        VSync_dly <= ~(V_count >= 490 && V_count < 492);
        
        HSync <= HSync_dly;
        VSync <= VSync_dly;
    end

    
    always_ff @(posedge clk_div) begin
        if(H_count < 640  && V_count < 480) begin
            R <= pixel[11:8];
            G <= pixel[7:4];
            B <= pixel[3:0];
        end else begin
            R <= '0;
            G <= '0;
            B <= '0;
        end
    end
    
    
    logic [7:0] image_x;
    logic [6:0] image_y;
    
    assign image_x = (H_count * 12'd3) >> 3;
    assign image_y = (V_count * 12'd3) >> 3;
    
    assign addr = (H_count < 640 && V_count < 480) ?  photo_id * 19'd43200 + image_y * 19'd240 + image_x : 19'd0;
    
    
    
    //Color Assignment
    //note: can't directly assign the color cuz it's in the module declaration, can make this a clocked registered and then assign the outputs
    
    
    
    
endmodule
