# Experiment 14: Implementation of Flip-Flops in VHDL

## Aim
To design, simulate, synthesize and implement flip-flops in VHDL on Basys3 FPGA Development Board.

## Date
16.09.2026

## Apparatus Required
- Xilinx Vivado Software
- Basys3 FPGA Development Board

## Flip-Flops Implemented
1. SR Flip-Flop
2. D Flip-Flop
3. JK Flip-Flop
4. T Flip-Flop

## 1. SR Flip-Flop

The SR flip-flop has two inputs: Set (S) and Reset (R).

| R | S | Output |
|---|---|---|
| 0 | 0 | Hold |
| 0 | 1 | Set |
| 1 | 0 | Reset |
| 1 | 1 | Invalid |

Files:
- srff.vhd
- srff_tb.vhd

## 2. D Flip-Flop

The D flip-flop transfers the input data to the output at the active clock edge.

Files:
- dff.vhd
- dff_tb.vhd

## 3. JK Flip-Flop

The JK flip-flop has two inputs, J and K.

| J | K | Operation |
|---|---|---|
| 0 | 0 | Hold |
| 0 | 1 | Reset |
| 1 | 0 | Set |
| 1 | 1 | Toggle |

Files:
- jkff.vhd
- jkff_tb.vhd

## 4. T Flip-Flop

The T flip-flop toggles its output when T is HIGH and maintains its previous state when T is LOW.

| T | Operation |
|---|---|
| 0 | Hold |
| 1 | Toggle |

Files:
- tff.vhd
- tff_tb.vhd

## Simulation

All four flip-flops are tested using individual VHDL testbenches.

The testbenches apply different input combinations and observe the output waveforms.

## Expected Results

- SR flip-flop performs Set, Reset and Hold operations.
- D flip-flop stores the input data at the rising clock edge.
- JK flip-flop performs Hold, Set, Reset and Toggle operations.
- T flip-flop performs Hold and Toggle operations.

## Result

The VHDL designs for SR, D, JK and T flip-flops are prepared and tested through simulation.

## Conclusion

The experiment demonstrates the design and simulation of different types of flip-flops using VHDL and Xilinx Vivado software.

## Tools Used
- VHDL
- Xilinx Vivado
- Basys3 FPGA Development Board
