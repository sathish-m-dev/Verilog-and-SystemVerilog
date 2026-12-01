# Experiment 10: Implementation of Accumulator in VHDL

## Aim
To design, simulate, synthesize and implement an Accumulator (adder with register) in VHDL on the Basys3 FPGA development board.

## Apparatus Required
- Xilinx Vivado Software
- Basys3 FPGA Development Board

## Design Description
An accumulator is a sequential digital circuit that adds input data to the previously stored result.

The design consists of:
- Clock input (clk)
- Reset input (rst)
- Enable input (en)
- 4-bit input data (A)
- 4-bit accumulated output (Y)
- Carry output (CF)

## Design Files
- `accumulator.vhd` – VHDL design code
- `accumulator_tb.vhd` – Testbench code

## Operation
- When reset is HIGH, the accumulator output is cleared.
- When enable is HIGH, the input data is added to the previous accumulated value.
- When enable is LOW, the previous value is retained.
- The carry output indicates overflow from the 4-bit addition.

## Testbench Description
The testbench generates a clock signal with a 10 ns period and applies reset, enable and input data combinations to verify the accumulator operation.

## Expected Output

| Operation | Input A | Accumulated Y |
|---|---|---|
| Reset | 0000 | 0000 |
| Addition 1 | 0101 | 0101 |
| Enable OFF | 0011 | 0101 |
| Addition 2 | 0011 | 1000 |
| Addition 3 | 1010 | 0010 |
| Reset | 0000 | 0000 |
| Addition 4 | 0100 | 0100 |

For the addition 8 + 10, the 5-bit result is 10010. Therefore, Y = 0010 and CF = 1.

## Result
The accumulator (adder with register) logic was designed, simulated, synthesized and implemented on the Basys3 FPGA development board. The observation record reports that the observed output matches the expected result.

## Conclusion
The accumulator was implemented using VHDL, and its operation was verified using a testbench.
