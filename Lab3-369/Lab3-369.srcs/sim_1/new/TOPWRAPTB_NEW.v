`timescale 1ns / 1ps
/*
ECE 369
Aidan Walker50%
Sean Maloney 50%

TESTBENCH< Pretty much just runs the clock and sees if our outputs are as expected

Run for 20 mili seconds

    Task Check will check at each time for X and y to be the correct numbers (calculated from given VBSME)
    when the PC is at the j $Ra location, this is to avoid checking at every time, and potentially getting a false positive

*/
module Top_tb;
    reg  Clk = 0, Reset = 1;
    wire [31:0] PC_out, WriteData_out, PC_WB_out, V0_out, V1_out;

    Top dut (.Clk(Clk), .Reset(Reset), .PC_out(PC_out), .WriteData_out(WriteData_out),
             .PC_WB_out(PC_WB_out), .V0_out(V0_out), .V1_out(V1_out));

    always #5 Clk = ~Clk;

    task check(input integer n, input [31:0] x, input [31:0] y);
        begin
            wait (PC_WB_out == 32'h174);
            if (V0_out == x && V1_out == y)
                $display("test %0d PASS: v0=%0d v1=%0d", n, V0_out, V1_out);
            else
                $display("test %0d FAIL: got v0=%0d v1=%0d, expected %0d,%0d",
                         n, V0_out, V1_out, x, y);
            wait (PC_WB_out != 32'h174);
        end
    endtask

    initial begin
        #42 Reset = 0;
        check(1, 3, 2);
        check(2, 16, 0);
        check(3, 12, 0);
        check(4, 8, 3);
        check(5, 5, 16);
        $display("done");
        $finish;
    end


endmodule