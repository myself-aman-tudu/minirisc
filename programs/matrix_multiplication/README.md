# Matrix Multiplication

## Description

This program computes the multiplication of two 2×2 matrices on the MiniRISC processor.

The matrices are stored in data memory. The processor performs nested-loop style computations using repeated load, multiplication, and addition operations.

The resulting matrix is stored in data memory.

---

## Input

Address 0x00 : Matrix A (2×2)
Address 0x20 : Matrix B (2×2)

---

## Output

Address 0x40 : Matrix C = A × B

---

## Processor Features Used

- Load and Store Instructions
- Integer Multiplication
- Integer Addition
- Register Transfers
- Conditional Branching
- Loop Control
- Memory Traversal

---

## Files

program.asm         - Matrix multiplication program
instruction.mem     - Machine code in hexadecimal format
instruction.coe     - Instruction ROM initialization file
data.mem            - Input data in hexadecimal format
data.coe            - Data RAM initialization file
expected_output.txt - Expected processor output