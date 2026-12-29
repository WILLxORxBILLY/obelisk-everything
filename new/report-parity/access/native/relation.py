"""Replay the two six-entry rosters on the seven-name complete start."""
import importlib.util
from functools import reduce
from operator import xor
from pathlib import Path
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location("common", HERE / "../../six/native/replay.py")
common = importlib.util.module_from_spec(spec)
spec.loader.exec_module(common)
common.HERE = HERE
check = common.check


def pair(x,y):
    return ((x&y).bit_count() + x.bit_count()*y.bit_count())%2


def verify(v):
    names = "ABCDEFG"
    seeds = [1<<i for i in range(7)]
    expected = [[int(i//3==j//3 and i!=j) for j in range(6)] for i in range(6)]
    for side,items in [("L","A B C DE DF DG"),("R","A B AB DE DF EF")]:
        masks = [sum(1<<names.index(c) for c in w) for w in items.split()]
        gram = [[pair(x,y) for y in masks] for x in masks]
        check(gram==expected==[v[side.lower()+str(i+1)] for i in range(6)],"Gram")
        c = [s>>2 & 1 for s in masks]
        check(c==v["coeff"+side],"C coefficient")
        total = reduce(xor,masks)
        check(total==(127 if side=="L" else 0),"total mask")
        check(v["silence"+side]==[pair(total,x) for x in seeds]==[0]*7,"silent")
        check([pair(s,8) for s in masks]==v["d"+side.lower()],"outside D")
        sums = [reduce(xor,(s for j,s in enumerate(masks) if k>>j&1),0) for k in range(64)]
        sizes = [len(set(sums))]
        for probes in (seeds,masks):
            sizes.append(len({tuple(pair(u,t) for t in probes) for u in sums}))
        check(sizes==([64,32,16] if side=="L" else [16,16,16]),"span sizes")
        print(side,items,"total",total,"C parity",sum(c)%2,
              "distinct masks, full rows, internal rows",*sizes)
    check(v["d"]==[1,0],"D on C and AB")
    print("Identical ordered Gram tables. D reads 1 on C and 0 on AB.")


def main():
    parser = common.parser()
    parser.description = __doc__
    with TemporaryDirectory() as tmp:
        run = common.Replay(parser.parse_args(),tmp)
        verify(run.native("Relation"))
        data = (HERE/"RelationRows.lean").read_bytes()
        print(f"{common.sha(data)}  RelationRows.lean")
        run.lean("RelationRows",data,"RelationRows")
    print("PASS")


if __name__ == "__main__":
    main()
