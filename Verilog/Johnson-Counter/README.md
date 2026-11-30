# Experiment 6: Implementation of Johnson Counter

## Aim
To design, simulate, synthesize and implement a 4-bit Johnson Counter using Verilog HDL.

## Tools Used
- Verilog HDL
- Xilinx Vivado
- Basys3 FPGA Development Board
- USB Cable

## Introduction
A Johnson Counter is a sequential logic circuit consisting of flip-flops connected in a shift-register arrangement. The complemented output of the last flip-flop is connected to the input of the first flip-flop.

A 4-bit Johnson Counter produces 8 unique states.

## Designs Implemented

### 1. Johnson Counter Without Clock Divider
A 4-bit Johnson Counter implemented using D flip-flops with negative-edge triggering.
Files:
- johnson_counter.v
- johnson_counter_tb.v

### 2. Johnson Counter With Clock Divider
A 4-bit Johnson Counter with an additional clock divider to reduce the clock frequency.
Files:
- johnson_counter_divider.v
- johnson_counter_divider_tb.v

## Expected Output Sequence

| Clock Cycle | Q[3:0] |
|---|---|
| 0 | 0000 |
| 1 | 0001 |
| 2 | 0011 |
| 3 | 0111 |
| 4 | 1111 |
| 5 | 1110 |
| 6 | 1100 |
| 7 | 1000 |

The sequence repeats continuously.

## Learning Outcomes
- Understood the operation of Johnson Counters.
- Learned sequential circuit design using Verilog.
- Understood shift-register operation.
- Learned clock division techniques.
- Practiced writing Verilog testbenches.

## Simulation Status
Pending verification in Xilinx Vivado.

## FPGA Implementation
Hardware implementation and verification pending.

## Conclusion
A 4-bit Johnson Counter was designed using Verilog HDL, with and without a clock divider.
