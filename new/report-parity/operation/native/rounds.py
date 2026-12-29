"""Verify the local table used by every act in the balanced pair of histories."""
from pathlib import Path
from runpy import run_path
from tempfile import TemporaryDirectory
from collections import Counter
from itertools import product

HERE = Path(__file__).resolve().parent
g = run_path(str(HERE/"gates.py"))
b = run_path(str(HERE.parent/"balance.py"))
common, name, c = g["common"], g["name"], g["c"]
types = b["types"]


def bits(xs):
    return "["+",".join(map(str,xs))+"]"


def source():
    rows = ["# Every ordered gate of the six-site geometry, then all positive products.",
            "model Rounds {","  port [A,B,C,D,E]",
            "  compare = [[0,1,1,1,1],[1,0,1,1,1],[1,1,0,1,1],[1,1,1,0,1],[1,1,1,1,0]]","}"]
    for m in c.ALL[5:]:
        a,z = name(m)
        rows.append(f"{a}{z} = produce({a},{z})")
    rows.append("case bank = ["+",".join(name(x) for x in c.ALL)+"]")
    for i,x in enumerate(c.ALL):
        rows.append(f"read r{i} = compare({name(x)},bank)")
        expected = bits(c.hit(x,y) for y in c.ALL)
        rows.append(f"prove force({bits([0]*15)},0,other(r{i},{expected}),0)")
    rows.append("case results = ["+",\n  ".join(f"produce({name(x)},{name(y)})" for x,y in types)+"]")
    for i,x in enumerate(c.NAMES):
        rows.append(f"read out{x} = compare({x},results)")
        expected = bits(c.hit(1<<i,u^v) for u,v in types)
        rows.append(f"prove force({bits([0]*120)},0,other(out{x},{expected}),0)")
    return ("\n".join(rows)+"\n").encode()


def verify(v):
    table = {(x,y): v[f"r{i}"][j] for i,x in enumerate(c.ALL) for j,y in enumerate(c.ALL)}
    good = [p for p,d in table.items() if d]
    common.check(good==types and len(good)==120,"ordered gates")
    decode = {tuple(table[x,1<<i] for i in range(5)):x for x in c.ALL}
    common.check(len(decode)==15 and (0,)*5 not in decode,"nonzero signatures")
    outputs = zip(*(v["out"+x] for x in c.NAMES),strict=True)
    out = dict(zip(good,(decode[tuple(w)] for w in outputs),strict=True))
    common.check(all(x^y==z for (x,y),z in out.items()),"positive products")
    acts = b["epoch"]()
    common.check(len(acts)==14400 and {b["transpose"](*p) for p in acts}==
                 set(product(good,repeat=2)),"ordered type coverage")
    produced = Counter()
    seen = set(c.START)
    for a,z in acts:
        common.check(a in seen and z in seen,"operands")
        x,y = b["transpose"](a,z)
        result = out[x],out[y]
        seen.add(result)
        produced[result]+=1
    common.check(len(seen)==225 and produced==Counter({x:64 for x in seen}),"multiplicities")
    print("225 replies. All 120 positive products decoded. 14400 joint types, 64 products per joint value.")


if __name__=="__main__":
    args = common.parser().parse_args()
    with TemporaryDirectory() as tmp:
        run = common.Replay(args,tmp)
        if args.record:
            (HERE/"Rounds.obl").write_bytes(source())
        common.check((HERE/"Rounds.obl").read_bytes()==source(),"native source")
        verify(run.native("Rounds"))
    print("PASS")
