`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03.10.2026 21:54:27
// Design Name: 
// Module Name: Arthimetic_pipelined_unit
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
///////////////////////////////////////////////////////////////////////////////

module pipelined_arithmetic_unit #(
    parameter WIDTH = 16
)(
    input  wire                   clk,
    input  wire                   reset,
    input  wire                   valid_in,

    input  wire [WIDTH-1:0]       A,
    input  wire [WIDTH-1:0]       B,
    input  wire [WIDTH-1:0]       C,

    output reg  [2*WIDTH-1:0]     Y,
    output reg                    valid_out
);

    // ============================================================
    // STAGE 1: INPUT REGISTERS
    // ============================================================

    reg [WIDTH-1:0]       A_reg;
    reg [WIDTH-1:0]       B_reg;
    reg [2*WIDTH-1:0]     C_reg;

    // ============================================================
    // STAGE 2: MULTIPLICATION REGISTERS
    // ============================================================

    reg [2*WIDTH-1:0]     product_reg;
    reg [2*WIDTH-1:0]     C_pipe_reg;

    // ============================================================
    // VALID SIGNAL PIPELINE
    // ============================================================

    reg valid_stage1;
    reg valid_stage2;

    // ============================================================
    // PIPELINED DATAPATH
    // ============================================================

    always @(posedge clk) begin

        if (reset) begin

            // Reset Stage 1
            A_reg <= 0;
            B_reg <= 0;
            C_reg <= 0;

            // Reset Stage 2
            product_reg <= 0;
            C_pipe_reg <= 0;

            // Reset Output
            Y <= 0;

            // Reset Valid Signals
            valid_stage1 <= 0;
            valid_stage2 <= 0;
            valid_out    <= 0;

        end

        else begin

            // ====================================================
            // STAGE 1: INPUT REGISTRATION
            // ====================================================

            A_reg <= A;
            B_reg <= B;

            // Extend C from WIDTH bits to 2*WIDTH bits
            C_reg <= {{WIDTH{1'b0}}, C};

            // Register valid input
            valid_stage1 <= valid_in;


            // ====================================================
            // STAGE 2: MULTIPLICATION
            // ====================================================

            product_reg <= A_reg * B_reg;

            // Keep C aligned with multiplication result
            C_pipe_reg <= C_reg;

            // Move valid signal to Stage 2
            valid_stage2 <= valid_stage1;


            // ====================================================
            // STAGE 3: ADDITION + OUTPUT
            // ====================================================

            Y <= product_reg + C_pipe_reg;

            // Output valid signal
            valid_out <= valid_stage2;

        end
    end

endmodule