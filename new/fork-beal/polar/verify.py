"""Exhaust finite panels and check matching matrices by two routes."""
import argparse
from collections import Counter
from functools import reduce
from itertools import combinations
from operator import xor
from pathlib import Path
import sys
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
sys.dont_write_bytecode = True
sys.path.insert(0, str(HERE.parent / "native"))
import replay  # existing dictionary verifier, including negative controls
from replay import check


def paired(t, reps):
    return [c for j in reps for c in (j, j ^ ((1 << t) - 1))]


def full(t):
    return paired(t, range(1, 1 << (t - 1)))


SMALL = paired(4, [1, 2, 4, 8])
CUBIC = [1, 18, 2, 17, 4, 24, 8, 20]
BALANCED = [c + (32 if i in (0,2) else 0) for i,c in enumerate(CUBIC)]
CASES = {"Six": full(3), "Eight": SMALL, "Split": CUBIC, "Balanced": BALANCED}


def projected(x, cols):
    return reduce(xor, (c for i,c in enumerate(cols) if x >> i & 1), 0)


def word(x, cols):
    u = projected(x, cols)
    if cols in (CUBIC,BALANCED):
        q = int((u & 3) == 3) ^ int((u & 12) == 12) ^ (u >> 5)
        return 2*q + (u >> 4 & 1)
    else:
        low = (1 << (max(cols).bit_length()-1)) - 1
        q = int((u & low) == low)
    return 2*q + (u >> (max(cols).bit_length()-1))


def rank(rows):
    """GF(2) row reduction on integer bitsets."""
    pivots = {}
    for row in rows:
        while row and row.bit_length() in pivots:
            row ^= pivots[row.bit_length()]
        if row:
            pivots[row.bit_length()] = row
    return len(pivots)


def moments(records, n, r):
    """XOR all cases at r carrying ones on the chosen complemented targets."""
    universe = (1 << n) - 1
    out = [0] * n
    for i,j in combinations(range(n), 2):
        mask = universe ^ (1 << i) ^ (1 << j)
        odd = sum(1 for x,a in records.items() if a == r and (~x & mask) == mask) % 2
        out[i] |= odd << j
        out[j] |= odd << i
    return out


def corners(records, n, r):
    def f(x):
        return int(records[x] == r)
    return [sum((f(0) ^ f(1 << i) ^ f(1 << j) ^ f((1 << i) ^ (1 << j))) << j
                for j in range(n)) for i in range(n)]


def degree(table):
    """Boolean ANF by in-place subset inversion."""
    a = list(table)
    for k in range((len(a)-1).bit_length()):
        for x in range(len(a)):
            if x >> k & 1:
                a[x] ^= a[x ^ (1 << k)]
    return max((x.bit_count() for x,u in enumerate(a) if u), default=-1)


def check_table(name, cols):
    n = len(cols)
    records = {x:word(x,cols) for x in range(1 << n)}
    stats = []
    for r in range(4):
        rows = moments(records,n,r)
        check(rows == corners(records,n,r), (name,r,"corner disagreement"))
        d = degree([int(a == r) for a in records.values()])
        stats.append((Counter(records.values())[r],d,rank(rows)))
        if r == 3:
            if cols != BALANCED:
                check(rows == [1 << (i ^ 1) for i in range(n)], (name,rows))
            check(rank(rows) == n, (name,"rank"))
            check(d == (3 if cols in (CUBIC,BALANCED) else max(cols).bit_length()),(name,d))
    print(name, "n", n, "columns", cols)
    print("  (mass, indicator degree, rank) for 00 01 10 11", stats)
    if cols == BALANCED:
        check(stats == [(64,3,8)]*4, stats)
        cheap = {}
        for x in range(1 << n):
            u = projected(x,[1,10,2,9,3,8,4,4])
            cheap[x] = 2*(int((u & 3)==3) ^ (u >> 2 & 1)) + (u >> 3 & 1)
        for r in range(4):
            row = moments(cheap,n,r)
            check(row == corners(cheap,n,r) and rank(row) == 6, row)
            check(Counter(cheap.values())[r] == 64 and
                  degree([int(a == r) for a in cheap.values()]) == 3, r)
        for table in (cheap, records):
            check(all(table[x] != 3 for x in domain(n) if x.bit_count() < 2),
                  "unexpected hit at the origin or a singleton")
        # An input permutation moves either entry of the cheap example to any pair.
        check({cheap[3] == 3, cheap[5] == 3} == {True, False}, "two entry values")
        print("  one-gate comparison (mass, indicator degree, rank) = (64,3,6) at each record")
    else:
        print("  11 matched pairs", [(i,i+1) for i in range(0,n,2)])


def domain(n):
    if n <= 6:
        return list(range(1 << n))
    return [0] + [1 << i for i in range(n)] + [(1 << i) | (1 << j)
                                                for i,j in combinations(range(n),2)]


