// 10 images x 240x180, 8-bit indexed color, one 256-entry RGB444 palette/image.
// Keep your existing photos.mem and palettes.mem files; do NOT use old photo.mem.
module image_rom (
    input  logic        clk_div,
    input  logic [18:0] addr,
    input  logic [3:0]  photo_id,
    output logic [11:0] pixel
);
    (* ram_style = "block" *)
    logic [7:0] memory [0:431999];
    (* rom_style = "distributed" *)
    logic [11:0] palette [0:2559];

    initial begin
        $readmemh("photos.mem", memory);
        $readmemh("palettes.mem", palette);
    end

    logic [7:0] pixel_index;
    logic [3:0] photo_id_dly;
    always_ff @(posedge clk_div) begin
        pixel_index   <= memory[addr];
        photo_id_dly  <= photo_id;
    end
    assign pixel = palette[{photo_id_dly, pixel_index}];
endmodule
