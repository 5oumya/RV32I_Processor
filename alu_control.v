module alu_control (
    input wire [6:0] opcode,
    input wire [2:0] funct3,
    input wire [6:0] funct7,

    output reg [3:0] alu_control
);

    // ALU operation definitions
    localparam ADD  = 4'b0000;
    localparam SUB  = 4'b0001;
    localparam AND  = 4'b0010;
    localparam OR   = 4'b0011;
    localparam XOR  = 4'b0100;
    localparam SLL  = 4'b0101;
    localparam SRL  = 4'b0110;
    localparam SRA  = 4'b0111;
    localparam SLT  = 4'b1000;
    localparam SLTU = 4'b1001;

    always @(*) begin

        case (opcode)

            // R-TYPE INSTRUCTIONS
            7'b0110011: begin
                case (funct3)

                    3'b000: begin
                        if (funct7[5])
                            alu_control = SUB;
                        else
                            alu_control = ADD;
                    end

                    3'b001: alu_control = SLL;
                    3'b010: alu_control = SLT;
                    3'b011: alu_control = SLTU;
                    3'b100: alu_control = XOR;

                    3'b101: begin
                        if (funct7[5])
                            alu_control = SRA;
                        else
                            alu_control = SRL;
                    end

                    3'b110: alu_control = OR;
                    3'b111: alu_control = AND;

                    default: alu_control = ADD;

                endcase
            end


            // I-TYPE ARITHMETIC INSTRUCTIONS
            7'b0010011: begin
                case (funct3)

                    3'b000: alu_control = ADD;  // ADDI
                    3'b001: alu_control = SLL;  // SLLI
                    3'b010: alu_control = SLT;  // SLTI
                    3'b011: alu_control = SLTU; // SLTIU
                    3'b100: alu_control = XOR;  // XORI

                    3'b101: begin
                        if (funct7[5])
                            alu_control = SRA;  // SRAI
                        else
                            alu_control = SRL;  // SRLI
                    end

                    3'b110: alu_control = OR;   // ORI
                    3'b111: alu_control = AND;  // ANDI

                    default: alu_control = ADD;

                endcase
            end


            // LOAD INSTRUCTIONS
            7'b0000011: alu_control = ADD;


            // STORE INSTRUCTIONS
            7'b0100011: alu_control = ADD;


            // B-TYPE INSTRUCTIONS
            7'b1100011: begin
                case (funct3)

                    3'b000: alu_control = SUB;  // BEQ
                    3'b001: alu_control = SUB;  // BNE

                    3'b100: alu_control = SLT;  // BLT
                    3'b101: alu_control = SLT;  // BGE

                    3'b110: alu_control = SLTU; // BLTU
                    3'b111: alu_control = SLTU; // BGEU

                    default: alu_control = ADD;

                endcase
            end


            // JAL
            7'b1101111: alu_control = ADD;


            // JALR
            7'b1100111: alu_control = ADD;


            // AUIPC
            7'b0010111: alu_control = ADD;


            // LUI
            7'b0110111: alu_control = ADD;


            // DEFAULT
            default: alu_control = ADD;

        endcase

    end

endmodule