def last_reading(cols):
    # For the balanced panel l5 contributes to q; l4 remains the second output.
    return "l4" if cols in (CUBIC,BALANCED) else f"l{max(cols).bit_length()-1}"


def source(name, cols):
    n = len(cols)
    t = max(cols).bit_length()
    cases = domain(n)
    def vec(values):
        return "[" + ",".join(str(v) for v in values) + "]"
    def parity(terms):
        return reduce(lambda a,b:f"other({a},{b})", terms)
    rows = [f"# {name} uses raw integer masks as case labels. x0 is the low bit.",
            "model " + name + " { case " + vec(f"p{x}" for x in cases) + " }"]
    def read(key, expr):
        rows.append(f"read {key} = {expr}")
    read("one", vec(1 for _ in cases))
    inputs = [f"x{i}" for i in range(n)]
    for i,key in enumerate(inputs):
        read(key,vec(x >> i & 1 for x in cases))
        read(f"y{i}", f"other(one,{key})")
    for j in range(t):
        read(f"l{j}",parity(f"x{i}" for i,c in enumerate(cols) if c >> j & 1))
        rows.append(f"prove build({vec(inputs)},[l{j}],0)")
    def product(key,a,b):
        read(key,f"change({a},{b})")
        rows.append(f"prove build([{a},{b}],[{key}],1)")
    if cols in (CUBIC,BALANCED):
        product("g","l0","l1")
        product("h","l2","l3")
        if cols == BALANCED:
            read("q","other(other(g,h),l5)")
            rows.append("prove build([g,h,l5],[q],0)")
        else:
            read("q","other(g,h)")
            rows.append("prove build([g,h],[q],0)")
    elif t == 4:
        product("g","l0","l1")
        product("q","g","l2")
    else:
        product("q","l0","l1")
    rows.append("# hit is an external test of record 11. Its AND is outside the panel.")
    product("hit","q",last_reading(cols))
    if n == 8:
        hits = {6,9,33,36,48,129,132,192} if cols == BALANCED else {3,12,48,192}
        read("matches",vec(int(x in hits) for x in cases))
        rows += ["prove force(hit,1,matches,1)","prove force(matches,1,hit,1)"]
    return ("\n".join(rows)+"\n").encode()


def check_native(name,cols,v):
    n = len(cols)
    t = max(cols).bit_length()
    seen = {}
    for k,x in enumerate(domain(n)):
        for i in range(n):
            check(v[f"x{i}"][k] == (x >> i & 1) == 1-v[f"y{i}"][k], (name,x,i))
        u = sum(v[f"l{j}"][k] << j for j in range(t))
        check(u == projected(x,cols), (name,x,u))
        seen[x] = 2*v["q"][k] + v[last_reading(cols)][k]
        check(seen[x] == word(x,cols) and v["hit"][k] == int(seen[x]==3), (name,x))
    rows = moments(seen,n,3)
    check(rows == corners(seen,n,3) and rank(rows)==n, (name,rows))
    if cols != BALANCED:
        check(rows == [1 << (i^1) for i in range(n)], (name,rows))
    print(name, "native cases",len(seen),"11 rows as masks", rows, "rank",rank(rows))


def one_gate():
    # Each coordinate has one of 16 columns (A,B,D,E), and f = (AB + D) E.
    def h(u):
        return (int((u & 3)==3) ^ (u >> 2 & 1)) * (u >> 3 & 1)
    counts = Counter()
    for c in range(16):
        rows = [sum((h(c)^h(c^i)^h(c^j)^h(c^i^j)) << j for j in range(16))
                for i in range(16)]
        counts[rank(rows)] += 1
    check(counts == {6:16}, counts)
    print("One-gate 16-column universal tables. Rank counts", sorted(counts.items()))


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("binary", type=Path, nargs="?")
    parser.add_argument("--kernel", type=Path, help="reuse a compiled Lean dictionary")
    parser.add_argument("--record", action="store_true", help="refresh checked-in evidence")
    args = parser.parse_args()
    one_gate()
    for t in (2,3,4):
        check_table(f"Full{t}",full(t))
    for name in ("Eight","Split","Balanced"):
        check_table(name,CASES[name])
    for name,cols in CASES.items():
        data = source(name,cols)
        path = HERE/(name+".obl")
        if args.record:
            path.write_bytes(data)
        else:
            check(data == path.read_bytes(),name)
    if args.binary:
        with TemporaryDirectory() as folder, TemporaryDirectory() as tmp:
            if not args.kernel:
                replay.kernel(folder)
                args.kernel = Path(folder)
            # Read the dictionary manifest from native/, then isolate all evidence here.
            replay.HERE = HERE
            run = replay.Replay(args,tmp)
            for name,cols in CASES.items():
                check_native(name,cols,run.native(name))
            run.lean("Match", (HERE/"Match.lean").read_bytes(),"Match")
    print("PASS")


if __name__ == "__main__":
    main()
