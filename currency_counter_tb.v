`timescale 1ns / 1ps

module currency_counter_tb;

// Inputs to DUT
reg clk;
reg reset;

reg note_10;
reg note_20;
reg note_50;
reg note_100;
reg note_200;
reg note_500;

// Outputs from DUT
wire [15:0] count_10;
wire [15:0] count_20;
wire [15:0] count_50;
wire [15:0] count_100;
wire [15:0] count_200;
wire [15:0] count_500;

wire [31:0] total_notes;
wire [31:0] total_amount;


// Clock generation
initial begin
    clk = 0;
end

always #5 clk = ~clk;


// Instantiate DUT
currency_counter DUT (
    .clk(clk),
    .reset(reset),

    .note_10(note_10),
    .note_20(note_20),
    .note_50(note_50),
    .note_100(note_100),
    .note_200(note_200),
    .note_500(note_500),

    .count_10(count_10),
    .count_20(count_20),
    .count_50(count_50),
    .count_100(count_100),
    .count_200(count_200),
    .count_500(count_500),

    .total_notes(total_notes),
    .total_amount(total_amount)
);


// Test sequence
initial begin

    // Initialize inputs
    reset = 1;
    note_10  = 0;
    note_20  = 0;
    note_50  = 0;
    note_100 = 0;
    note_200 = 0;
    note_500 = 0;

    // Apply reset for two clock cycles
    repeat (2) @(posedge clk);

    // Release reset and apply one ₹100 note
    @(negedge clk);
    reset = 0;
    note_100 = 1;

    // Wait for counter update
    @(posedge clk);

    // Remove note pulse
    @(negedge clk);
    note_100 = 0;

    // Wait before displaying results
    repeat (2) @(posedge clk);

    // Display results
    $display("----------------------------------");
    $display("100 Rupee Notes = %0d", count_100);
    $display("Total Notes     = %0d", total_notes);
    $display("Total Amount    = %0d", total_amount);
    $display("----------------------------------");

    // End simulation
    $finish;

end

endmodule