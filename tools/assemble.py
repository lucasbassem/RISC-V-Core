"""Small two-pass assembler for exactly the project's instruction subset.
No external dependencies. Also writes listings and Venus-compatible sources.
"""
from pathlib import Path
import re

ROOT = Path(__file__).resolve().parents[1]
ALIASES = dict(zip(
    "zero ra sp gp tp t0 t1 t2 s0 s1 a0 a1 a2 a3 a4 a5 a6 a7 s2 s3 s4 s5 s6 s7 s8 s9 s10 s11 t3 t4 t5 t6".split(),
    range(32)))
ALIASES["fp"] = 8

def reg(s):
    if s in ALIASES:
        return ALIASES[s]
    if re.fullmatch(r"x([0-9]|[12][0-9]|3[01])", s):
        return int(s[1:])
    raise ValueError(f"Bad register {s}")

def signed(n, bits):
    if not -(1 << (bits-1)) <= n < (1 << (bits-1)):
        raise ValueError(f"Immediate {n} does not fit signed {bits} bits")
    return n & ((1 << bits)-1)

def assemble(source):
    labels, lines, pc = {}, [], 0
    for raw in source.splitlines():
        text = raw.split("#")[0].strip()
        if not text:
            continue
        if ":" in text:
            label, text = text.split(":", 1)
            if label.strip() in labels:
                raise ValueError("Duplicate label")
            labels[label.strip()] = pc
            text = text.strip()
        if text:
            lines.append((pc, text))
            pc += 4
    words = []
    for pc, text in lines:
        p = re.split(r"[\s,()]+", text.strip())
        p = [v for v in p if v]
        op = p[0].lower()
        if op == "halt":
            w = 0xff
        elif op in ("add", "sub", "and", "or", "mul"):
            f3 = {"add":0, "sub":0, "and":7, "or":6, "mul":0}[op]
            f7 = {"sub":32, "mul":1}.get(op, 0)
            w = f7<<25 | reg(p[3])<<20 | reg(p[2])<<15 | f3<<12 | reg(p[1])<<7 | 0x33
        elif op in ("addi", "slli"):
            n = int(p[3], 0)
            if op == "slli" and not 0 <= n <= 31:
                raise ValueError("Invalid shift")
            w = signed(n,12)<<20 | reg(p[2])<<15 | (op=="slli")<<12 | reg(p[1])<<7 | 0x13
        elif op in ("lw", "jalr"):
            n = signed(int(p[2],0),12)
            w = n<<20 | reg(p[3])<<15 | (2 if op=="lw" else 0)<<12 | reg(p[1])<<7 | (3 if op=="lw" else 0x67)
        elif op == "sw":
            n = signed(int(p[2],0),12)
            w = (n>>5)<<25 | reg(p[1])<<20 | reg(p[3])<<15 | 2<<12 | (n&31)<<7 | 0x23
        elif op in ("beq", "bne", "jal"):
            target = p[2] if op=="jal" else p[3]
            n = labels[target]-pc if target in labels else int(target,0)
            if n % 2:
                raise ValueError("Unaligned displacement")
            if op=="jal":
                n = signed(n,21)
                w = ((n>>20)&1)<<31 | ((n>>1)&1023)<<21 | ((n>>11)&1)<<20 | ((n>>12)&255)<<12 | reg(p[1])<<7 | 0x6f
            else:
                n = signed(n,13)
                w = ((n>>12)&1)<<31 | ((n>>5)&63)<<25 | reg(p[2])<<20 | reg(p[1])<<15 | (op=="bne")<<12 | ((n>>1)&15)<<8 | ((n>>11)&1)<<7 | 0x63
        else:
            raise ValueError(f"Unsupported instruction: {text}")
        words.append(w)
    return words, lines

if __name__ == "__main__":
    for src in sorted((ROOT/"programs").glob("*.s")):
        words, lines = assemble(src.read_text())
        src.with_suffix(".hex").write_text("".join(f"{w:08x}\n" for w in words))
        src.with_suffix(".lst").write_text("".join(
            f"{pc:04x}  {w:08x}  {text}\n" for w,(pc,text) in zip(words,lines)))
        # Venus does not implement this project's custom HALT. Exit with ECALL.
        # Replacing HALT with a jump preserves the addresses of all later code.
        venus = src.read_text()
        if src.stem == "factorial":
            venus = "addi sp, x0, 1024\n" + venus
        venus = re.sub(r"(?m)^halt\s*$", "jal x0, venus_exit", venus)
        venus += "\nvenus_exit:\naddi a0, x0, 10\necall\n"
        (ROOT/"venus").mkdir(exist_ok=True)
        (ROOT/"venus"/src.name).write_text(venus)
        print(f"{src.stem}: {len(words)} instructions")
