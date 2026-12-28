"""Schedules for case 00. Python 3.10+. Run without arguments for the census,
or with the kernel directory and obelisk-lang to replay the native evidence.
"""
from importlib.util import module_from_spec, spec_from_file_location
from itertools import combinations, permutations
from functools import lru_cache
from pathlib import Path
from tempfile import TemporaryDirectory
import sys
import json

HERE = Path(__file__).resolve().parent
MAKERS = HERE.parents[1]/"makers"/"native"
spec = spec_from_file_location("signed",HERE.parents[1]/"six"/"native"/"replay_signed.py")
signed = module_from_spec(spec)
spec.loader.exec_module(signed)
common = signed.common
common.HERE = HERE
check, mul = common.check,signed.mul
E = list(combinations(range(6),2))
volume = json.loads((MAKERS/"Volume.json").read_bytes())["payload"]["result"]["values"]
oriented = [signed.unpack(volume[f"e{i}{j}"]) for i,j in E]
bank = [(x,z,b) for b in (0,1) for x,z,_ in oriented]
check(len(set(bank))==30,"word bank")
labels = tuple(range(15))
actors = tuple(range(30))
fixed = (0,0,1,0,7,13)


def turn(w,c):
    v = mul(w,c)
    return w if v==mul(c,w) else v


# Physical actor indices always use raw signs. New observations of ascending
# edges are the 15 bits of name. Changing the names relabels rows and outputs.
def transitions(name):
    base = [(x,z,s^(name>>i&1)) for i,(x,z,s) in enumerate(oriented)]
    signed_states = base+[mul(signed.MINUS,w) for w in base]
    table = []
    for c in bank:
        row = [signed_states.index(turn(w,c)) for w in base]
        check(sorted(i%15 for i in row)==list(labels),"permutation")
        check(sum(i//15 for i in row)==4,"weight")
        table.append(row)
    return table


def simulate(table,seq):
    result = []
    for start in labels:
        x,bits = start,()
        for c in seq:
            if c is None:
                c = 4 if bits==(0,0,0) else 2 if bits==(0,1,0) else 0
            flip,x = divmod(table[c][x],15)
            bits += (flip,)
        result.append(bits)
    return result


def solve(name):
    table = transitions(name)
    def split(g,c):
        q = [table[c][i] for i in g]
        return [tuple(v%15 for v in q if v//15==b) for b in (0,1)]

    def dfs(groups,r):
        if not groups:
            return ()
        if any(len(g)>2**r for g in groups):
            return None
        # Each cell needs distinct suffixes, with at most one zero suffix
        # and at most r words of weight one. Only four flips per column.
        if sum(len(g)-1+max(0,len(g)-1-r) for g in groups)>4*r:
            return None
        for c in actors:
            tail = dfs([h for g in groups for h in split(g,c) if len(h)>1],r-1)
            if tail is not None:
                return (c,)+tail
        return None

    @lru_cache(None)
    def tree(g,r):
        if len(g)<=1:
            return ()
        if len(g)>2**r:
            return None
        for c in actors:
            a,b = split(g,c)
            if not a or not b:
                continue
            u = tree(a,r-1)
            if u is not None:
                v = tree(b,r-1)
                if v is not None:
                    return c,u,v
        return None

    seq = dfs([labels],6)
    choice = tree(labels,5)
    check(seq is not None and len(set(simulate(table,seq)))==15,("fixed",name))
    check(choice is not None,("tree",name))
    paths = set()
    for i in labels:
        node,bits = choice,()
        while node:
            bit,i = divmod(table[node[0]][i],15)
            bits += (bit,)
            node = node[1+bit]
        paths.add(bits)
    check(len(paths)==15 and max(map(len,paths))==5,("leaves",name))
    return seq


def orbit(name):
    result = set()
    for p in permutations(range(6)):
        bits = [(name>>E.index(tuple(sorted((p[i],p[j]))))&1)^(p[i]>p[j]) for i,j in E]
        # Normalize the five star edges to zero by the cut based at vertex 0.
        w = sum((bits[n]^bits[i-1]^bits[j-1])<<(n-5)
                for n,(i,j) in enumerate(E) if i)
        result.update((w,w^1023))
    return result


def census():
    unseen = set(range(1024))
    while unseen:
        x = min(unseen)
        group = orbit(x<<5)
        check(group<=unseen and x in group,"orbits")
        unseen -= group
        print(f"Name {x:03x}: {len(group)} normalized observations. Fixed {solve(x<<5)}. Adaptive depth 5.")


def witness(data):
    name = sum(s<<i for i,(_,_,s) in enumerate(oriented))
    table = transitions(name)
    for i in (0,1,2,3,4,7,10,13):
        key = f"g{i+1}" if i<5 else f"h{i}"
        check(signed.unpack(data[key])==bank[i],key)
    for seq,keys in [(fixed,"f1 f2 f3 f4 f5 f6"),((0,0,2,None,10),"f1 f2 a3 a4 a5")]:
        rows = simulate(table,seq)
        check(len(set(rows))==15,"distinct traces")
        check(rows==list(zip(*(data[key] for key in keys.split()),strict=True)),keys)
        print(seq," ".join("".join(map(str,b)) for b in rows))
    for c in (0,2,4):
        rows = simulate(table,(0,0,2,c,10))
        check([r[-2:] for r in rows]==list(zip(data[f"p{c}"],data[f"q{c}"],strict=True)),c)
    print("All fixed and conditional input columns match active word products.")
    check(sum(sorted(i.bit_count() for i in range(32))[:15])==23,"fixed lower bound")
    check(15-4>2**3,"adaptive lower bound")
    print("Five fixed turns supply 20 ones, need 23. After one adaptive split, 11 exceeds 8.")


if __name__=="__main__":
    if len(sys.argv)==1:
        witness(json.loads((HERE/"Schedule.json").read_bytes())["payload"]["result"]["values"])
        census()
    else:
        parser = common.parser()
        parser.description = __doc__
        args = parser.parse_args()
        with TemporaryDirectory() as tmp:
            run = common.Replay(args,tmp)
            (run.work/"Volume.obl").write_bytes((MAKERS/"Volume.obl").read_bytes())
            raw,_ = run.run(run.binary,"run","Volume.obl")
            check(raw==(MAKERS/"Volume.json").read_bytes(),"Volume receipt")
            witness(run.native("Schedule"))
            census()
            source = (HERE/"ScheduleRows.lean").read_bytes()
            print(common.sha(source)," ScheduleRows.lean")
            run.lean("ScheduleRows",source,"ScheduleRows")
    print("PASS")
