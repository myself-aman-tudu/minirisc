import re
import sys
import os

from isa_spec import R_TYPE, I_TYPE, M_TYPE, B_TYPE, P_TYPE, REGISTERS
from coe_generator import write_coe, write_mem


def clean(line):
    line = line.split("#")[0]
    line = line.split("//")[0]
    return line.strip()


def reg(token):
    return REGISTERS[token.upper()]


def imm(token):
    return int(token, 0)


def tokenize(line):
    return [t for t in re.split(r"[,\s()]+", line) if t]


def first_pass(lines):
    labels = {}
    pc = 0

    for line in lines:
        line = clean(line)
        if not line:
            continue
        if line.endswith(":"):
            labels[line[:-1].strip()] = pc
            continue
        pc += 1

    return labels


def encode_r(funct, rs, rt, rd):
    return (0 << 26) | (rs << 21) | (rt << 16) | (rd << 11) | funct


def encode_i(opcode, rs, rt, immediate):
    return (opcode << 26) | (rs << 21) | (rt << 16) | (immediate & 0xFFFF)


def encode_b(opcode, rs, offset):
    return (opcode << 26) | (rs << 21) | (offset & 0x1FFFFF)


def encode_br(opcode, target):
    return (opcode << 26) | (target & 0x3FFFFFF)


def second_pass(lines, labels):
    machine = []
    pc = 0

    for line in lines:
        line = clean(line)
        if not line or line.endswith(":"):
            continue

        tokens = tokenize(line)
        ins = tokens[0].upper()

        if ins in R_TYPE:
            if ins in ("NOT", "INC", "DEC", "HAM"):
                rd = reg(tokens[1])
                rs = reg(tokens[2])
                word = encode_r(R_TYPE[ins], rs, 0, rd)
            else:
                rd = reg(tokens[1])
                rs = reg(tokens[2])
                rt = reg(tokens[3])
                word = encode_r(R_TYPE[ins], rs, rt, rd)

        elif ins in I_TYPE:
            rt = reg(tokens[1])
            rs = reg(tokens[2])
            value = imm(tokens[3])
            word = encode_i(I_TYPE[ins], rs, rt, value)

        elif ins in M_TYPE:
            rt = reg(tokens[1])
            offset = imm(tokens[2])
            rs = reg(tokens[3])
            word = encode_i(M_TYPE[ins], rs, rt, offset)

        elif ins == "BR":
            target = labels[tokens[1]]
            word = encode_br(B_TYPE["BR"], target)

        elif ins in ("BMI", "BPL", "BZ"):
            rs = reg(tokens[1])
            target = labels[tokens[2]]
            offset = target - pc - 1
            word = encode_b(B_TYPE[ins], rs, offset)

        elif ins in P_TYPE:
            word = P_TYPE[ins] << 26

        else:
            raise ValueError(f"Unknown instruction: {ins} at line {pc + 1}")

        machine.append(word)
        pc += 1

    return machine


def assemble(input_file):
    with open(input_file) as f:
        lines = f.readlines()

    base = os.path.splitext(input_file)[0]
    labels = first_pass(lines)
    machine = second_pass(lines, labels)

    write_mem(machine, base + ".mem")
    write_coe(machine, base + ".coe")

    print(f"Assembled {len(machine)} instructions -> {base}.mem, {base}.coe")


if __name__ == "__main__":
    if len(sys.argv) != 2:
        print("Usage: python assembler.py <program.asm>")
        sys.exit(1)
    assemble(sys.argv[1])
