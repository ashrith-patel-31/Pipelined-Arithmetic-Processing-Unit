`timescale 1ns/1ps

module tb_pipelined_arithmetic_unit;

    reg clk;
    reg reset;
    reg valid_in;

    reg [15:0] A;
    reg [15:0] B;
    reg [15:0] C;

    wire [31:0] Y;
    wire valid_out;

    // Instantiate DUT
    pipelined_arithmetic_unit DUT (
        .clk(clk),
        .reset(reset),
        .valid_in(valid_in),
        .A(A),
        .B(B),
        .C(C),
        .Y(Y),
        .valid_out(valid_out)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Test sequence
    initial begin

        // Initial values
        reset = 1;
        valid_in = 0;
        A = 16'd0;
        B = 16'd0;
        C = 16'd0;

        // Reset
        #20;
        reset = 0;

        // Test 1: (10 × 20) + 5 = 205
        @(negedge clk);
        valid_in = 1;
        A = 16'd10;
        B = 16'd20;
        C = 16'd5;

        // Test 2: (3 × 7) + 2 = 23
        @(negedge clk);
        A = 16'd3;
        B = 16'd7;
        C = 16'd2;

        // Test 3: (100 × 4) + 10 = 410
        @(negedge clk);
        A = 16'd100;
        B = 16'd4;
        C = 16'd10;

        // Stop valid inputs
        @(negedge clk);
        valid_in = 0;
        A = 16'd0;
        B = 16'd0;
        C = 16'd0;

        // Wait for pipeline
        #80;

        $finish;

    end

endmodule