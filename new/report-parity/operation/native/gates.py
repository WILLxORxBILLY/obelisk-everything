"""Verify each of the 215 additions of the kernel certificate against .obl."""
import importlib.util
from pathlib import Path
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent


def load(name, where):
    spec = importlib.util.spec_from_file_location(name, where)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


common = load("common", HERE/"../../six/native/replay.py")
common.HERE = HERE
c = load("certificate", HERE.parent/"certificate.py")


def name(m):
    return "".join(z for i,z in enumerate(c.NAMES) if m>>i&1)


def source():
    lines = ["# Two columns of the same certificate. Each input in a row has been",
             "# reached earlier or occurs in the starting pair list. See ten.py.",
             "model Gates {", "  port [A,B,C,D,E]",
             "  compare = [[0,1,1,1,1],[1,0,1,1,1],[1,1,0,1,1],[1,1,1,0,1],[1,1,1,1,0]]","}"]
    for m in c.ALL[5:]:
        a,b = name(m)
        lines.append(f"{a}{b} = produce({a},{b})")
    gates = c.derive()
    for j,k in enumerate("LR"):
        lines.append("case seed"+k+" = ["+",".join(name(r[j]) for r in c.START)+"]")
        lines.append("case out"+k+" = ["+",\n  ".join(
            f"produce({name(a[j])},{name(b[j])})" for a,b in gates)+"]")
        for i,z in enumerate(c.NAMES):
            col = "col"+k+z
            lines.append(f"read {col} = compare({z},out{k})")
            expected = [c.hit(1<<i,a[j]^b[j]) for a,b in gates]
            target = str(expected).replace(" ","")
            zeros = str([0]*len(expected)).replace(" ","")
            lines.append(f"prove force({zeros},0,other({col},{target}),0)")
    return ("\n".join(lines)+"\n").encode()


def check_values(v):
    decode = {tuple(c.hit(x,1<<i) for i in range(5)):x for x in c.ALL}
    common.check(len(decode)==15 and (0,)*5 not in decode,"unique nonzero rows")
    cols = [list(zip(*(v["col"+k+z] for z in c.NAMES),strict=True)) for k in "LR"]
    have = set(c.START)
    for (a,b),l,r in zip(c.derive(),*cols,strict=True):
        common.check(a in have and b in have,"missing operand")
        out = decode[l],decode[r]
        common.check(out not in have and out==(a[0]^b[0],a[1]^b[1]),"invalid product")
        have.add(out)
    common.check(len(have)==225,"incomplete")
    print("215 paired positive gates, decoded all ten response columns. 225 distinct joint values.")


if __name__ == "__main__":
    args = common.parser().parse_args()
    with TemporaryDirectory() as tmp:
        run = common.Replay(args,tmp)
        common.check(c.source().encode()==(HERE.parent/"Data.lean").read_bytes(),"Lean data")
        if args.record:
            (HERE/"Gates.obl").write_bytes(source())
        common.check((HERE/"Gates.obl").read_bytes()==source(),"native source")
        check_values(run.native("Gates"))
    print("PASS")
