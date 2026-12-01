# Experiment 11: Implementation of Adder with Multiplexer in VHDL

## Aim
To design, simulate, synthesize and implement Adder with Multiplexer in VHDL on Basys3 FPGA development board.

## Apparatus Required
- Xilinx Vivado Software
- Basys3 FPGA Development Board

## Design Description
The circuit consists of a multiplexer, an adder and a register.

The multiplexer selects either the external input data or the previously stored output. The selected data is added to another 4-bit input, and the result is stored in a register.

## Design Files
- `adder_mux.vhd` – VHDL design code
- `adder_mux_tb.vhd` – Testbench code

## Input and Output Details

| Signal | Description |
|---|---|
| clk | Clock input |
| rst_n | Active-low reset |
| en | Enable input |
| sel | Multiplexer select |
| a | 4-bit input data |
| c | 4-bit second input |
| y | 4-bit output |
| CF | Carry output |

## Operation
- When reset is LOW, the output is cleared.
- When enable is HIGH, the addition operation takes place.
- When sel is LOW, input `a` is selected.
- When sel is HIGH, the previous registered output is selected.
- The carry output indicates overflow.

## Testbench Description
The testbench generates a clock signal with a 10 ns period and applies different reset, enable, select and input combinations to verify the circuit operation.

## Expected Output

| Operation | Select | Expected Output |
|---|---|---|
| Reset | 0 | 0000 |
| Addition 1 | 0 | 0101 |
| Enable OFF | 1 | 0101 |
| Addition 2 | 1 | 1001 |
| Addition 3 | 1 | 0001 |
| Reset | — | 0000 |
| Addition 4 | 0 | 0110 |

## Result
The Adder with Multiplexer was designed, simulated, synthesized and implemented on the Basys3 FPGA development board. The observation record reports that the observed output matches the expected result.

## Conclusion
The Adder with Multiplexer circuit was implemented using VHDL and its operation was verified using a testbench.
