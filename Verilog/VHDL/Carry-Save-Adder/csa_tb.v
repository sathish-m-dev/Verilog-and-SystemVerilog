`timescale 1ns / 1ps
module csa_tb;
    parameter N = 8;
    reg [N-1:0] A;
    reg [N-1:0] B;
    reg [N-1:0] C;
    wire [N:0] Sum;
    reg [N:0] Expected;
  
    // Instantiate Carry Save Adder
    csa #(N) uut (
        .A(A),
        .B(B),
        .C(C),
        .Sum(Sum)
    );

    initial begin
        // Test Case 1
        A = 8'd15;
        B = 8'd10;
        C = 8'd5;
        #10;
        Expected = {1'b0,A} + {1'b0,B} + {1'b0,C};
        $display("A=%d B=%d C=%d Sum=%d Expected=%d",
                  A, B, C, Sum, Expected);

        // Test Case 2
        A = 8'd100;
        B = 8'd50;
        C = 8'd25;
        #10;
        Expected = {1'b0,A} + {1'b0,B} + {1'b0,C};
        $display("A=%d B=%d C=%d Sum=%d Expected=%d",
                  A, B, C, Sum, Expected);

        // Test Case 3
        A = 8'd200;
        B = 8'd100;
        C = 8'd50;
        #10;
        Expected = {1'b0,A} + {1'b0,B} + {1'b0,C};
        $display("A=%d B=%d C=%d Sum=%d Expected=%d",
                  A, B, C, Sum, Expected);

        // Test Case 4
        A = 8'd255;
        B = 8'd1;
        C = 8'd1;
        #10;
        Expected = {1'b0,A} + {1'b0,B} + {1'b0,C};
        $display("A=%d B=%d C=%d Sum=%d Expected=%d",
                  A, B, C, Sum, Expected);

        // Test Case 5
        A = 8'd255;
        B = 8'd255;
        C = 8'd255;
        #10;
        Expected = {1'b0,A} + {1'b0,B} + {1'b0,C};
        $display("A=%d B=%d C=%d Sum=%d Expected=%d",
                  A, B, C, Sum, Expected);

        #10;
        $finish;

    end
endmodule
