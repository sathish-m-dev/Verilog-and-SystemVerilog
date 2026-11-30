# Experiment 1: Implementation of Logic Gates

## Aim
To design and implement basic logic gates using Verilog HDL.

## Tools Used
- Verilog HDL
- Xilinx Vivado (simulation pending)

## Logic Gates Implemented
1. AND Gate
2. OR Gate
3. NOT Gate
4. NAND Gate
5. NOR Gate
6. XOR Gate
7. XNOR Gate

## Files
- logic_unit.v – Verilog design
- logic_unit_tb.v – Testbench

## Expected Result
All seven logic gate outputs are defined and their truth tables can be checked using the testbench.

## Simulation Status
Not yet simulated.

## Learning Outcome
Understood basic logic gate implementation using Verilog gate primitives.

## Truth Table

The following table shows the expected outputs for all seven logic gates.

| A | B | AND | OR | NOT A | NAND | NOR | XOR | XNOR |
|---|---|-----|----|-------|------|-----|-----|------|
| 0 | 0 | 0 | 0 | 1 | 1 | 1 | 0 | 1 |
| 0 | 1 | 0 | 1 | 1 | 1 | 0 | 1 | 0 |
| 1 | 0 | 0 | 1 | 0 | 1 | 0 | 1 | 0 |
| 1 | 1 | 1 | 1 | 0 | 0 | 0 | 0 | 1 |

## Simulation Status
Simulation is pending. The expected outputs are derived from the logic gate definitions.
