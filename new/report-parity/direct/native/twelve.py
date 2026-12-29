"""Replay Twelve.obl and compare its rows against ordered constructions."""
import importlib.util
from collections import Counter
from itertools import permutations, product
from pathlib import Path
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location("common", HERE / "../../six/native/replay.py")
common = importlib.util.module_from_spec(spec)
spec.loader.exec_module(common)
common.HERE = HERE
check = common.check


def node(p,q):
    i,u,a = p
    j,v,b = q
    check(i!=j, "silent product")
    return i^j, u^v^int((i,j) in [(2,1),(3,2),(1,3)]), a^b^u^v


def longer(p,q):
    return node(p,node(p,node(q,p)))


def verify(v):
    check(v["qZ"]==v["qU"] and v["qB"]==v["qV"],"signed equality")
    check(v["signedDirect"]==v["signedLonger"]==[0,1],"relative signs")
    rows = []
    for u,w in product(range(2),repeat=2):
        x,y = (1,u,0),(2,w,0)
        rows.extend([(x,y),(y,x)])
    for k,(p,q) in enumerate(rows):
        check((v["p"][k],v["q"][k])==(p[1],q[1]),"seed bits")
        for name,t in [("direct",node(p,q)),("inner",node(q,p)),
                       ("middle",node(p,node(q,p))),("final",longer(p,q))]:
            check((v[name+"U"][k],v[name+"A"][k])==t[1:],(k,name))
        check((node(p,q)!=longer(p,q))==v["delta"][k],"disagreement")
    print("Seed middle bits 00,01,10,11. Disagreement in XY,YX order",v["delta"])

    states = set(product([1,2,3],range(2),range(2)))
    cells = [(p,q) for p,q in product(states,repeat=2) if p[0]!=q[0]]
    counts = Counter()
    for p,q in cells:
        seen = {p,q}
        for _ in range(3):
            seen |= {node(a,b) for a,b in product(seen,repeat=2) if a[0]!=b[0]}
        check(seen==states,"generation")
        counts[node(p,q)!=longer(p,q),node(q,p)!=longer(q,p)] += 1
    check(len(counts)==4 and set(counts.values())=={24},"failure census")
    print("Every active pair generates all 12 within depth 3. Four patterns, 24 pairs each.")

    maps = set()
    for perm in permutations([1,2,3]):
        parity = (perm[1]-perm[0])%3 != 1
        for a,b in product(range(2),repeat=2):
            tr = [a,b,a^b]
            f = {(i,u,w):(perm[i-1],u^parity,w^tr[i-1]) for i,u,w in states}
            check(set(f.values())==states,"bijection")
            check(all(f[node(p,q)]==node(f[p],f[q]) for p,q in cells),"lift")
            maps.add((f[1,0,0],f[2,1,0]))
    check(len(maps)==24 and {p for p,q in maps}==states,"symmetry")
    print("Six meaning permutations, 24 distinct lifts, transitive on states.")


def main():
    p = common.parser()
    p.description = __doc__
    args = p.parse_args()
    with TemporaryDirectory() as tmp:
        run = common.Replay(args,tmp)
        verify(run.native("Twelve"))
        data = (HERE/"TwelveRows.lean").read_bytes()
        print(f"{common.sha(data)}  TwelveRows.lean")
        run.lean("TwelveRows",data,"TwelveRows")
    print("PASS")


if __name__ == "__main__":
    main()
