`timescale 1ns / 1ps

module alu (
    input [7:0] A,
    input [7:0] B,
    input [2:0] OpCode,
    output reg [7:0] ALU_Result,
    output reg CarryOut
);

    always @(*) begin
        // Default assignment to prevent latches
        CarryOut = 1'b0;
        ALU_Result = 8'd0;
        
        case (OpCode)
            3'b000: {CarryOut, ALU_Result} = A + B; // Addition
            3'b001: ALU_Result = A - B;             // Subtraction
            3'b010: ALU_Result = A & B;             // Bitwise AND
            3'b011: ALU_Result = A | B;             // Bitwise OR
            3'b100: ALU_Result = A ^ B;             // Bitwise XOR
            3'b101: ALU_Result = ~A;                // Bitwise NOT
            3'b110: ALU_Result = A << 1;            // Logical Shift Left
            3'b111: ALU_Result = A >> 1;            // Logical Shift Right
            default: ALU_Result = 8'd0;
        endcase
    end

endmodule