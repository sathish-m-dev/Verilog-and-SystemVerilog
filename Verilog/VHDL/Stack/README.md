# Experiment 12: Implementation of Stack in VHDL

## Aim
To design, simulate, synthesize and implement a Stack in VHDL on the Basys3 FPGA development board.

## Apparatus Required
- Xilinx Vivado Software
- Basys3 FPGA Development Board
- USB Programming Cable

## Design Description
A Stack is a memory data structure that follows the LIFO (Last In, First Out) principle.
The design supports two main operations:
1. PUSH – Inserts data into the stack.
2. POP – Removes the most recently inserted data.

The stack also indicates whether it is FULL or EMPTY.

## Design Specifications
- Data width: 4 bits
- Stack depth: 8 locations
- Storage capacity: 32 bits
- Reset: Active LOW
- Clock: 10 ns period in simulation

## VHDL Design Files

| Filename | Description |
|---|---|
| stack.vhd | Main stack design |
| sync.vhd | Input synchronizer |
| debounce.vhd | Push-button debouncer |
| edge_detect.vhd | Rising-edge detector |
| decoder.vhd | Seven-segment display decoder |
| stack_tb.vhd | Simulation testbench |

## Working Principle

### PUSH Operation
When PUSH is activated, the input data is stored in the next available stack location and the stack pointer is incremented.

### POP Operation
When POP is activated, the most recently stored data is retrieved and the stack pointer is decremented.

### FULL Condition
The FULL signal becomes HIGH when all eight memory locations are occupied.

### EMPTY Condition
The EMPTY signal becomes HIGH when no data is stored in the stack.

## Simulation
The testbench verifies:
- Reset operation
- Eight PUSH operations
- FULL status
- Eight POP operations
- EMPTY status

A shortened debounce count is used for simulation.

## Supporting Modules
- Synchronization prevents asynchronous input transitions from directly affecting the main circuit.
- Debouncing removes unwanted mechanical switch transitions.
- Edge detection generates one-clock-cycle pulses.
- The seven-segment decoder displays the retrieved data.

## Expected Result
The stack should accept data until all eight locations are occupied. It should retrieve data in reverse insertion order and indicate FULL and EMPTY conditions correctly.

## Result
The Stack was designed using VHDL. Its PUSH, POP, FULL and EMPTY operations are verified through simulation.

## Conclusion
The Stack implementation demonstrates the LIFO data storage principle using VHDL and FPGA-based digital design.
