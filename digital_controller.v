// Digital Controller - Task 01: Specify Logic
// Combinational implementation derived from the supplied practice dataset.
module digital_controller (
    input  wire reset,       // active-high reset
    input  wire enable,      // active-high enable
    input  wire input_a,
    input  wire input_b,
    output wire output_y
);
    assign output_y = (~reset) & enable & input_a & input_b;
endmodule
