# Fibonacci Sequence

## Description

This program computes the Nth Fibonacci number on the MiniRISC processor.

The value of N is loaded from data memory. The processor iteratively generates the Fibonacci sequence using register operations and loop control instructions.

The final Fibonacci number is stored in register R3.

---

## Input

Address 0x00 : N

---

## Output

Register R3 : Fibonacci(N)

---

## Processor Features Used

- Load and Store Instructions
- Integer Addition
- Register Transfers
- Conditional Branching
- Loop Control
- Immediate Instructions

---

## Files

program.asm         - Fibonacci program
instruction.mem     - Machine code in hexadecimal format
instruction.coe     - Instruction ROM initialization file
data.mem            - Input data in hexadecimal format
data.coe            - Data RAM initialization file
expected_output.txt - Expected processor output