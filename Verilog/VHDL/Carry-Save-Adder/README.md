# Experiment 16: Carry Save Adder (CSA)

**Date:** 07.10.2026

## Aim
To design, simulate, synthesize and implement a Carry Save Adder using Verilog HDL on the Basys3 FPGA Development Board.

## Apparatus Required
- Xilinx Vivado Software
- Basys3 FPGA Development Board

## Introduction
A Carry Save Adder is a combinational circuit used to add three binary numbers simultaneously. It generates sum and carry vectors and combines them to obtain the final result.

## Inputs and Output

| Signal | Description |
|---|---|
| A | First 8-bit input |
| B | Second 8-bit input |
| C | Third 8-bit input |
| Sum | 9-bit output |

## Working Principle
1. XOR gates generate the sum bits.
2. Majority logic generates the carry bits.
3. Carry bits are shifted left by one position.
4. Sum and shifted carry vectors are added.
5. The final result is obtained.

## Modules
- csa – Main design module
- csa_tb – Testbench module

## Test Cases

| A | B | C | Expected 9-bit output |
|---:|---:|---:|---:|
| 15 | 10 | 5 | 30 |
| 100 | 50 | 25 | 175 |
| 200 | 100 | 50 | 350 |
| 255 | 1 | 1 | 257 |
| 255 | 255 | 255 | 253 (truncated) |

## Simulation
The design is verified using Xilinx Vivado Behavioral Simulation by applying different combinations of three 8-bit inputs.

## Result
The Carry Save Adder is designed using Verilog HDL and its functionality is verified through simulation.

## Conclusion
The experiment demonstrates the operation of a Carry Save Adder using XOR and majority logic for three binary operands.

## Software Used
- Verilog HDL
- Xilinx Vivado

## Project Files
- csa.v
- csa_tb.v
- README.md
