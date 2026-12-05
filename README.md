# 8-Bit Harvard Architecture Microprocessor

**Digital Design | Verilog HDL | 8-Bit Processor | Harvard Architecture | ALU Design | Functional Simulation**

## Project Overview

This project implements an 8-bit processor based on the Harvard architecture using Verilog HDL. The processor uses separate instruction and data memories and is organized into functional units for instruction fetching, instruction decoding, register access, arithmetic and logic operations, data-memory access, and write-back.

The design supports a custom instruction format with a 6-bit opcode and 8-bit data operands. A Verilog testbench loads a program into instruction memory, allows the processor to execute it, and displays register and data-memory contents for functional checking.

## Processor Architecture

The processor integrates the following main blocks:

- **Instruction Fetch Unit** – contains a 64-word instruction memory and a 6-bit program counter. It supports loading instructions and sequential instruction execution.
- **Instruction Decode** – extracts the opcode, destination and source register fields, and immediate values.
- **Register File** – provides 32 registers, each 8 bits wide, with two asynchronous read ports and a clocked write port.
- **Arithmetic Logic Unit (ALU)** – performs arithmetic, logical, and shift operations.
- **Data Memory** – provides 256 locations, each 8 bits wide, for load and store operations.
- **Write-Back Unit** – selects the result to be written into the destination register.

## Supported Instructions

| Instruction | Operation |
|:---|:---|
| MOV Immediate | Loads an 8-bit immediate value into a register |
| MOV Register | Copies data from one register to another |
| LOAD | Reads data from data memory into a register |
| STORE | Writes register data into data memory |
| ADD | Adds two 8-bit operands |
| SUB | Subtracts one 8-bit operand from another |
| NEG | Computes the two's-complement negation |
| MUL | Multiplies two operands using a Wallace-tree multiplier |
| DIV | Performs division and returns the quotient |
| MOD | Returns the division remainder |
| OR | Bitwise OR |
| XOR | Bitwise XOR |
| NAND | Bitwise NAND |
| NOR | Bitwise NOR |
| XNOR | Bitwise XNOR |
| NOT | Bitwise complement |
| LSHIFT | Logical left shift |
| RSHIFT | Logical right shift |

## ALU Design

The ALU combines dedicated Verilog modules for its arithmetic and shift operations:

- **Addition:** Kogge–Stone-style parallel-prefix adder (kgp.v).
- **Subtraction:** Dedicated parallel-prefix subtractor (kgp_new_sub.v).
- **Multiplication:** Wallace-tree multiplier (Wallace_tree.v).
- **Division and remainder:** Division module (main_division.v).
- **Shifting:** Separate 8-bit logical left and right shifters.

The ALU selects the required result using the instruction opcode and provides a carry output for addition and subtraction.

## Memory Organization

| Memory | Organization | Purpose |
|:---|:---|:---|
| Instruction memory | 64 × 32 bits | Stores 32-bit instructions |
| Data memory | 256 × 8 bits | Stores 8-bit data values |
| Register file | 32 × 8 bits | Holds processor operands and results |

Separate instruction and data memories implement the Harvard memory organization.

## Verification and Simulation

The project includes a Verilog testbench (processor_tb.v) that:

1. Generates the processor clock and reset.
2. Loads instructions into instruction memory.
3. Executes a sequence of arithmetic, logical, shift, and memory instructions.
4. Monitors the program counter, opcode, ALU operands, ALU result, carry, register write-back, and memory write signals.
5. Displays register-file and data-memory snapshots.
6. Generates a waveform dump named processor_tb.vcd for waveform inspection.

The test sequence includes immediate and register moves, addition, subtraction, OR, XOR, NOT, load, store, multiplication, and shift operations.

## Repository Contents

| File | Description |
|:---|:---|
| processor.v | Top-level processor integration |
| processor_tb.v | Processor testbench and simulation sequence |
| fetch_unit.v | Program counter and instruction memory |
| decode_unit.v | Instruction operand decode |
| register_file.v | 32 × 8-bit register bank |
| alu.v | Arithmetic and logic operation selection |
| data_memory.v | 256 × 8-bit data memory |
| writeback_unit.v | Register write-back selection |
| kgp.v | Kogge–Stone-style adder |
| kgp_new_sub.v | Subtractor |
| Wallace_tree.v | Wallace-tree multiplier |
| main_division.v | Division and remainder logic |
| bit8_log_leftshifter.v | 8-bit logical left shifter |
| bit8_log_rightshifter.v | 8-bit logical right shifter |
| mux2_to_1.v, mux4_to_1.v, mux_2_to_1_8bit.v | Multiplexer modules |
| full_adder.v, half_adder.v, CSA.v | Adder building blocks |
| stage.v | Supporting arithmetic stage module |

## Project Report

The processor design report is available here:

[**Harvard 8-Bit Processor Design – PDF Report**](Harvard_8_bit_processor_design%20%2810%29.pdf)

## Tools and Technologies

- **Verilog HDL** – RTL description of processor modules.
- **Digital Design** – processor datapath, control, register and memory organization.
- **HDL Simulation** – functional simulation using the included testbench.
- **Waveform Analysis** – VCD waveform generation for signal-level inspection.

## Key Learning Outcomes

- Understanding Harvard architecture and processor datapath organization.
- Designing instruction fetch, decode, register-file, ALU, memory, and write-back units.
- Developing arithmetic hardware including adders, subtractors, multipliers, and dividers.
- Implementing logical and shift operations using Verilog modules.
- Integrating modular RTL blocks into a processor.
- Creating testbenches and inspecting simulation waveforms.

## Author

**Thilak M**

B.Tech – Electronics and Communication Engineering

[GitHub Profile](https://github.com/thilakmohan)

---

*Designed and implemented using Verilog HDL.*
