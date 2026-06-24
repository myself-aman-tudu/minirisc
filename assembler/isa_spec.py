R_TYPE = {
    "ADD": 0x00,
    "SUB": 0x01,
    "AND": 0x02,
    "OR": 0x03,
    "XOR": 0x04,
    "NOR": 0x05,
    "NOT": 0x06,
    "SLA": 0x07,
    "SRL": 0x08,
    "SRA": 0x09,
    "INC": 0x0A,
    "DEC": 0x0B,
    "SLT": 0x0C,
    "SGT": 0x0D,
    "HAM": 0x0E
}

I_TYPE = {
    "ADDI": 0x01,
    "SUBI": 0x02,
    "ANDI": 0x03,
    "ORI": 0x04,
    "XORI": 0x05,
    "NORI": 0x06,
    "SLTI": 0x07,
    "SGTI": 0x08,
    "SLAI": 0x09,
    "SRLI": 0x0A,
    "SRAI": 0x0B,
    "LUI": 0x0C
}

M_TYPE = {
    "LD": 0x0D,
    "ST": 0x0E
}

B_TYPE = {
    "BR": 0x0F,
    "BMI": 0x10,
    "BPL": 0x11,
    "BZ": 0x12
}

P_TYPE = {
    "NOP": 0x15,
    "HALT": 0x16
}

REGISTERS = {
    f"R{i}": i for i in range(32)
}