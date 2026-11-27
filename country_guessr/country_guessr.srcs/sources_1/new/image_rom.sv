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
        input logic [14:0] addr,
        output logic [11:0] pixel
    );
    
    (* ram_style = "block" *)
    logic [11:0] memory [0:19199];
    
    initial begin
        $readmemh("photo.mem", memory);
    end
    
    always_ff @(posedge clk_div) begin
        pixel <= memory[addr];
    end
    
    
endmodule
