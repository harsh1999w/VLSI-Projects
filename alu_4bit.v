module alu_4bit(
 input [3:0] A, B,
 input [1:0] opcode,
 output reg [3:0] result,
 output reg carry
);
always @(*) begin
 case(opcode)
  2'b00: {carry, result} = A + B; // ADD
  2'b01: {carry, result} = A - B; // SUB
  2'b10: begin result = A & B; carry = 0; end // AND
  2'b11: begin result = A | B; carry = 0; end // OR
  default: begin result = 0; carry = 0; end
 endcase
end
endmodule

module testbench;
    reg [3:0] A, B;
    reg [1:0] opcode;
    wire [3:0] result;
    wire carry;
    
    alu_4bit uut(.A(A), .B(B), .opcode(opcode), .result(result), .carry(carry));
    
    initial begin
        $dumpfile("dump.vcd"); $dumpvars(1);
        // ADD
        A=4'd5; B=4'd3; opcode=2'b00; #10;
        // SUB
        A=4'd5; B=4'd3; opcode=2'b01; #10;
        // AND
        A=4'd5; B=4'd3; opcode=2'b10; #10;
        // OR
        A=4'd5; B=4'd3; opcode=2'b11; #10;
        $finish;
    end
endmodule
