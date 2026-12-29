`timescale 1ns / 1ps

module alu_control_tb;

    reg [6:0] opcode;
    reg [2:0] funct3;
    reg [6:0] funct7;

    wire [3:0] alu_control;

    integer passed;
    integer failed;

    // Design Under Test
    alu_control dut (
        .opcode(opcode),
        .funct3(funct3),
        .funct7(funct7),
        .alu_control(alu_control)
    );

    // Automatic verification task
    task check;

        input [6:0] op;
        input [2:0] f3;
        input [6:0] f7;
        input [3:0] expected;

        begin

            opcode = op;
            funct3 = f3;
            funct7 = f7;

            #10;

            if (alu_control === expected) begin

                $display("PASS: opcode=%b funct3=%b funct7=%b control=%b",
                         opcode, funct3, funct7, alu_control);

                passed = passed + 1;

            end else begin

                $display("FAIL: opcode=%b funct3=%b funct7=%b control=%b expected=%b",
                         opcode, funct3, funct7,
                         alu_control, expected);

                failed = failed + 1;

            end
        end

    endtask


    initial begin

        passed = 0;
        failed = 0;

        $dumpfile("alu_control_waveform.vcd");
        $dumpvars(0, alu_control_tb);

        $display("===== ALU CONTROL TEST STARTED =====");


        // R-TYPE INSTRUCTIONS

        check(7'b0110011, 3'b000, 7'b0000000, 4'b0000); // ADD
        check(7'b0110011, 3'b000, 7'b0100000, 4'b0001); // SUB
        check(7'b0110011, 3'b111, 7'b0000000, 4'b0010); // AND
        check(7'b0110011, 3'b110, 7'b0000000, 4'b0011); // OR
        check(7'b0110011, 3'b100, 7'b0000000, 4'b0100); // XOR
        check(7'b0110011, 3'b001, 7'b0000000, 4'b0101); // SLL
        check(7'b0110011, 3'b101, 7'b0000000, 4'b0110); // SRL
        check(7'b0110011, 3'b101, 7'b0100000, 4'b0111); // SRA
        check(7'b0110011, 3'b010, 7'b0000000, 4'b1000); // SLT
        check(7'b0110011, 3'b011, 7'b0000000, 4'b1001); // SLTU


        // I-TYPE INSTRUCTIONS

        check(7'b0010011, 3'b000, 7'b0000000, 4'b0000); // ADDI
        check(7'b0010011, 3'b111, 7'b0000000, 4'b0010); // ANDI
        check(7'b0010011, 3'b110, 7'b0000000, 4'b0011); // ORI
        check(7'b0010011, 3'b100, 7'b0000000, 4'b0100); // XORI
        check(7'b0010011, 3'b001, 7'b0000000, 4'b0101); // SLLI
        check(7'b0010011, 3'b101, 7'b0000000, 4'b0110); // SRLI
        check(7'b0010011, 3'b101, 7'b0100000, 4'b0111); // SRAI
        check(7'b0010011, 3'b010, 7'b0000000, 4'b1000); // SLTI
        check(7'b0010011, 3'b011, 7'b0000000, 4'b1001); // SLTIU


        // LOAD AND STORE

        check(7'b0000011, 3'b010, 7'b0000000, 4'b0000); // LW
        check(7'b0100011, 3'b010, 7'b0000000, 4'b0000); // SW


        // BRANCH INSTRUCTIONS

        check(7'b1100011, 3'b000, 7'b0000000, 4'b0001); // BEQ
        check(7'b1100011, 3'b001, 7'b0000000, 4'b0001); // BNE
        check(7'b1100011, 3'b100, 7'b0000000, 4'b1000); // BLT
        check(7'b1100011, 3'b101, 7'b0000000, 4'b1000); // BGE
        check(7'b1100011, 3'b110, 7'b0000000, 4'b1001); // BLTU
        check(7'b1100011, 3'b111, 7'b0000000, 4'b1001); // BGEU


        // JUMP AND U-TYPE INSTRUCTIONS

        check(7'b1101111, 3'b000, 7'b0000000, 4'b0000); // JAL
        check(7'b1100111, 3'b000, 7'b0000000, 4'b0000); // JALR
        check(7'b0010111, 3'b000, 7'b0000000, 4'b0000); // AUIPC
        check(7'b0110111, 3'b000, 7'b0000000, 4'b0000); // LUI


        // CORNER CASES

        // ADDI must ignore bit 30
        check(7'b0010011, 3'b000, 7'b0100000, 4'b0000);

        // Negative immediate
        check(7'b0010011, 3'b000, 7'b1111111, 4'b0000);

        // Unsupported opcode: default ADD
        check(7'b1111111, 3'b000, 7'b0000000, 4'b0000);


        // FINAL REPORT

        $display("============================");
        $display("Total tests : %0d", passed + failed);
        $display("Passed      : %0d", passed);
        $display("Failed      : %0d", failed);
        $display("============================");

        $finish;

    end

endmodule