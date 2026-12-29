"""Check the three extra probes and all two-column alternatives."""
import importlib.util
from itertools import product
from pathlib import Path
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location("common", HERE / "../../six/native/replay.py")
common = importlib.util.module_from_spec(spec)
spec.loader.exec_module(common)
common.HERE = HERE
check = common.check


def verify(v):
    columns = [8,8,8,7,2,4,6]

    def row(n,cols):
        return [(n & c).bit_count()%2 for c in cols]

    def target(cols):
        return [a*b for a,b in zip(row(3,cols),row(5,cols),strict=True)]

    for a,b in product(range(16),repeat=2):
        cols = columns[:4]+[a,b]
        check(any(row(n,cols)==target(cols) for n in [0,3,5]),"two columns")
    print("All 256 pairs of extra columns admit a common fit from zero, P, Q.")
    for i in range(4):
        columns[i] += sum((columns[j]>>i & 1)<<j for j in range(4,7))
    check(v["p"]==row(3,columns) and v["q"]==row(5,columns),"probe rows")
    check(v["f"]==target(columns)==[0,0,0,0,0,0,1],"observed product")
    rows = [row(n,columns) for n in range(128)]
    check(all(sum(r[4:])%2==0 for r in rows),"parity")
    check(v["f"] not in rows,"not XOR")
    print("All 128 masks give even parity on the new triple. The product has odd parity.")


def main():
    p = common.parser()
    p.description = __doc__
    with TemporaryDirectory() as tmp:
        run = common.Replay(p.parse_args(),tmp)
        verify(run.native("Star"))
        data = (HERE/"StarRows.lean").read_bytes()
        print(f"{common.sha(data)}  StarRows.lean")
        run.lean("StarRows",data,"StarRows")
    print("PASS")


if __name__ == "__main__":
    main()
