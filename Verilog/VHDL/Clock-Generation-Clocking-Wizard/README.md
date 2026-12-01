# Experiment 17: Implementation of Clock Generation Using Clocking Wizard IP

**Date:** 07.10.2026

## Aim
To design, simulate, synthesize and implement a sequential counter using Clocking Wizard IP in Verilog on the Basys3 FPGA Development Board.

## Apparatus Required
- Xilinx Vivado Software
- Basys3 FPGA Development Board

## Introduction
Clocking Wizard is an IP available in Xilinx Vivado used to generate multiple clock signals from a single input clock.
It allows the generation of different output clock frequencies according to the design requirements.

## Design Description
In this experiment, Clocking Wizard IP is used to generate three different clock signals.
The generated clock signals are connected to three individual counter modules. Each counter operates using its respective clock signal.

## Input and Output Signals

| Signal | Description |
|---|---|
| clk | Input clock |
| rst | Reset input |
| en | Enable input |
| clk1 | First generated clock |
| clk2 | Second generated clock |
| clk3 | Third generated clock |
| Q1 | First counter output |
| Q2 | Second counter output |
| Q3 | Third counter output |

## Modules Used

1. `counter_top` – Main design module.
2. `count_13570246` – Supporting counter module.
3. `clk_wiz_0` – Clocking Wizard IP generated using Vivado.
4. `count_13570246_tb` – Testbench module.

## Working Principle

1. The input clock is supplied to the Clocking Wizard IP.
2. Clocking Wizard generates three clock output signals.
3. Each generated clock is connected to an individual counter.
4. Reset initializes the counter outputs.
5. Enable controls the counting operation.
6. The counter outputs are observed independently.

## Clocking Wizard Configuration

- IP Name: Clocking Wizard
- IP Instance: `clk_wiz_0`
- Number of Output Clocks: 3
- Input Clock: As configured in Vivado
- Output Frequencies: As configured in Vivado

## Simulation

The design is simulated using Xilinx Vivado Behavioral Simulation.

The input clock, reset and enable signals are applied through the testbench, and the three counter outputs are observed.

## Synthesis and Implementation

The design is synthesized and implemented using Xilinx Vivado for the Basys3 FPGA Development Board.

## Result

The clock generation design using Clocking Wizard IP is implemented using Verilog HDL and its operation is verified through simulation.

## Conclusion

Thus, clock generation using Clocking Wizard IP and multiple counter modules is implemented using Verilog HDL.

## Software Used

- Verilog HDL
- Xilinx Vivado

## Project Files

- `counter_top.v` – Main design code
- `count_13570246.v` – Counter supporting module
- `count_13570246_tb.v` – Testbench
- `README.md` – Experiment documentation
- `clk_wiz_0` – Generated Vivado IP
