`timescale 1ns / 1ps

module alu_tb;

    reg [31:0] A;
    reg [31:0] B;
    reg [3:0] alu_control;

    wire [31:0] result;
    wire zero;

    integer passed;
    integer failed;

    // Instantiate the ALU (Design Under Test)
    alu dut (
        .A(A),
        .B(B),
        .alu_control(alu_control),
        .result(result),
        .zero(zero)
    );

    // Task for automatic verification
    task check;
        input [31:0] a;
        input [31:0] b;
        input [3:0] control;
        input [31:0] expected;

        begin
            A = a;
            B = b;
            alu_control = control;

            #10;

            if ((result === expected) &&
                (zero === (expected == 32'b0))) begin

                $display("PASS: control=%b A=%h B=%h result=%h zero=%b",
                         control, A, B, result, zero);

                passed = passed + 1;

            end else begin

                $display("FAIL: control=%b A=%h B=%h result=%h expected=%h zero=%b",
                         control, A, B, result, expected, zero);

                failed = failed + 1;

            end
        end
    endtask

    initial begin

        passed = 0;
        failed = 0;

        $display("===== ALU TEST STARTED =====");

        // ADD
        check(32'd15, 32'd5, 4'b0000, 32'd20);

        // SUB
        check(32'd15, 32'd5, 4'b0001, 32'd10);

        // AND
        check(32'd12, 32'd10, 4'b0010, 32'd8);

        // OR
        check(32'd12, 32'd10, 4'b0011, 32'd14);

        // XOR
        check(32'd12, 32'd10, 4'b0100, 32'd6);

        // SLL
        check(32'd5, 32'd2, 4'b0101, 32'd20);

        // SRL
        check(32'd20, 32'd2, 4'b0110, 32'd5);

        // SRA
        check(-32'd20, 32'd2, 4'b0111, -32'd5);

        // SLT (Signed)
        check(-32'd5, 32'd3, 4'b1000, 32'd1);

        // SLTU (Unsigned)
        check(-32'd5, 32'd3, 4'b1001, 32'd0);


        // ===== CORNER CASES =====

        // Zero flag
        check(32'd10, 32'd10, 4'b0001, 32'd0);

        // Negative subtraction
        check(32'd5, 32'd10, 4'b0001, -32'd5);

        // Addition overflow (32-bit wraparound)
        check(32'hFFFFFFFF, 32'd1, 4'b0000, 32'd0);

        // Signed overflow
        check(32'h7FFFFFFF, 32'd1, 4'b0000, 32'h80000000);

        // Logical right shift of negative number
        check(32'h80000000, 32'd1, 4'b0110, 32'h40000000);

        // Arithmetic right shift of negative number
        check(32'h80000000, 32'd1, 4'b0111, 32'hC0000000);

        // Maximum shift amount
        check(32'd1, 32'd31, 4'b0101, 32'h80000000);

        // Shift by zero
        check(32'd25, 32'd0, 4'b0101, 32'd25);

        // Only lower 5 bits of B are used
        check(32'd5, 32'd32, 4'b0101, 32'd5);

        // SLT false
        check(32'd10, 32'd5, 4'b1000, 32'd0);

        // SLTU true
        check(32'd5, 32'd10, 4'b1001, 32'd1);

        // Invalid ALU control
        check(32'd10, 32'd5, 4'b1111, 32'd0);


        // ===== FINAL REPORT =====

        $display("============================");
        $display("Total tests : %0d", passed + failed);
        $display("Passed      : %0d", passed);
        $display("Failed      : %0d", failed);
        $display("============================");

        $finish;

    end


    initial begin
        $dumpfile("alu_waveform.vcd");
        $dumpvars(0, alu_tb);
    end
endmodule