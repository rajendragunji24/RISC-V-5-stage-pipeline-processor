`timescale 1ns/1ps

module if_id(
    input  logic        clk,
    input  logic        rst,
    input  logic        stall,
    input  logic        flush,
    input  logic [31:0] pc_in,
    input  logic [31:0] inst_in,
    output logic [31:0] pc_out,
    output logic [31:0] inst_out
);

    always_ff @(posedge clk or posedge rst) begin
        if (rst) begin
            pc_out   <= 0;
            inst_out <= 0;
        end
        else if (flush) begin
            pc_out   <= 0;
            inst_out <= 0;
        end
        else if (stall) begin
            pc_out   <= pc_out;
            inst_out <= inst_out;
        end
        else begin
            pc_out   <= pc_in;
            inst_out <= inst_in;
        end
    end

endmodule
