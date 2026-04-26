module tb_alu;
  reg [3:0] A;
  reg [3:0]B;
  reg [1:0] S;
  wire [3:0] result;
  
  alu_4bit uut(
    .A(A) , .B(B) , .S(S),
    .result(result)
  );
  
  initial begin
    $dumpfile("alu.vcd");
    $dumpvars(0,tb_alu);
    A=4'b0001;
    B=4'b0000;
    $monitor(" A=%b B=%b S=%b | result=%b",A,B,S,result);
    S=2'b00;#10;
    S=2'b01;#10;
    S=2'b10;#10;
    S=2'b11;#10;
    
    $finish;
  end
endmodule
    
