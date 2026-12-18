module gated_and_controller (
    input  wire reset,
    input  wire enable,
    input  wire input_a,
    input  wire input_b,
    output reg  out_y
);
    always @(*) begin
        if (reset)
            out_y = 1'b0;
        else if (enable)
            out_y = input_a & input_b;
        else
            out_y = 1'b0;
    end
endmodule
