"""All connected even-degree five-role tables, using positive trees only."""
from itertools import combinations,permutations
from functools import reduce
from operator import xor
from tempfile import TemporaryDirectory
from pathlib import Path
import importlib.util

HERE = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location("five", HERE / "five.py")
five = importlib.util.module_from_spec(spec)
spec.loader.exec_module(five)
common,check = five.common,five.check
zero = (0,(1,(2,3)))
one = (0,(1,(2,(3,((1,4),(3,4))))))


def evaluate(t,xs):
    if isinstance(t,int):
        return xs[t]
    a,b = (evaluate(z,xs) for z in t)
    return a^b if five.pair(a,b) else 0


def render(t,xs):
    if isinstance(t,int):
        return five.name(xs[t])
    a,b = (render(z,xs) for z in t)
    return f"produce({a},{b})"


def relabel(r,p):
    return tuple(sum(((r[i]>>j)&1)<<k for k,j in enumerate(p)) for i in p)


def census():
    rows = five.bank()
    # A repeated three times together with B, AB is a relation.
    # Also allow B or AB to be the repeated value when slot zero is the singleton.
    reps = {five.table(xs):xs for xs in rows}
    for a,b,c in [(1,2,3),(2,1,3)]:
        for xs in permutations((a,a,a,b,c)):
            if xs[0]==1:
                reps.setdefault(five.table(xs),xs)
    allrows = set()
    for code in range(1024):
        r = [0]*5
        for k,(i,j) in enumerate(combinations(range(5),2)):
            if code>>k&1:
                r[i] |= 1<<j
                r[j] |= 1<<i
        if all(r) and all(x.bit_count()%2==0 for x in r):
            allrows.add(tuple(r))
    check(reps.keys()==allrows and len(reps)==38,"all tables")
    hit = {r:(int(bool(evaluate(zero,x))),int(bool(evaluate(one,x)))) for r,x in reps.items()}
    summary = set()
    for r,x in reps.items():
        edges = sum(t.bit_count() for t in r)//2
        bit = (5+edges)%2
        check(reduce(xor,x)==31*bit,"global")
        counts = [0,0]
        for p in permutations(range(5)):
            y = tuple(x[i] for i in p)
            z = tuple(int(bool(evaluate(t,y))) for t in (zero,one))
            check(z==hit[relabel(r,p)],"permutation")
            counts = [a+b for a,b in zip(counts,z)]
        check(counts[bit]>0 and counts[1-bit]==0,"coverage")
        summary.add((edges,*counts))
    print("Edges, successful orderings for zero, for one:",sorted(summary))
    return list(reps.values())


def source(rows):
    lines = ["# Five positions with A at slot zero. The last comparison is the root gate.",
             "model Fire {", "  port [A,B,C,D,E]",
             "  compare = [[0,1,1,1,1],[1,0,1,1,1],[1,1,0,1,1],[1,1,1,0,1],[1,1,1,1,0]]","}"]
    for a,b in combinations(five.seeds,2):
        lines.append(f"{a}{b} = produce({a},{b})")
    for j,xs in enumerate(rows):
        lines.append("case row"+str(j)+" = ["+",".join(map(five.name,xs))+"]")
    goals = {}
    for t,label in ((zero,"low"),(one,"high")):
        bits = [int(bool(evaluate(t,xs))) for xs in rows]
        goals[label] = bits
        lines.append("case "+label+"Tail = ["+",\n  ".join(render(t[1],xs) for xs in rows)+"]")
        lines.append("read "+label+" = compare(A,"+label+"Tail)")
        for b in (0,1):
            lines.append(f"prove force({str(bits).replace(' ','')},{b},{label},{b})")
    return ("\n".join(lines)+"\n").encode(),goals


if __name__=="__main__":
    args = common.parser().parse_args()
    with TemporaryDirectory() as tmp:
        run = common.Replay(args,tmp)
        data,goals = source(census())
        if args.record:
            (HERE/"Fire.obl").write_bytes(data)
        check((HERE/"Fire.obl").read_bytes()==data,"source")
        v = run.native("Fire")
        check(all(v[k]==b for k,b in goals.items()),"columns")
        data = (HERE/"FireRows.lean").read_bytes()
        print(f"{common.sha(data)}  FireRows.lean")
        run.lean("FireRows",data,"FireRows")
    print("PASS")
