# Booth Multiplication

## Description

This program implements Booth's Multiplication Algorithm on the MiniRISC processor.

Two signed 16-bit integers are loaded from data memory and multiplied to produce a signed 32-bit product. The algorithm performs conditional addition/subtraction and arithmetic right shifts over sixteen iterations.

The final 32-bit product is stored in register R2.

---

## Input

Address 0x00 : Multiplicand (M)
Address 0x08 : Multiplier (R)

---

## Output

Register R2 : Signed 32-bit Product

---

## Processor Features Used

- Load and Store Instructions
- Integer Addition and Subtraction
- Arithmetic Right Shift
- Conditional Branching
- Register Transfers
- Loop Control
- Signed Arithmetic

---

## Files

program.asm         - Booth multiplication program
instruction.mem     - Machine code in hexadecimal format
instruction.coe     - Instruction ROM initialization file
data.mem            - Input data in hexadecimal format
data.coe            - Data RAM initialization file
expected_output.txt - Expected processor output