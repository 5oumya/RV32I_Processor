# RV32I Five-Stage Pipelined Processor with Performance Counters, Branch Prediction and Tiny SoC

## Overview

This project focuses on the design, verification, implementation and performance analysis of a 32-bit RV32I five-stage pipelined RISC-V processor using synthesizable Verilog HDL.

The processor incorporates hazard handling, hardware performance counters, branch prediction and a Tiny System-on-Chip (SoC) with memory-mapped peripherals.

## Project Objectives

- Implement the RV32I base integer instruction set.
- Develop a five-stage pipelined processor with Harvard memory architecture.
- Implement data forwarding, hazard detection, pipeline stalling and branch flushing.
- Implement hardware performance counters for cycle-accurate performance analysis.
- Compare static not-taken and 2-bit bimodal branch prediction strategies.
- Develop a Tiny SoC with UART, Timer and GPIO peripherals.
- Support execution of C and RISC-V assembly programs.
- Verify the processor against a reference RISC-V model.
- Evaluate CPI, area, maximum clock frequency and power consumption.
- Implement and validate the processor on an FPGA.

## Processor Architecture

| Specification | Description |
|---|---|
| Instruction Set | RV32I |
| Data Width | 32-bit |
| Memory Architecture | Harvard |
| Pipeline | IF, ID, EX, MEM, WB |
| Hazard Handling | Forwarding, Stalling and Flushing |
| Branch Prediction | Static Not-Taken and 2-bit Bimodal |
| System Bus | Memory-Mapped Bus |
| Peripherals | UART, Timer and GPIO |
| Hardware Description Language | Verilog HDL |

## Tools and Technologies

- Verilog HDL
- Visual Studio Code
- Icarus Verilog
- GTKWave
- RARS
- FPGA synthesis and timing analysis tools

## Verification

Individual hardware modules are verified using self-checking testbenches. Integrated processor verification will include functional simulation, waveform analysis and comparison against a reference RISC-V model.

### ALU Simulation

```bash
iverilog -o alu_sim.vvp -s alu_tb alu.v alu_tb.v
vvp alu_sim.vvp
```

## Performance Metrics

- Cycles Per Instruction (CPI)
- Total clock cycles
- Retired instructions
- Load-use stalls
- Branch flushes
- Branch mispredictions
- Branch prediction accuracy
- Hardware resource utilization
- Maximum operating frequency
- Power consumption

## Project Status

Under active development.