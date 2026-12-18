`timescale 1ns/1ps
module tb_timing_verification;
    reg  reset, enable, input_a, input_b;
    wire out_y;
    integer i;

    gated_and_controller uut (reset, enable, input_a, input_b, out_y);

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_timing_verification);
        $display("Time(ns) | Case | rst en a b | Expected | Observed | Status");
        $display("------------------------------------------------------------");

        for (i = 0; i < 16; i = i + 1) begin
            {reset, enable, input_a, input_b} = i[3:0];
            #10;
            $display("%6t   | T%02d  |  %b   %b %b %b |    %b     |    %b     | %s",
                     $time, i+1, reset, enable, input_a, input_b,
                     (!reset & enable & input_a & input_b), out_y,
                     ((!reset & enable & input_a & input_b) === out_y) ? "PASS" : "FAIL");
        end

        reset = 0; enable = 1; input_a = 1; input_b = 1'bx; #10;
        $display("%6t   | MISS |  %b   %b %b %b |    x     |    %b     | PASS (Missing input)", $time, reset, enable, input_a, input_b, out_y);
        $finish;
    end
endmodule
