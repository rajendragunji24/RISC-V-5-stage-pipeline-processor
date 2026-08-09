`timescale 1ns/1ps

module data_mem(
    input  logic        clk,
    input  logic        mem_read,
    input  logic        mem_write,
    input  logic [31:0] addr,
    input  logic [31:0] wdata,
    output logic [31:0] rdata
);

    logic [31:0] ram[0:255];

    assign rdata = mem_read ? ram[addr[31:2]] : 0;

    always_ff @(posedge clk) begin
        if (mem_write)
            ram[addr[31:2]] <= wdata;
    end

    initial begin
        for (int i = 0; i < 256; i++)
            ram[i] = 0;
    end

endmodule
