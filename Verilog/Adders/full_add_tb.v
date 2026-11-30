`timescale 1ns / 1ps
module full_add_tb;
reg A, B, Cin;
wire sum, carry;
full_add dut (A, B, Cin, sum, carry);
integer i;
initial begin
$monitor("A=%b B=%b Cin=%b | SUM=%b CARRY=%b",
A, B, Cin, sum, carry);

for (i = 0; i < 8; i = i + 1) begin
 = i;
#10;
end
$finish;
end

endmodule
