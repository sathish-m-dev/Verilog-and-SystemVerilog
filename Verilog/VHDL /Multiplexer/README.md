# Experiment 9: Implementation of Multiplexer in VHDL

## Aim
To design, simulate, synthesize and implement a Multiplexer in VHDL on the Basys3 FPGA development board.

## Apparatus Required
- Xilinx Vivado Software
- Basys3 FPGA Development Board

## Design Description
A 4:1 Multiplexer is implemented using VHDL. It selects one of four input signals based on two select lines and transfers the selected input to a single output.

## Design Files

- `mux4by1.vhd` – VHDL design code
- `mux4by1_tb.vhd` – Testbench code

## Input Configuration

- Data inputs: i(3 downto 0)
- Select inputs: s(1 downto 0)
- Output: y

## Expected Output

| Select (s1 s0) | Selected Input | Output |
|---|---|---|
| 00 | i(0) | 0 |
| 01 | i(1) | 1 |
| 10 | i(2) | 0 |
| 11 | i(3) | 1 |

Input configuration: `i = "1010"`

## Testbench Description
The testbench applies the input pattern `1010` and changes the select lines through all four possible combinations.

Each select combination is maintained for 20 ns to observe the corresponding output.

## Result
The observation record reports that the multiplexer logic was designed, simulated, synthesized and implemented on the Basys3 FPGA development board. The observed output matched the expected result.

## Learning Outcomes
- Understood the operation of a 4:1 Multiplexer.
- Learned VHDL design implementation.
- Practiced writing VHDL testbenches.
- Understood input selection using select lines.
- Learned FPGA simulation and implementation procedures.

## Conclusion
A 4:1 Multiplexer was designed using VHDL, and its operation was verified using a testbench.
