"""Check all 28 eight-site edges and the first six common products on the 22 roles."""
from pathlib import Path
from runpy import run_path
from tempfile import TemporaryDirectory
from itertools import product

HERE = Path(__file__).resolve().parent
r = run_path(str(HERE/"rounds.py"))
q = run_path(str(HERE.parent/"equal.py"))
common, bits = r["common"],r["bits"]
letters = "ABCDEFG"
edges,hit = q["EDGES"],q["hit"]


def token(x):
    return "".join(c for i,c in enumerate(letters,1) if (x>>i)&1)


def filling():
    bank = q["START"].copy()
    out = []
    for u,v in reversed(list(zip(q["A"],q["B"],strict=True))):
        a,b = next((a,b) for a,b in product(bank,repeat=2)
                   if hit(a[0],b[0]) and hit(a[1],b[1]) and (a[0]^b[0],a[1]^b[1])==(u,v))
        out.append((a,b))
        bank.append((u,v))
    return out


def source():
    rows = ["# Six paired products complete two uniform eight-site banks.",
            "model Counts {","  port ["+",".join(letters)+"]",
            "  compare = ["+",".join(bits(int(x!=y) for x in letters) for y in letters)+"]","}"]
    for m in edges[7:]:
        a,b = token(m)
        rows.append(f"{a}{b} = produce({a},{b})")
    rows.append("case bank = ["+",".join(map(token,edges))+"]")
    for i,x in enumerate(letters):
        rows.append(f"read r{x} = compare({x},bank)")
        rows.append(f"prove force({bits([0]*28)},0,other(r{x},{bits(hit(edges[i],y)*1 for y in edges)}),0)")
    for j,s in enumerate("LR"):
        xs = q[s]
        rows.append(f"case s{s} = ["+",".join(map(token,xs))+"]")
        rows.append(f"case fill{s} = ["+",".join(f"produce({token(a[j])},{token(b[j])})" for a,b in filling())+"]")
        for i,x in enumerate(letters):
            rows.append(f"read c{s}{x} = compare({x},fill{s})")
            ys = list(reversed(q["AB"[j]]))
            rows.append(f"prove force({bits([0]*6)},0,other(c{s}{x},{bits(hit(edges[i],y)*1 for y in ys)}),0)")
        expr = token(xs[-1])
        for x in reversed(xs[:-1]):
            expr = f"other({token(x)},{expr})"
        rows.append(f"total{s} = {expr}")
        rows.append(f"read silent{s} = compare(total{s},bank)")
        rows.append(f"prove force({bits([0]*28)},0,silent{s},0)")
    return ("\n".join(rows)+"\n").encode()


def verify(v):
    columns = list(zip(*(v["r"+x] for x in letters),strict=True))
    decode = dict(zip(columns,edges,strict=True))
    common.check(len(decode)==28 and (0,)*7 not in decode,"all edges nonzero and distinct")
    totals = []
    for s in "LR":
        more = [decode[tuple(col)] for col in zip(*(v["c"+s+x] for x in letters),strict=True)]
        bank = list(q[s])+more
        common.check(set(bank)==set(edges),"complete")
        decoded = {e:col for col,e in decode.items()}
        def meets(a,b):
            return sum(t for i,t in enumerate(decoded[b],1) if (a>>i)&1)%2
        common.check(all(meets(a,b)==hit(a,b) for a,b in product(bank,repeat=2)),"table")
        totals.append([2*q["contacts"](bank[:22+i])-i for i in range(7)])
    common.check(totals[0]==totals[1],"counts differ")
    print("28 edge signatures. Both lists silent. Six fresh paired products complete both banks.")
    print("Common ready counts",totals[0])


if __name__=="__main__":
    args = common.parser().parse_args()
    with TemporaryDirectory() as tmp:
        run = common.Replay(args,tmp)
        if args.record:
            (HERE/"Counts.obl").write_bytes(source())
        common.check((HERE/"Counts.obl").read_bytes()==source(),"native source")
        verify(run.native("Counts"))
    print("PASS")
