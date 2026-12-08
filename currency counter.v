`timescale 1ns / 1ps

module currency_counter(
  input reset,
  input clk,

    input note_10,
    input note_20,
    input note_50,
    input note_100,
    input note_200,
    input note_500,

    output reg [15:0] count_10,
    output reg [15:0] count_20,
    output reg [15:0] count_50,
    output reg [15:0] count_100,
    output reg [15:0] count_200,
    output reg [15:0] count_500,

    output wire [31:0] total_notes,
    output wire [31:0] total_amount
);
always @(posedge clk) 
begin

    if (reset)
     begin
        count_10  <= 16'd0;
        count_20  <= 16'd0;
        count_50  <= 16'd0;
        count_100 <= 16'd0;
        count_200 <= 16'd0;
        count_500 <= 16'd0;
    end

    else
     begin

        if (note_10 && count_10 < 16'hFFFF)
            count_10 <= count_10 + 16'd1;

        if (note_20 && count_20 < 16'hFFFF)
            count_20 <= count_20 + 16'd1;

        if (note_50 && count_50 < 16'hFFFF)
            count_50 <= count_50 + 16'd1;

        if (note_100 && count_100 < 16'hFFFF)
            count_100 <= count_100 + 16'd1;

        if (note_200 && count_200 < 16'hFFFF)
            count_200 <= count_200 + 16'd1;

        if (note_500 && count_500 < 16'hFFFF)
            count_500 <= count_500 + 16'd1;

    end

end
// Calculate total number of notes
assign total_notes =
    {16'd0, count_10}  +
    {16'd0, count_20}  +
    {16'd0, count_50}  +
    {16'd0, count_100} +
    {16'd0, count_200} +
    {16'd0, count_500};


// Calculate total currency amount in rupees
assign total_amount =
    ({16'd0, count_10}  * 32'd10)  +
    ({16'd0, count_20}  * 32'd20)  +
    ({16'd0, count_50}  * 32'd50)  +
    ({16'd0, count_100} * 32'd100) +
    ({16'd0, count_200} * 32'd200) +
    ({16'd0, count_500} * 32'd500);
endmodule
