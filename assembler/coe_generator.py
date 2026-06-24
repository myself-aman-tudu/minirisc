def write_mem(words, filename):
    with open(filename, "w") as f:
        for word in words:
            f.write(f"{word:08X}\n")


def write_coe(words, filename):
    with open(filename, "w") as f:
        f.write("memory_initialization_radix=16;\n")
        f.write("memory_initialization_vector=\n")

        for i, word in enumerate(words):
            end = ";\n" if i == len(words) - 1 else ",\n"
            f.write(f"{word:08X}{end}")