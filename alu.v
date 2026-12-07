module ALU(x,y,a,b,opcode);
  input [3:0] a,b,opcode;
  output reg [3:0] x,y;
  always @(a,b,opcode)begin
    x =4'b0000;
    y=4'b0000;
    case (opcode)
      4'b0000: x= a&b;
      4'b0001: x= a^b;
      4'b0010: {y,x}= a+b;
      4'b0011: {y,x}= a-b;
      4'b0100: x= a|b;
      default: $display("Invalid");
    endcase
  endmodule
    
