
`timescale 1ns/1ps

module array2x2_tb;

    reg clk;
    reg rst;
    reg en;

    reg signed [7:0] testa_row0;
    reg signed [7:0] testb_col0;
    reg signed [7:0] testa_row1;
    reg signed [7:0] testb_col1;

    wire signed [31:0] result_c00;
    wire signed [31:0] result_c01;
    wire signed [31:0] result_c10;
    wire signed [31:0] result_c11;

    array2x2 dut(
        .clk(clk),
        .rst(rst),
        .en(en),
        .a_row0(testa_row0),
        .b_col0(testb_col0),
        .a_row1(testa_row1),
        .b_col1(testb_col1),
        .c00(result_c00),
        .c01(result_c01),
        .c10(result_c10),
        .c11(result_c11)
    );

    // Clock generation
    initial clk = 0;
    always #5 clk = ~clk;

    initial
    begin
        // Initialize inputs
        rst = 1;
        en = 0;

        testa_row0 = 0;
        testa_row1 = 0;
        testb_col0 = 0;
        testb_col1 = 0;

        // Apply synchronous reset
        @(posedge clk);
        #1;

        // Start computation
        @(negedge clk);
        rst = 0;
        en = 1;

        // First input values
        testa_row0 = 1;
        testa_row1 = 3;
        testb_col0 = 5;
        testb_col1 = 6;

        @(negedge clk);

        // Second input values
        testa_row0 = 2;
        testa_row1 = 4;
        testb_col0 = 7;
        testb_col1 = 8;

        @(negedge clk);

        // No more input data
        testa_row0 = 0;
        testa_row1 = 0;
        testb_col0 = 0;
        testb_col1 = 0;

        // Allow the array to finish computation
        repeat(2) @(posedge clk);
        #1;

        // Check outputs
        if (result_c00 !== 19)
            $display("FAIL: c00 = %d, expected 19", result_c00);
        else
            $display("PASS: c00 = 19");

        if (result_c01 !== 22)
            $display("FAIL: c01 = %d, expected 22", result_c01);
        else
            $display("PASS: c01 = 22");

        if (result_c10 !== 43)
            $display("FAIL: c10 = %d, expected 43", result_c10);
        else
            $display("PASS: c10 = 43");

        if (result_c11 !== 50)
            $display("FAIL: c11 = %d, expected 50", result_c11);
        else
            $display("PASS: c11 = 50");

        $display("Simulation completed.");
        $finish;
    end

endmodule
