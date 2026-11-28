// Existing 100 MHz -> 25 MHz divider, as used in your working project.
// A Clocking Wizard 25 MHz output is preferable for production clock routing.
module clk_divider (
    input  logic clk, rst,
    output logic clk_div
);
    logic [1:0] count = 2'b00;
    always_ff @(posedge clk) begin
        if (rst) count <= 2'b00;
        else     count <= count + 2'b01;
    end
    assign clk_div = count[1];
endmodule
