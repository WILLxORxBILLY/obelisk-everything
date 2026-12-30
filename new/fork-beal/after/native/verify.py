"""Recreate the four programs, finite exports, rank tests and prefix checks."""
import argparse
from itertools import combinations, product
from pathlib import Path
import sys
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
sys.dont_write_bytecode = True
sys.path[:0] = [str(HERE), str(HERE.parents[1]/"native")]
from cases import programs
import replay
from replay import check


def matrix(v, n, pairs):
    # Probe each selected degree-d coefficient by fixing its complement at zero.
    xs = list(product(range(2), repeat=n))
    if pairs:
        indices = list(combinations(range(n), 2))
        outputs = [v['abcd'[i] + 'abcd'[j]] for i,j in indices]
    else:
        indices = [tuple(j for j in range(n) if j != i) for i in range(n)]
        outputs = [v[f"y{i}"] for i in range(n)]
    for subset,column in zip(indices,outputs,strict=True):
        check(column == [int(all(x[i] for i in subset)) for x in xs], subset)
    rows = []
    for subset in indices:
        probe = [all(x[i] == 0 for i in range(n) if i not in subset) for x in xs]
        row = [sum(a*b for a,b in zip(probe,col,strict=True)) % 2 for col in outputs]
        rows.append(sum(b << i for i,b in enumerate(row)))
    w,d = len(indices), len(indices[0])
    check(rows == [1 << i for i in range(w)], rows)
    bound = w + d - 2
    check(bound-1+w >= n, "rank ceiling would not yet be automatic")
    print("n", n, "d",d, "coefficient rows", rows, "rank",w, "required changes",bound,
          "last impossible s+w", bound-1+w)
    return bound


def prefix(v):
    sets = {}
    for kind in ('whole','omit'):
        sets[kind] = []
        for i in range(4):
            counts = [sum(x*y for x,y in zip(v[f'{kind}{i:02b}'],v[f'word{j:02b}'],strict=True))
                      for j in range(4)]
            check(counts == ([1]*4 if kind == 'whole' else
                             [int(i != j)+int(i^1 == j) for j in range(4)]), counts)
            sets[kind].append(counts)
    for x,(a,b,c,d) in enumerate(product(range(2),repeat=4)):
        # Four unit clauses in variables A,B,C,D, then E or not E.
        assignments = [(u,vv,t) for u,vv,z,w,t in product(range(2), repeat=5)
                       if (u == a and vv == b and z == c and w == d and (t or not t))]
        check(assignments == [(a,b,0),(a,b,1)], assignments)
        for y in range(4):
            check(v[f"word{y:02b}"][x] == (2*a+b == y), ("word",x))
            check(v[f"whole{y:02b}"][x] == (2*c+d == y), ("whole",x))
            check(v[f"omit{y:02b}"][x] == (2*c+(d ^ int(a==c and b==d)) == y), ("omit",x))
    print("16 distinct formulas, two completions each. Prefix counts", sets)
    return 1


def main():
    p = argparse.ArgumentParser()
    p.add_argument("binary", type=Path)
    p.add_argument("--record", action="store_true")
    p.add_argument("--kernel", type=Path)
    args = p.parse_args()
    with TemporaryDirectory() as folder, TemporaryDirectory() as tmp:
        if not args.kernel:
            replay.kernel(folder)
            args.kernel = Path(folder)
        replay.HERE = HERE
        run = replay.Replay(args,tmp)
        for name,data in programs():
            check((HERE/(name+".obl")).read_bytes() == data, name)
            values = run.native(name)
            import json
            rows = json.loads((HERE/(name+".json")).read_bytes())["payload"]["result"]["judgments"]
            spent = sum(j["evidence"]["gates_used"] for j in rows if j["head"]=="build")
            if name == "FourWords":
                check(spent == prefix(values), name)
            else:
                check(spent == matrix(values,5 if name=="DropFive" else 4,name=="Pairwise"),name)
        for m in ("Carry","Evidence"):
            run.lean(m, (HERE/(m+".lean")).read_bytes(),m)
    print("PASS")


if __name__ == "__main__":
    main()
