# Experiment 3: Implementation of Encoder and Decoder

## Aim
To design and implement an 8:3 Encoder using Verilog HDL.

## Tools Used
- Verilog HDL
- Xilinx Vivado
- Basys3 FPGA Development Board

## Part A: 8:3 Encoder
An encoder converts one active input from eight input lines into a 3-bit binary output.

### Design Specifications
- Inputs: 8
- Outputs: 3

### Files
- encoder_8x3.v – Encoder design
- encoder_8x3_tb.v – Encoder testbench

## Part B: Decoder

The decoder section in the observation record contains a 1:8 demultiplexer implementation. This implementation is already maintained in the MUX-DEMUX experiment folder.

### Existing Reference
- ../MUX-DEMUX/demux_1x8.v

## Expected Results
The encoder generates the corresponding 3-bit binary output for each active input.

## Simulation Status
Simulation pending verification in Xilinx Vivado.

## Learning Outcomes
- Understood encoder operation.
- Learned gate-level Verilog implementation.
- Practiced writing Verilog testbenches.
- Understood binary encoding.
