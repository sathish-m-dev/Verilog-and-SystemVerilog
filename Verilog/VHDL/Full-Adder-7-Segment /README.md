# Experiment 13: Implementation of Full Adder with 7 Segment Display

## Aim
To design, simulate, synthesize and implement a Full Adder with 7 Segment Display in VHDL on Basys3 FPGA development board.

## Date
16.09.2026

## Apparatus Required
- Xilinx Vivado Software
- Basys3 FPGA Development Board

## Design Description
The design implements a 4-bit ripple-carry adder and displays its sum and carry output using a seven-segment display.
The circuit accepts two 4-bit binary inputs and one carry input.

## Input and Output Signals

| Signal | Description |
|---|---|
| clk | Clock input |
| rst | Reset input |
| a | First 4-bit input |
| b | Second 4-bit input |
| cin | Carry input |
| y_h | Seven-segment output |
| digit_en | Display digit selection |

## VHDL Design Files

| Filename | Description |
|---|---|
| top.vhd | Top-level design |
| ripple_add.vhd | Ripple-carry adder |
| decoder_7_seg.vhd | Seven-segment decoder |
| top_tb.vhd | Simulation testbench |

## Working Principle

### Ripple Carry Adder
The ripple-carry adder performs binary addition using four full-adder stages.

### Sum Output
The sum is generated using the XOR operation between the two input bits and the carry input.

### Carry Output
The carry output is propagated from one stage to the next stage.

### Seven-Segment Display
The decoder converts the binary sum and carry values into seven-segment display patterns.

## Simulation Test Cases

| Test | Input A | Input B | Cin | Expected Result |
|---|---|---|---|---|
| 1 | 0011 | 0010 | 0 | 00101 |
| 2 | 0111 | 1000 | 0 | 01111 |
| 3 | 1111 | 0000 | 1 | 10000 |

## Expected Result
The circuit should perform 4-bit binary addition and display the sum and carry values using the seven-segment display.

## Result
The full-adder design is implemented using VHDL. Functional simulation is performed using a testbench.

## Conclusion
The experiment demonstrates the implementation of a ripple-carry adder and seven-segment display interface using VHDL.
