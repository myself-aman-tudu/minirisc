<div align="center">

# MiniRISC-SoC

### A Custom 32-Bit Educational System-on-Chip for Exploring Processor Architecture and Algorithmic Computing

[Verilog HDL] • [Custom ISA] • [Memory Subsystem] • [Assembler] • [FPGA-Oriented Design] • [Algorithmic Workloads]

---

*"A computer is not a collection of modules. It is an orchestration of computation, memory, control and communication. This project attempts to build that orchestration from first principles."*

</div>

---

# What is a System-on-Chip?

A **System-on-Chip (SoC)** is an entire computing system integrated onto a single chip. Modern devices such as smartphones, microcontrollers, AI accelerators, network processors, and embedded systems are all built around the idea of an SoC.

A typical SoC contains:

```text
Processor Core
      │
      ├── Instruction Decoder
      ├── Arithmetic Logic Unit
      ├── Register File
      ├── Control Unit
      │
Memory System
      │
      ├── Instruction Memory
      └── Data Memory
      │
Peripherals
      │
      ├── GPIO
      ├── Timers
      ├── Displays
      └── Communication Interfaces
```

At its core, an SoC answers a simple question:

> How do instructions stored in memory become meaningful computations?

MiniRISC-SoC was built to explore exactly this question.

---

# Project Vision

MiniRISC-SoC is a custom 32-bit educational processor platform that demonstrates how programmable computer systems are designed from first principles.

Rather than focusing on isolated hardware modules, the project focuses on the complete execution pipeline of a computing system:

```text
Instruction
      ↓
Decode
      ↓
Control Signal Generation
      ↓
Operand Fetch
      ↓
Execution
      ↓
Memory Access
      ↓
Write Back
      ↓
Program Completion
```

The objective is to understand not merely how individual components work, but how those components cooperate to execute real programs.

---

# Architecture Overview

```text
                   +------------------+
                   | Program Counter  |
                   +------------------+
                             |
                             v
                   +------------------+
                   | Instruction ROM  |
                   +------------------+
                             |
                             v
                   +------------------+
                   | Instruction      |
                   | Decoder          |
                   +------------------+
                             |
                             v
                   +------------------+
                   | Control Unit     |
                   +------------------+
                       |         |
                       |         |
                       v         v
              +------------------------+
              |     Register File      |
              +------------------------+
                             |
                             v
              +------------------------+
              |          ALU           |
              +------------------------+
                             |
                             v
              +------------------------+
              |       Data Memory      |
              +------------------------+
```

---

# Core Ideas Explored

## Custom Instruction Set Architecture (ISA)

The processor implements a custom instruction set supporting:

* Arithmetic operations
* Logical operations
* Immediate instructions
* Memory instructions
* Branch instructions
* Custom instructions

The ISA serves as the contract between software and hardware and demonstrates how programs interact with processor resources.

---

## Datapath Design

The datapath models the movement of information through the processor:

```text
Registers
      ↓
ALU
      ↓
Memory
      ↓
Registers
```

Understanding the datapath provides insight into how processors transform instructions into computation.

---

## Hardwired Control Logic

The control unit generates signals responsible for coordinating all processor components:

* Register reads and writes
* ALU operation selection
* Memory access control
* Branch handling
* Program sequencing

The project demonstrates how control logic converts instruction semantics into hardware behaviour.

---

## Memory Subsystem

The processor separates:

* Instruction Memory (ROM)
* Data Memory (RAM)

This organization illustrates fundamental principles of:

* Program storage
* Data manipulation
* Address generation
* Memory access mechanisms

---

# From Hardware Components to Computation

The processor is capable of executing complete programs rather than merely evaluating individual instructions.

The project demonstrates how algorithmic workloads can be represented as instruction sequences and executed entirely by the processor.

---

# Demonstration Workloads

## Booth's Multiplication

Demonstrates:

* Signed arithmetic
* Arithmetic shifts
* Conditional execution
* Register transfers
* Iterative computation

Illustrates how multiplication can be implemented using elementary processor operations.

---

## Total Hamming Weight

Demonstrates:

* Custom instructions
* Bit-level computation
* Memory traversal
* Loop execution
* Accumulation patterns

Illustrates how domain-specific instructions can significantly simplify algorithm implementation.

---

## Fibonacci Sequence

Demonstrates:

* Register dependencies
* Iterative computation
* Control flow
* Loop termination conditions

Illustrates how state evolves throughout program execution.

---

## Greatest Common Divisor (GCD)

Demonstrates:

* Comparison operations
* Conditional branching
* Arithmetic reduction
* Program loops

Illustrates how control flow enables algorithmic decision making.

---

## Matrix Multiplication

Demonstrates:

* Multi-stage computation
* Memory organization
* Nested iterations
* Arithmetic composition

Illustrates how complex computational workloads emerge from simple processor instructions.

---

# What This Project Attempts to Teach

This project is fundamentally an exercise in answering the following questions:

* How does a processor execute instructions?
* How does memory participate in computation?
* How are arithmetic operations implemented in hardware?
* How does control flow change program behaviour?
* How do simple instructions combine to solve complex problems?
* How can custom instructions accelerate specific workloads?
* How can an instruction set evolve into an extensible computing platform?

---

# Why This Project Exists

Modern processors contain billions of transistors and decades of engineering knowledge.

MiniRISC-SoC intentionally scales the problem down to a size where the complete system can be understood, modified, and extended.

The project is designed as a foundation for exploring:

* Pipelined processors
* Memory-mapped I/O
* Interrupt handling
* Cache hierarchies
* Custom ISA extensions
* Domain-specific accelerators
* Embedded system design
* FPGA-based computing systems

---

# Philosophy

```text
Logic Gates
      ↓
Arithmetic Units
      ↓
Datapath
      ↓
Control Logic
      ↓
Instruction Set
      ↓
Processor
      ↓
System-on-Chip
      ↓
Programmable Computing Platform
```

MiniRISC-SoC follows this progression and serves as a compact environment for understanding how modern computing systems emerge from fundamental architectural principles.
