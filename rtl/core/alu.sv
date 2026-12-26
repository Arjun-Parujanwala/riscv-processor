`timescale 1ns / 1ps
module alu(
    input logic [31:0] a, b,
    input logic [3:0] op,
    output logic [31:0] y,
    output logic zero
    );
    
    always_comb begin
        case (op)
        4'b0000: y = a + b;
        4'b1000: y = a - b;
        4'b0111: y = a & b;
        4'b0110: y = a | b;
        4'b0100: y = a ^ b;
        4'b0001: y = a << b[4:0];
        4'b0101: y = a >> b[4:0];
        4'b1101: y = $signed(a) >>> b[4:0];
        4'b0011: y = {31'b0, a < b};
        4'b0010: y = {31'b0, $signed(a) < $signed(b)};
        default: y = 32'b0;
        endcase
    end
    assign zero = (y == 32'b0);
endmodule
