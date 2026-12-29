"""Generate and check the same expression on every five-role table in the stated domain."""
from functools import reduce
import importlib.util
from itertools import combinations, permutations
from operator import xor
from pathlib import Path
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location("common", HERE / "../../six/native/replay.py")
common = importlib.util.module_from_spec(spec)
spec.loader.exec_module(common)
common.HERE = HERE
check = common.check
word = [1,0,2,3,4,1,4,3,2,0,1,0,2,3,4]
seeds = "ABCDE"


def pair(x,y):
    return (x.bit_count()*y.bit_count() + (x&y).bit_count())%2


def name(x):
    return "".join(c for i,c in enumerate(seeds) if x>>i&1)


def table(xs):
    return tuple(sum(pair(x,y)<<i for i,y in enumerate(xs)) for x in xs)


def walk(r):
    v = r[0]
    for i in word:
        if v>>i&1:
            v ^= r[i]
    return v&1


def bank():
    possible = {}
    for code in range(1024):
        r = [0]*5
        for k,(i,j) in enumerate(combinations(range(5),2)):
            if code>>k&1:
                r[i] |= 1<<j
                r[j] |= 1<<i
        if all(r) and len(set(r))==5 and all(x.bit_count()%2==0 for x in r):
            possible[tuple(r)] = (5+code.bit_count())%2
    check(len(possible)==28 and sum(possible.values())==16,"tables")
    check(all(walk(r)==b for r,b in possible.items()),"word")
    cases = {}
    masks = [x for x in range(1,32) if x.bit_count()<=2]
    count = 0
    for xs in permutations(masks,5):
        total = reduce(xor,xs)
        if total not in (0,31):
            continue
        r = table(xs)
        check(possible[r] == (total==31),"relation")
        count += 1
        if xs[0]==1:
            cases.setdefault(r,xs)
    check(cases.keys()==possible.keys(),"coverage")
    print(count,"ordered distinct relations,",len(cases),"tables,",sum(possible.values()),"positive")
    return [cases[r] for r in sorted(cases)]


def source(cases):
    lines = ["# Positions 0..4. Every row starts at position zero and reads against it.",
             "# Time order "+" ".join(map(str,word)), "model Five {", "  port [A,B,C,D,E]",
             "  compare = [[0,1,1,1,1],[1,0,1,1,1],[1,1,0,1,1],[1,1,1,0,1],[1,1,1,1,0]]","}"]
    for a,b in combinations(seeds,2):
        lines.append(f"{a}{b} = produce({a},{b})")
    targets = []
    for j,xs in enumerate(cases):
        ns = list(map(name,xs))
        lines.append("case bank"+str(j)+" = ["+",".join(ns)+"]")
        y = ns[0]
        for k in word:
            y = f"turn({ns[k]},{y})"
        targets.append(y)
    bits = [int(reduce(xor,xs)==31) for xs in cases]
    lines += ["case targets = ["+",\n  ".join(targets)+"]","read result = compare(A,targets)"]
    for b in (0,1):
        lines.append(f"prove force({str(bits).replace(' ','')},{b},result,{b})")
    return ("\n".join(lines)+"\n").encode(),bits


def main():
    args = common.parser().parse_args()
    with TemporaryDirectory() as tmp:
        run = common.Replay(args,tmp)
        data,bits = source(bank())
        if args.record:
            (HERE/"Five.obl").write_bytes(data)
        check((HERE/"Five.obl").read_bytes()==data,"source")
        v = run.native("Five")
        check(v["result"]==bits,"output")
        data = (HERE/"FiveRows.lean").read_bytes()
        print(f"{common.sha(data)}  FiveRows.lean")
        run.lean("FiveRows",data,"FiveRows")
    print("PASS")


if __name__ == "__main__":
    main()
