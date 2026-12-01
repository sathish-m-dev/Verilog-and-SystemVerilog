# Experiment 15: Sequence Detector for 1011 Using Moore FSM

## Aim
To design, simulate, synthesize and implement a sequence detector for the binary sequence 1011 using a Moore model in Verilog on the Basys3 FPGA Development Board.

## Date
23.09.2026

## Apparatus Required
- Xilinx Vivado Software
- Basys3 FPGA Development Board

## Design Description
A sequence detector is a sequential circuit used to detect a particular binary pattern in a serial input stream.
In this experiment, a Moore Finite State Machine (FSM) is used to detect the binary sequence 1011.

## Input and Output Signals

| Signal | Description |
|---|---|
| clk | Clock input |
| rst | Reset input |
| en | Enable input |
| sample | Sampling enable |
| x | Serial data input |
| y | Detection output |

## State Description

| State | Description |
|---|---|
| S0 | Initial state |
| S1 | Received 1 |
| S2 | Received 10 |
| S3 | Received 101 |
| S4 | Detected 1011 |

## Modules Used
1. D Flip-Flop
2. Moore Sequence Detector FSM

## Testbench
The testbench generates clock, reset, enable and serial input signals to verify the sequence detector.

### Test Input
1011

### Expected Output
The output becomes HIGH when the complete sequence 1011 is detected.

## Simulation
The design is simulated using Xilinx Vivado Behavioral Simulation.

The following signals are observed:
- Clock
- Reset
- Enable
- Sample
- Input
- Output

## Result
The Moore sequence detector for binary sequence 1011 is designed and tested through simulation.

## Conclusion
The experiment demonstrates the implementation of a Moore finite state machine for serial sequence detection using Verilog HDL.

## Software Used
- Verilog HDL
- Xilinx Vivado

## Project Files
- sequence_detector.v
- sequence_detector_tb.v
- README.md
