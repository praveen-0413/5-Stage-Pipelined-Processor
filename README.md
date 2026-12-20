# 5-Stage Pipelined Processor Design

## Overview

This project focuses on the design and development of a **5-Stage Pipelined Processor** using Verilog HDL.

The objective is to understand processor architecture, RTL design, pipelining concepts, and digital hardware implementation. The project is intended to progress from RTL development towards physical design and GDSII generation using the SKY130 Process Design Kit (PDK).

## 5-Stage Pipeline Architecture

The processor follows the conventional five-stage pipeline architecture:

1. **Instruction Fetch (IF)** – Fetches instructions from instruction memory.
2. **Instruction Decode (ID)** – Decodes instructions and reads register operands.
3. **Execute (EX)** – Performs arithmetic and logical operations.
4. **Memory Access (MEM)** – Performs memory read and write operations.
5. **Write Back (WB)** – Writes execution or memory results back to the register file.

## Technology Stack

| Component | Technology |
|---|---|
| Hardware Description Language | Verilog HDL |
| RTL Development | Visual Studio Code |
| Simulation | To be integrated |
| Synthesis | To be integrated |
| Physical Design | OpenROAD (planned) |
| PDK | SKY130 (planned) |
| Target Output | GDSII (planned) |

## Project Structure

```text
5-Stage-Pipelined-Processor/
│
├── RTL/
│   └── Verilog source files
│
├── Testbench/
│   └── Verification files
│
├── Documentation/
│   └── Project documentation
│
└── README.md
```

*The directory structure will be updated as the project develops.*

## Project Objectives

- Understand five-stage processor pipeline architecture.
- Develop RTL modules using Verilog HDL.
- Understand data hazards and control hazards.
- Explore pipeline control and instruction execution.
- Perform functional verification through simulation.
- Implement synthesis and physical design using the SKY130 technology.

## Implementation Status

- [x] Initial RTL code development
- [x] Upload existing source files to GitHub
- [ ] RTL integration
- [ ] Functional simulation and verification
- [ ] Synthesis
- [ ] Floorplanning
- [ ] Placement and routing
- [ ] Timing analysis
- [ ] GDSII generation

## Future Scope

The next phase of this project will focus on integrating and verifying the RTL design, followed by synthesis and physical implementation using the SKY130 PDK.

The ultimate goal is to complete the RTL-to-GDSII flow and understand the complete digital ASIC design process.

## Author

**Praveen Kumar**

GitHub: [@praveen-0413](https://github.com/praveen-0413)

---

*This project is currently under development. More updates will be added as implementation progresses.*
