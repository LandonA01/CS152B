`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/27/2026 12:41:10 PM
// Design Name: 
// Module Name: image_rom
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


module image_rom(
        input logic clk_div,
        input logic [18:0] addr,
        input logic [3:0] photo_id,
        output logic [11:0] pixel
    );
    
    (* ram_style = "block" *)
    logic [7:0] memory [0:431999];
    
    (*ram_style = "distributed" *)
    logic [11:0] palette [0:2559];
    
    initial begin
        $readmemh("photo.mem", memory);
        $readmemh("palettes.mem", palette);
    end
    
    logic [7:0] pixel_index;
    logic [3:0] photo_id_dly;
    
    always_ff @(posedge clk_div) begin
        pixel_index <= memory[addr];
        photo_id_dly <= photo_id;
    end
    
    // Combinational palette lookup
    assign pixel = palette[
        {photo_id_dly, pixel_index}
        ];
    
    
endmodule
