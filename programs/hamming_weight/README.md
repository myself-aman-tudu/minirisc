# Total Hamming Weight

## Description

This program computes the cumulative Hamming weight of an array stored in data memory.

The processor iteratively loads each element of the array, computes the number of set bits using the custom HAM instruction, and accumulates the results.

The final sum of Hamming weights is stored in register R3.

---

## Input

Address 0x18 : Element 1
Address 0x20 : Element 2
Address 0x28 : Element 3
Address 0x30 : Element 4
Address 0x38 : Element 5

---

## Output

Register R3 : Total Hamming Weight

---

## Processor Features Used

- Load and Store Instructions
- Custom HAM Instruction
- Integer Addition
- Immediate Instructions
- Conditional Branching
- Loop Control
- Memory Traversal

---

## Files

program.asm         - Total Hamming Weight program
instruction.mem     - Machine code in hexadecimal format
instruction.coe     - Instruction ROM initialization file
data.mem            - Input data in hexadecimal format
data.coe            - Data RAM initialization file
expected_output.txt - Expected processor output