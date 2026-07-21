`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/16/2026 09:51:04 PM
// Design Name: 
// Module Name: ALU_8bit
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module ALU_8bit(
input [7:0] A,
    input [7:0] B,
    input [3:0] ALU_Sel,
    output reg [7:0] ALU_Out,
    output Zero,
    output Carry
    );
    reg C;

always @(*) begin
    C = 0;

    case(ALU_Sel)

        4'b0000:
            begin
                {C, ALU_Out} = A + B;
            end

        4'b0001:
            begin
                {C, ALU_Out} = A - B;
            end

        4'b0010:
            ALU_Out = A & B;

        4'b0011:
            ALU_Out = A | B;

        4'b0100:
            ALU_Out = A ^ B;

        4'b0101:
            ALU_Out = ~A;

        4'b0110:
            ALU_Out = A << 1;

        4'b0111:
            ALU_Out = A >> 1;

        4'b1000:
            ALU_Out = A + 1;

        4'b1001:
            ALU_Out = A - 1;

        default:
            ALU_Out = 8'b00000000;

    endcase

end

assign Zero = (ALU_Out == 8'b00000000);

assign Carry = C;   
endmodule
