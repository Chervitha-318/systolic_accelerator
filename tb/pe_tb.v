
`timescale 1ns/1ps

module pe_tb;

    reg clk;
    reg rst;
    reg en;

    reg signed [7:0] test_a;
    reg signed [7:0] test_b;

    wire signed [31:0] result_acc;
    wire signed [7:0] result_a;
    wire signed [7:0] result_b;

    pe dut (
        .a_in(test_a),
        .b_in(test_b),
        .acc(result_acc),
        .a_out(result_a),
        .b_out(result_b),
        .clk(clk),
        .rst(rst),
        .en(en)
    );

    initial clk = 0;
    always #5 clk = ~clk;

    initial begin

        // TEST 1: RESET
        rst = 1;
        en = 0;
        test_a = 0;
        test_b = 0;

        @(posedge clk);
        #1;

        if (result_acc !== 0 || result_a !== 0 || result_b !== 0)
            $display("FAIL: Reset");
        else
            $display("PASS: Reset");

        // TEST 2: Positive multiplication
        @(negedge clk);
        rst = 0;
        en = 1;
        test_a = 2;
        test_b = 3;

        @(posedge clk);
        #1;

        if (result_acc !== 6)
            $display("FAIL: Positive MAC");
        else
            $display("PASS: Positive MAC");

        // TEST 3: Accumulation
        @(negedge clk);
        test_a = 4;
        test_b = 5;

        @(posedge clk);
        #1;

        if (result_acc !== 26)
            $display("FAIL: Accumulation");
        else
            $display("PASS: Accumulation");

        // TEST 4: Enable hold
        @(negedge clk);
        en = 0;
        test_a = 7;
        test_b = 8;

        @(posedge clk);
        #1;

        if (result_acc !== 26 || result_a !== 4 || result_b !== 5)
            $display("FAIL: Hold");
        else
            $display("PASS: Hold");

        // TEST 5: Negative multiplication
        @(negedge clk);
        en = 1;
        test_a = -3;
        test_b = 4;

        @(posedge clk);
        #1;

        if (result_acc !== 14)
            $display("FAIL: Negative MAC");
        else
            $display("PASS: Negative MAC");

        // TEST 6: Zero multiplication
        @(negedge clk);
        test_a = 0;
        test_b = -9;

        @(posedge clk);
        #1;

        if (result_acc !== 14)
            $display("FAIL: Zero MAC");
        else
            $display("PASS: Zero MAC");

        $display("Simulation completed.");
        $finish;

    end

endmodule
