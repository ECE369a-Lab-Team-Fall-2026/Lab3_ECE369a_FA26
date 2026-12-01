`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// ECE369 - Computer Architecture
// Module - Top_tb.v
// Description - Direct testbench for the Top pipelined MIPS processor to verify
//               full program execution, PC progression, writeback data, and
//               final $v0 / $v1 results.
////////////////////////////////////////////////////////////////////////////////

module Top_tb();

    // Inputs
    reg Clk;
    reg Reset;

    // Outputs
    wire [31:0] PC_out;
    wire [31:0] WriteData_out;
    wire [31:0] PC_WB_out;
    wire [31:0] V0_out;
    wire [31:0] V1_out;

    // Instantiate the Top CPU module directly
    Top uut (
        .Clk(Clk),
        .Reset(Reset),
        .PC_out(PC_out),
        .WriteData_out(WriteData_out),
        .PC_WB_out(PC_WB_out),
        .V0_out(V0_out),
        .V1_out(V1_out)
    );

    // 100 MHz Clock (10 ns period = 1 instruction cycle per 10 ns)
    initial begin
        Clk = 1'b0;
        forever #5 Clk = ~Clk;
    end

    // Cycle counter for easy debugging
    integer cycle_count;
    always @(posedge Clk) begin
        if (Reset)
            cycle_count <= 0;
        else
            cycle_count <= cycle_count + 1;
    end

    // Stimulus & Program Execution Control
    initial begin
        // 1. Assert synchronous Reset for 2 full clock cycles
        Reset = 1'b1;
        #20;
        Reset = 1'b0;

        // 2. Run for enough cycles to complete your entire MIPS program
        // (10,000 ns = 1,000 clock cycles; increase if your program has long loops)
        #10000;

        $display("==========================================================");
        $display("Simulation Timeout Reached at Cycle %0d (%0t ns)", cycle_count, $time);
        $display("Final $v0 (V0_out) = %0d (0x%h)", V0_out, V0_out);
        $display("Final $v1 (V1_out) = %0d (0x%h)", V1_out, V1_out);
        $display("==========================================================");
        $stop;
    end

    // Monitor execution on every clock edge
    always @(posedge Clk) begin
        if (!Reset) begin
            $display("Cycle %0d | PC_IF: %h | PC_WB: %h | WriteData: %h | $v0: %0d | $v1: %0d",
                     cycle_count, PC_out, PC_WB_out, WriteData_out, V0_out, V1_out);
        end
    end

endmodule
