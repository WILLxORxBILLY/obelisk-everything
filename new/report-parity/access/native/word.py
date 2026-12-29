"""Replay final-comparison words on the old K5 and certify the length minima by BFS."""
import importlib.util
from itertools import combinations
from pathlib import Path
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location("common", HERE / "../../six/native/replay.py")
common = importlib.util.module_from_spec(spec)
spec.loader.exec_module(common)
common.HERE = HERE
check = common.check

SEEDS = "ABCDE"
INPUTS = list(SEEDS) + ["".join(z) for z in combinations(SEEDS,2)]
WORDS = [
    ("triple","BXBXCBXCXC","E","ADE"),
    ("total","BXBCDXCXCBX","E","ABCDE"),
    ("single","CXCBXCXBCDXB","E","C"),
    ("short","BXCDAEXBCX","D","C"),
    ("odd","BXACBXCX","D","ACE"),
    ("allFive","BXBXCXCXDX","C","ABCDE"),
]


def mask(s):
    return sum(1<<SEEDS.index(c) for c in s)


def pair(s,t):
    return (s.bit_count()*t.bit_count()+(s&t).bit_count())%2


def walk(w,x):
    y = mask("A")
    for c in w:
        a = x if c=="X" else mask(c)
        if pair(a,y):
            y ^= a
    return y


# In this order the six-point edges correspond to the seed masks,
# followed by their ten pair sums. A turn swaps the two endpoints
# of its actor everywhere in the moving edge.
EDGES = list(combinations(range(6),2))
MASKS = list(map(mask,INPUTS))


def tables():
    def swap(i,j):
        a,b = EDGES[i]
        return EDGES.index(tuple(sorted(b if x==a else a if x==b else x for x in EDGES[j])))
    permutations = []
    for i,s in enumerate(MASKS):
        perm = bytes(swap(i,j) for j in range(15))
        for j,t in enumerate(MASKS):
            check(MASKS[perm[j]]==(s^t if pair(s,t) else t),"turn table")
        permutations.append(perm.ljust(256,b"\0"))
    labels = [bytes(pair(a,x) for x in MASKS).ljust(256,b"\0") for a in MASKS[:5]]
    goals = {bytes((c&x).bit_count()%2 for x in MASKS):c.bit_count()
             for c in range(32) if c.bit_count()%2}
    return permutations,labels,goals


def minima(reserved):
    # State: one edge number per possible input, plus the number of
    # movable seed names already introduced. All names except A (and
    # E in the reserved search) can be renamed in order of first use.
    perms,labels,goals = tables()
    probes = [4] if reserved else list(range(5))
    movable = 3 if reserved else 4
    states = [(bytes(15),0)]  # A has index 0
    seen = set(states)
    widths = []
    found = {}
    for depth in range(13):
        widths.append(len(states))
        for v,k in states:
            for p in probes:
                weight = goals.get(v.translate(labels[p]))
                if weight:
                    found.setdefault(weight,depth)
        if len(found)==3 or depth==12:
            break
        layer = []
        for v,k in states:
            # X acts differently in every row. Each old seed applies
            # one common permutation to the entire vector.
            xs = bytes(perm[t] for perm,t in zip(perms,v,strict=True))
            for a in range(int(reserved),min(k+1,movable)+1):
                step = (v.translate(perms[a]),max(k,a))
                if step not in seen:
                    seen.add(step)
                    layer.append(step)
            step = (xs,k)
            if step not in seen:
                seen.add(step)
                layer.append(step)
        states = layer
    print("Reserved A,E" if reserved else "Free choice of final seed","layer sizes",widths)
    print("Minimum lengths for 1,3,5 selected names",*[found[i] for i in (1,3,5)])
    return found


def verify(values):
    for name,w,p,cut in WORDS:
        got = [pair(mask(p),walk(w,x)) for x in MASKS]
        check(got==values[name]==[(x&mask(cut)).bit_count()%2 for x in MASKS],name)
        print(name,len(w),w,p,cut)
    for fixed,examples in [(False,WORDS[3:]),(True,WORDS[:3])]:
        opt = minima(fixed)
        for name,w,p,cut in examples:
            check(opt[len(cut)]==len(w),name)
            if fixed:
                check(p=="E" and not set(w)&set("AE"),"reserved constants")


def main():
    p = common.parser()
    p.description = __doc__
    with TemporaryDirectory() as tmp:
        run = common.Replay(p.parse_args(),tmp)
        verify(run.native("Word"))
        data = (HERE/"WordRows.lean").read_bytes()
        print(f"{common.sha(data)}  WordRows.lean")
        run.lean("WordRows",data,"WordRows")
    print("PASS")


if __name__ == "__main__":
    main()
