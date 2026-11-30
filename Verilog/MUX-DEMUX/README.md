# Experiment 2: Multiplexer and Demultiplexer

## Aim
To design and implement an 8:1 Multiplexer and a 1:8 Demultiplexer using Verilog HDL.

## Tools Used
- Verilog HDL
- Xilinx Vivado (simulation pending)

## Part A: 8:1 Multiplexer
A multiplexer selects one input from eight input lines based on three select lines and transfers it to a single output.

### Design Specifications
- Data inputs: 8
- Select lines: 3
- Output: 1

### Files
- mux_8x1.v - MUX design
- mux_8x1_tb.v - MUX testbench

## Part B: 1:8 Demultiplexer
A demultiplexer takes one input and routes it to one of eight output lines based on three select lines.

### Design Specifications
- Data input: 1
- Select lines: 3
- Outputs: 8

### Files
- demux_1x8.v - DEMUX design
- demux_1x8_tb.v - DEMUX testbench

## Expected Results
The MUX selects the input corresponding to the select lines.

The DEMUX routes the input to the output corresponding to the select lines.

## Simulation Status
Simulation is pending. Expected outputs are based on the design logic and have not yet been verified in Vivado.

## Learning Outcomes
- Understood multiplexer operation.
- Understood demultiplexer operation.
- Learned gate-level circuit implementation using Verilog.
- Practiced writing Verilog testbenches.
