# Greatest Common Divisor (GCD)

## Description

This program computes the Greatest Common Divisor (GCD) of two positive integers on the MiniRISC processor.

The two input values are loaded from data memory. The processor iteratively applies Euclid's subtraction-based algorithm until both values become equal.

The final GCD is stored in register R3.

---

## Input

Address 0x00 : First Integer (A)
Address 0x08 : Second Integer (B)

---

## Output

Register R3 : GCD(A, B)

---

## Processor Features Used

- Load and Store Instructions
- Integer Addition and Subtraction
- Register Transfers
- Conditional Branching
- Comparison Instructions
- Loop Control

---

## Files

program.asm         - GCD program
instruction.mem     - Machine code in hexadecimal format
instruction.coe     - Instruction ROM initialization file
data.mem            - Input data in hexadecimal format
data.coe            - Data RAM initialization file
expected_output.txt - Expected processor output