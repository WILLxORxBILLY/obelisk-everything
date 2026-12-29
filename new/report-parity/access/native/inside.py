"""Replay Inside.obl and audit access by fixed and conditional comparisons."""
import importlib.util
from functools import lru_cache
from itertools import combinations, permutations, product
from pathlib import Path
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location("common", HERE / "../../six/native/replay.py")
common = importlib.util.module_from_spec(spec)
spec.loader.exec_module(common)
common.HERE = HERE
check = common.check


def dot(a,x):
    return (a&x).bit_count()%2


def pair(a,x):
    return (a.bit_count()*x.bit_count()+dot(a,x))%2


def walk(x,actors):
    bits = []
    for a in actors:
        b = pair(a,x)
        bits.append(b)
        if b:
            x ^= a
    return tuple(bits)


def conditional(xs,actors,limit):
    """State = (current target, required initial bit) pairs on one branch."""
    @lru_cache(None)
    def works(s,k):
        if len({b for x,b in s})==1:
            return True
        if k==0:
            return False
        for a in actors:
            branches = [tuple((x^a if fired else x,b) for x,b in s if pair(a,x)==fired)
                        for fired in (0,1)]
            if all(works(branch,k-1) for branch in branches if branch):
                return True
        return False

    # For the legal actors
    # here, a constant positive answer changes every surviving target.
    # Keep these branches as well so the search also tests that option.
    return works(tuple((x,dot(4,x)) for x in xs),limit)


def verify(v):
    seeds = [1,2,4,8,16]
    xs = seeds + [x^y for x,y in combinations(seeds,2)]
    check(all(x^y in xs for x,y in product(xs,repeat=2) if pair(x,y)),"closure")
    answers = [walk(x,seeds[:4]) for x in xs]
    check(answers==list(zip(*(v["f"+str(i)] for i in range(1,5)),strict=True)),"fired bits")
    check(len(set(answers))==15,"identification")
    restored = common.rows(v,["g"+i for i in "ABCDE"])
    check(restored==xs,"initial masks")
    cuts = {c:tuple(dot(c,x) for x in xs) for c in range(32)}
    check(len(set(cuts.values()))==32 and cuts[31]==tuple(v["single"]),"cuts")
    linear = {tuple(pair(a,x) for x in xs) for a in range(32)}
    check(linear=={cuts[c] for c in cuts if not dot(c,31)},"linear criterion")
    print("All 15 masks restored by A,B,C,D. 32 cuts decoded. Exactly 16 old XOR queries.")

    def permute(p,c):
        return sum(z for i,z in enumerate(p) if c>>i&1)
    for size,expected in [(0,2),(2,8)]:
        syms = [p for p in permutations(seeds) if list(p[:size])==seeds[:size]]
        inv = [c for c in cuts if all(permute(p,c)==c for p in syms)]
        check(len(inv)==expected,"invariant cuts")
        print("Named seeds",size,"invariant cut masks",inv)
    check(v["gC"][2:4]==[1,0] and all(v[i][2]==v[i][3] for i in ["qA","qB","qE"]),"swap")

    for i,x in enumerate(xs):
        p,q = walk(x,[3,4])
        actor = {(0,0):9,(0,1):1,(1,0):None,(1,1):8}[p,q]
        b = walk(x,[3,4,actor])[-1] if actor else 0
        check((p,q,b)==(v["first"][i],v["second"][i],v["third"][i]),"branch")
        check((b ^ int(p==q==0))==dot(4,x),"conditional read")
    # Shorter fixed lists can be padded. Include every ordered triple,
    # with repetitions, from all reached actors.
    for seq in product(xs,repeat=3):
        codes = [walk(x,seq) for x in xs]
        check(len(set(zip(codes,cuts[4])))>len(set(codes)),"fixed lower bound")
    check(not conditional(xs,xs,2) and conditional(xs,xs,3),"conditional optimum")
    check(not conditional(xs,seeds,3),"seed lower bound")
    print("C coefficient alone. Fixed minimum 4. Conditional minimum 3 with reached actors, 4 with seeds.")


def main():
    p = common.parser()
    p.description = __doc__
    with TemporaryDirectory() as tmp:
        run = common.Replay(p.parse_args(),tmp)
        verify(run.native("Inside"))
        data = (HERE/"InsideRows.lean").read_bytes()
        print(f"{common.sha(data)}  InsideRows.lean")
        run.lean("InsideRows",data,"InsideRows")
    print("PASS")


if __name__ == "__main__":
    main()
