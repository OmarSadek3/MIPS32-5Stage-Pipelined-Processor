# MIPS32 5-Stage Pipelined Processor

A 32-bit MIPS processor implemented from scratch in Verilog HDL, featuring a classic 5-stage pipelined architecture.

## Overview

This project explores pipelined processor microarchitecture through RTL design and implementation, focusing on instruction execution and datapath organization.

## Architecture

The processor follows the classic five-stage pipeline:

| Stage | Function |
|:---:|---|
| IF | Instruction Fetch |
| ID | Instruction Decode and Register Read |
| EX | Execute and Address Calculation |
| MEM | Data Memory Access |
| WB | Register Write Back |

## Features

- 32-bit MIPS datapath
- Five-stage instruction pipeline
- Modular RTL implementation
- Instruction and data memory interfaces
- Simulation-based verification

## Repository Structure

```
.
├── benchmarks/   # Benchmark programs
├── docs/         # Project documentation
├── rtl/          # Verilog RTL modules
├── tb/           # Testbenches
└── LICENSE
```

## Tools

- Verilog HDL
- RTL using Quartus Prime
- Verification using ModelSim
- Assembly using MARS

## License

This project is licensed under the MIT License.
