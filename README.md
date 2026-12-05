# Pipelined Arithmetic Processing Unit (APU)

## Project Overview

The Pipelined Arithmetic Processing Unit (APU) is a digital hardware design developed using Verilog HDL and implemented in Xilinx Vivado.

The design performs a multiply-accumulate operation:

\[
Y = (A \times B) + C
\]

The architecture uses pipelining to divide the arithmetic computation into sequential stages, improving the potential for efficient hardware operation.

## Design Specifications

| Parameter | Specification |
|---|---|
| Project | Pipelined Arithmetic Processing Unit |
| Design Language | Verilog HDL |
| Development Tool | Xilinx Vivado 2025.2 |
| Input A | 16-bit |
| Input B | 16-bit |
| Input C | 16-bit |
| Output Y | 32-bit |
| Clock | Synchronous |
| Reset | Included |
| Handshake Signals | valid_in, valid_out |
| Target Device | XC7A12T-CSG325-1L |

## Key Features

- Pipelined arithmetic architecture.
- 16-bit input operands.
- Multiply-accumulate computation.
- 32-bit output.
- Synchronous reset.
- Input and output validity control.
- Verilog-based RTL design.
- Functional verification using a Verilog testbench.

## Pipelined Arthimetic Unit Architecture

The design accepts three input operands (A, B and C) along with a valid input signal.

The arithmetic datapath performs multiplication and addition through registered pipeline stages. The output validity signal indicates when the corresponding output data is valid.
## Architecture Diagram

![Pipelined Arithmetic Processing Unit Architecture](<img width="987" height="294" alt="APU_Architecture" src="https://github.com/user-attachments/assets/9da703ea-8571-4764-bf19-b0e73c411d1d" />
)

**Operation:**

1. Accept input operands.
2. Perform multiplication of A and B.
3. Add operand C to the multiplication result.
4. Produce the registered 32-bit output.
5. Indicate valid output using `valid_out`.

## Simulation and Verification

The design was simulated using Vivado Behavioral Simulation.

The testbench verifies the arithmetic functionality and observes the pipeline behaviour using:

- Clock
- Reset
- valid_in
- Input operands A, B and C
- Output Y
- valid_out

Behavioural simulation waveforms are included in the repository.

## Synthesis Results

The design was synthesized and implemented using Xilinx Vivado.

### FPGA Resource Utilization

| Resource | Used | Available | Utilization |
|---|---:|---:|---:|
| Flip-Flops (FF) | 19 | 16,000 | 0.12% |
| DSP | 1 | 40 | 2.50% |
| I/O | 84 | 150 | 56.00% |

### Timing Analysis

The Vivado timing report was generated for the synthesized design.

**Important:** No user-specified timing constraints were present in the project. Therefore, the reported infinite WNS does not establish that the design meets a particular clock-frequency target.

## Tools and Technologies

- Verilog HDL
- Xilinx Vivado 2025.2
- RTL Design
- Behavioral Simulation
- Logic Synthesis
- FPGA Implementation
- Timing Analysis

## Repository Structure

```text
Pipelined-Arithmetic-Processing-Unit/
│
├── RTL/
│   └── Arithmetic_pipelined_unit.v
│
├── Testbench/
│   └── Arithmetic_pipelined_unit_TB.v
│
├── Documentation/
│   ├── Pipelined_Arithmetic_Processing_Unit.pdf
│   └── Mosart_Project_Presentation_4.1.pptx
│
├── Results/
│   ├── Behavioural_Simulation_APU.jpeg
│   ├── Synthesized_Design_APU.jpeg
│   ├── Timing_Summary_APU.jpeg
│   ├── Design_Timing_Summary(S-H).jpeg
│   └── Utilization_Report_APU.jpeg
│
├── Vivado_Project/
│   └── Pipelined_Arithmetic_Unit.xpr
│
└── README.md
```

*Note: The Vivado project folder should also include the required project source files and dependencies if you want others to reopen the project.*

## Learning Outcomes

Through this project, I gained practical experience in:

- RTL design using Verilog HDL.
- Understanding pipelined datapath architecture.
- Arithmetic hardware implementation.
- Writing and running Verilog testbenches.
- Functional verification through simulation.
- FPGA synthesis and implementation.
- Analysing hardware resource utilization and timing reports.

## Author

**AKULA ASHRITH**

B.Tech – Electronics and Communication Engineering

Anurag University

---

**Project Domain:** VLSI Design | Digital Design | RTL Design | FPGA

