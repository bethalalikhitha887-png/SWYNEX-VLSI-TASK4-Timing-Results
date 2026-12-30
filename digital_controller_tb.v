`timescale 1ns/1ps

module digital_controller_tb;

    reg clk;
    reg reset;
    reg enable;
    reg input_a;
    reg input_b;

    wire output_y;

    integer i;
    integer errors;
    reg expected_output;

    // DUT Instantiation
    digital_controller dut (
        .clk(clk),
        .reset(reset),
        .enable(enable),
        .input_a(input_a),
        .input_b(input_b),
        .output_y(output_y)
    );

    // Clock Generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Testbench Stimulus
    initial begin
        errors = 0;

        reset = 0;
        enable = 0;
        input_a = 0;
        input_b = 0;

        $display("-----------------------------------------------");
        $display("SWYNEX TASK 3 - TESTBENCH SIMULATION");
        $display("Case | R E A B | Expected | Observed | Result");
        $display("-----------------------------------------------");

        // Test all 16 input combinations
        for (i = 0; i < 16; i = i + 1) begin

            @(negedge clk);

            {reset, enable, input_a, input_b} = i[3:0];

            expected_output =
                (~reset) & enable & input_a & input_b;

            @(posedge clk);
            #1;

            if (output_y === expected_output) begin
                $display("T%02d | %b %b %b %b |    %b     |    %b    | PASS",
                    i+1, reset, enable, input_a, input_b,
                    expected_output, output_y);
            end
            else begin
                $display("T%02d | %b %b %b %b |    %b     |    %b    | FAIL",
                    i+1, reset, enable, input_a, input_b,
                    expected_output, output_y);

                errors = errors + 1;
            end
        end

        // Validation 1: Normal input
        @(negedge clk);
        reset = 0;
        enable = 1;
        input_a = 1;
        input_b = 1;

        expected_output = 1;

        @(posedge clk);
        #1;

        if (output_y === expected_output)
            $display("V01 Normal Input | Expected 1 | Observed %b | PASS",
                     output_y);
        else begin
            $display("V01 Normal Input | Expected 1 | Observed %b | FAIL",
                     output_y);
            errors = errors + 1;
        end

        // Validation 2: Unknown input
        @(negedge clk);
        reset = 0;
        enable = 1;
        input_a = 1'bx;
        input_b = 1;

        @(posedge clk);
        #1;

        if (output_y === 1'bx)
            $display("V02 Unknown Input | Expected X | Observed %b | PASS",
                     output_y);
        else begin
            $display("V02 Unknown Input | Expected X | Observed %b | FAIL",
                     output_y);
            errors = errors + 1;
        end

        // Validation 3: Reset condition
        @(negedge clk);
        reset = 1;
        enable = 1;
        input_a = 1;
        input_b = 1;

        expected_output = 0;

        @(posedge clk);
        #1;

        if (output_y === expected_output)
            $display("V03 Reset | Expected 0 | Observed %b | PASS",
                     output_y);
        else begin
            $display("V03 Reset | Expected 0 | Observed %b | FAIL",
                     output_y);
            errors = errors + 1;
        end

        // Final Result
        $display("-----------------------------------------------");

        if (errors == 0)
            $display("FINAL RESULT: PASS");
        else
            $display("FINAL RESULT: FAIL - Errors = %0d", errors);

        $display("Total checks: 19");
        $display("-----------------------------------------------");

        $finish;
    end

endmodule
