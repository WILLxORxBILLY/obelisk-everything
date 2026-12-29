"""A shortest common history leaving precisely one free comparison bit."""
from itertools import combinations
from pathlib import Path
from runpy import run_path

HERE = Path(__file__).resolve().parent
c = run_path(str(HERE/"certificate.py"))
start, good = c["START"], c["hit"]
edges = list(combinations(range(10),2))


def row(a,b):
    return sum((((a>>i & b>>j) ^ (a>>j & b>>i)) & 1)<<k for k,(i,j) in enumerate(edges))


def table(side):
    return sum(good(start[i][side],start[j][side])<<k for k,(i,j) in enumerate(edges))


def prefix():
    pivots, seq, equations = {}, [], []
    values = start.copy()
    leaves = [1<<i for i in range(10)]
    for i,(a,b) in enumerate(values):
        for j,(x,y) in enumerate(values[:i]):
            if not (good(a,x) and good(b,y)):
                continue
            q = original = row(leaves[i],leaves[j])
            while q and q.bit_length() in pivots:
                q ^= pivots[q.bit_length()]
            if not q:
                continue
            pivots[q.bit_length()] = q
            equations.append(original)
            seq.append((i,j))
            leaves.append(leaves[i]^leaves[j])
            values.append((a^x,b^y))
    assert len(pivots)==len(seq)==len(set(seq))==44
    assert len(set(leaves))==54
    assert len(set(values))==54
    assert table(0)!=table(1)
    assert all((table(t)&q).bit_count()%2 for q in equations for t in (0,1))
    return seq, values, equations


if __name__=="__main__":
    seq, values, eqs = prefix()
    print("10 initial roles, 44 fresh positive acts, 54 distinct paired meanings")
    print("Each line appends the displayed ordered product. Hex columns are the equation and both output masks.")
    for i,((a,b),(x,y),q) in enumerate(zip(seq,values[10:],eqs,strict=True),10):
        print(f"{i:2} = [{a:2},{b:2}]  {q:012x}  {x:02x} {y:02x}")
    print("rank 44 in 45 variables, 2 solutions")
    for t in (0,1):
        m=table(t)
        print("LR"[t],f"{m:012x}","edge count",m.bit_count(),"bit",m.bit_count()%2)
    print("PASS")
