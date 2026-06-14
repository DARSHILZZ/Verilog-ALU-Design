`timescale 1ns / 1ps

module tb_alu;

    // Inputs mapped to reg
    reg [7:0] A;
    reg [7:0] B;
    reg [2:0] OpCode;

    // Outputs mapped to wire
    wire [7:0] ALU_Result;
    wire CarryOut;

    // Instantiate the Unit Under Test (UUT)
    alu uut (
        .A(A), 
        .B(B), 
        .OpCode(OpCode), 
        .ALU_Result(ALU_Result), 
        .CarryOut(CarryOut)
    );

    initial begin
        // VCD Dump Commands for Colab/EDA Playground
        $dumpfile("alu_waves.vcd");
        $dumpvars(0, tb_alu);

        // Initialize Inputs
        A = 0; B = 0; OpCode = 0;

        // Interval 10ns - 20ns: Addition Stimulus (15 + 10)
        #10 A = 8'd15; B = 8'd10; OpCode = 3'b000;
        
        // Interval 20ns - 30ns: Intentional Overflow (255 + 1)
        #10 A = 8'd255; B = 8'd1; OpCode = 3'b000;
        
        // Interval 30ns - 60ns: Other operations test
        #10 A = 8'd20; B = 8'd15; OpCode = 3'b001; // Subtraction
        #10 A = 8'hAA; B = 8'h55; OpCode = 3'b010; // AND
        #10 A = 8'hAA; B = 8'h55; OpCode = 3'b011; // OR
        
        // Interval 60ns - 70ns: Logical Shift-Left (A = 5)
        #10 A = 8'd5; B = 8'd0; OpCode = 3'b110;
        
        // Finish simulation
        #10 $finish;
    end

    // Optional: Monitor to print values directly to console
    initial begin
        $monitor("Time=%0t | A=%d, B=%d, OpCode=%b | Result=%d, CarryOut=%b", 
                 $time, A, B, OpCode, ALU_Result, CarryOut);
    end

endmodule