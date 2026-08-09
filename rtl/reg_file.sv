`timescale 1ns/1ps

module reg_file(
    input  logic        clk,
    input  logic        we,
    input  logic [4:0]  r1,
    input  logic [4:0]  r2,
    input  logic [4:0]  rd,
    input  logic [31:0] wdata,
    output logic [31:0] d1,
    output logic [31:0] d2
);

    logic [31:0] regs[0:31];

    initial begin
        for (int i = 0; i < 32; i++)
            regs[i] = 0;
    end

    assign d1 = regs[r1];
    assign d2 = regs[r2];

    always_ff @(posedge clk) begin
        if (we && rd != 0)
            regs[rd] <= wdata;
    end

endmodule
