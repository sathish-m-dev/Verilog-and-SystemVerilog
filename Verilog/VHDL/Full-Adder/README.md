# Experiment 8: Implementation of Full Adder in VHDL

## Aim
To design, simulate, synthesize and implement a Full Adder using VHDL on the Basys3 FPGA development board.

## Tools Used
- Xilinx Vivado
- VHDL
- Basys3 FPGA Development Board

## Modelling Techniques

### 1. Behavioral Modelling
Implemented using process statements and variables.

File: full_adder_behavioral.vhd

### 2. Dataflow Modelling
Implemented using concurrent signal assignments.

File: full_adder_dataflow.vhd

### 3. Gate-Level Modelling
Implemented using XOR, AND and OR logic operations.

File: full_adder_gatelevel.vhd

## Testbench
File: full_adder_tb.vhd

The testbench applies all eight possible input combinations to the Dataflow Full Adder.

## Truth Table

| A | B | Cin | Sum | Carry |
|---|---|---|---|---|
| 0 | 0 | 0 | 0 | 0 |
| 0 | 0 | 1 | 1 | 0 |
| 0 | 1 | 0 | 1 | 0 |
| 0 | 1 | 1 | 0 | 1 |
| 1 | 0 | 0 | 1 | 0 |
| 1 | 0 | 1 | 0 | 1 |
| 1 | 1 | 0 | 0 | 1 |
| 1 | 1 | 1 | 1 | 1 |

## Learning Outcomes
- Understood VHDL programming.
- Learned behavioral, dataflow and gate-level modelling.
- Implemented Full Adder logic.
- Practiced VHDL testbench development.

## Simulation Status
Pending independent verification.

## Conclusion
A Full Adder was described using three different VHDL modelling techniques.

