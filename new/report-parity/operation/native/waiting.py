"""Exact finite contact counts for upper and lower waiting-time bounds."""
from itertools import product
from pathlib import Path
from runpy import run_path
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
g = run_path(str(HERE/"gates.py"))
rank = run_path(str(HERE.parent/"rank.py"))
common, name, c = g["common"], g["name"], g["c"]
seq,bank,_ = rank["prefix"]()


def bits(values):
    return "["+",".join(map(str,values))+"]"


def source():
    lines = ["# All 15 candidate meanings against the actual 54 trees on both sides.",
             "model Waiting {","  port [A,B,C,D,E]",
             "  compare = [[0,1,1,1,1],[1,0,1,1,1],[1,1,0,1,1],[1,1,1,0,1],[1,1,1,1,0]]","}"]
    for m in c.ALL[5:]:
        u,v = name(m)
        lines.append(f"{u}{v} = produce({u},{v})")
    for s,label in enumerate("LR"):
        names = [name(x[s]) for x in c.START]
        for i,(a,b) in enumerate(seq,10):
            lines.append(f"{label}{i} = produce({names[a]},{names[b]})")
            names.append(f"{label}{i}")
        lines.append(f"case bank{label} = ["+",".join(names)+"]")
        for k,x in enumerate(c.ALL):
            key = f"test{label}{k}"
            lines.append(f"read {key} = compare({name(x)},bank{label})")
            out = bits(c.hit(x,y[s]) for y in bank)
            lines.append(f"prove force({bits([0]*54)},0,other({key},{out}),0)")
    return ("\n".join(lines)+"\n").encode()


def verify(v):
    ck = common.check
    rows = [{x:v[f"test{label}{k}"] for k,x in enumerate(c.ALL)} for label in "LR"]
    ck(len(bank)==54 and len(seq)==len(set(seq))==44,"history length")
    for i,(a,b) in enumerate(seq,10):
        ck(a<i and b<i and all(rows[s][bank[a][s]][b] for s in (0,1)),"positive prefix")
    for s,(ready,decisive,hi,active,dormant) in enumerate([
        (1530,642,33,[0,17,42],15),(1500,612,34,[2,42,44],17)
    ]):
        def only(x,y):
            return sum(a and not b for a,b in zip(rows[s][x],rows[1-s][y],strict=True))
        ck(sum(sum(rows[s][p[s]]) for p in bank)-44==ready,"ready pairs")
        ck(sum(only(p[s],p[1-s]) for p in bank)==decisive,"decisive pairs")
        ck(max(map(sum,rows[s].values()))==hi,"largest old neighbourhood")
        ck(min(only(x,y) for x,y in product(c.ALL,repeat=2))==7,"smallest decisive set")
        triangle = {bank[i][s] for i in active}
        ck(len(triangle)==3 and all(bank[i][0]==bank[i][1] for i in active),"diagonal")
        ck(all((rows[s][x][i] and (x^bank[i][s]) in triangle)
               for x in triangle for i in active if x!=bank[i][s]),"positive triangle")
        ck(not any(i in active and j in active for i,j in seq),"fresh triangle")
        ext = [sum(rows[s][x][i] for x in triangle) for i in range(54) if i not in active]
        ck(set(ext)=={0,2} and ext.count(0)==dormant,"outside interactions")
        print("LR"[s],ready,"ready,",decisive,"decisive, max degree",hi,
              "min decisive 7. Active",active,"silent",dormant,"exposed",ext.count(2))


if __name__=="__main__":
    args = common.parser().parse_args()
    with TemporaryDirectory() as tmp:
        run = common.Replay(args,tmp)
        if args.record:
            (HERE/"Waiting.obl").write_bytes(source())
        common.check((HERE/"Waiting.obl").read_bytes()==source(),"native source")
        verify(run.native("Waiting"))
    print("PASS")
