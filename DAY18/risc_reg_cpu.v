module risc_reg_cpu (
    input clk,
    input reset,
    output [7:0] R0,
    output [7:0] R1,
    output [7:0] R2,
    output [7:0] R3
);

    reg [3:0] PC;
    reg [7:0] IR;

    reg [7:0] reg_file [0:3];
    reg [7:0] program [0:15];

    wire [1:0] rd  = IR[7:6];
    wire [1:0] rs1 = IR[5:4];
    wire [1:0] rs2 = IR[3:2];
    wire [1:0] opcode = IR[1:0];

    parameter ADD = 2'b00;
    parameter SUB = 2'b01;

    initial begin
        program[0] = 8'b01_00_01_00; // R1 = R0 + R1
        program[1] = 8'b10_01_00_01; // R2 = R1 - R0

        reg_file[0] = 8'd5;
        reg_file[1] = 8'd3;
        reg_file[2] = 0;
        reg_file[3] = 0;
    end

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            PC <= 0;
        end else begin
            IR <= program[PC];
            PC <= PC + 1;

            case(opcode)
                ADD: reg_file[rd] <= reg_file[rs1] + reg_file[rs2];
                SUB: reg_file[rd] <= reg_file[rs1] - reg_file[rs2];
            endcase
        end
    end

    assign R0 = reg_file[0];
    assign R1 = reg_file[1];
    assign R2 = reg_file[2];
    assign R3 = reg_file[3];

endmodule