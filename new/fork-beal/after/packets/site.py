"""Site-receipt controls. Python 3.10+, standard library. No external data or random choices."""
import argparse
from collections import Counter
from functools import lru_cache, reduce
from itertools import combinations, chain, product
from math import comb
from operator import xor
from pathlib import Path
import json


def B(x,y):
    z = ((x&85)<<1) | ((x&170)>>1)
    return (z&y).bit_count() % 2


def turn(actor,x):
    return x ^ actor*B(x,actor)


def trial(i,b,lane,mode):
    t = i + 64*b
    g = next(1<<a for a in range(6) if B(1<<a,i))
    hit = mode == "live"
    mid = turn(g,t) if hit else t
    end = turn(g,mid) if hit else t
    tap = B(mid,end)
    claim = B(turn(g,t),t) if mode == "substitute" else tap
    tag = turn(end,g)^g
    receipt = claim*(tag ^ lane*128)
    assert end == t and tap == hit and tag == t
    assert receipt == (0 if mode=="bypass" else i+64*b+128*lane)
    return dict(site=i,private=b,lane=lane,mode=mode,pilot=g,start=t,active=mid,end=end,
                tap=tap,claim=claim,tag=tag,receipt=receipt)


def odd(stream):
    return sorted(x for x,n in Counter(stream).items() if n%2)


def moment(points,mask):
    return sum((x&mask) == mask for x in points) % 2


def masks(w,k):
    return [m for m in range(1<<w) if m.bit_count() <= k]


def rem(z,g):
    while z.bit_length()>=g.bit_length():
        z ^= g << (z.bit_length()-g.bit_length())
    return z


@lru_cache(None)
def modulus(w):
    for p in range(1<<w,2<<w):
        if all(rem(p,g) for g in range(2,2<<(w//2))):
            return p
    raise ValueError("missing field")


def project(x,u,w,d):
    if w==d:
        return x
    out = 0
    for j in reversed(range(0,d,w)):
        out = rem(reduce(xor,(out<<i for i in range(w) if (u>>i)&1),0),modulus(w))
        out ^= (x>>j) & ((1<<w)-1)
    return out


def plan(d,t,errors=None):
    assert d>0 and 0<t<=1<<d
    r = min(d,t.bit_length())
    w = next(j for j in range(r,d+1)
             if j==d or (1<<j)>(1 if errors is None else 2)*comb(t,2)*((d-1)//j)+(0 if errors is None else 2*errors))
    seeds = (1 if errors is None else 2*errors+1) if w==d else 1<<w
    base = sum(comb(w,j) for j in range(r+1))
    plus = (0 if w==d else d)*sum(comb(w,j) for j in range(r))
    return dict(d=d,t=t,r=r,w=w,seeds=seeds,base=base,lifted=plus,
                taps=seeds*(base+plus),paid_per_slot=seeds*(base+plus-1))


def acquire(stream,p):
    """Literal moment positions including 1, the parity of the number of hits."""
    d,w,r = map(p.get,("d","w","r"))
    out = []
    for u in range(p["seeds"]):
        y = [project(x,u,w,d) for x in stream]
        base = {s:moment(y,s) for s in masks(w,r)}
        lift = [{s+(1<<w):moment([v for x,v in zip(stream,y) if x>>j&1],s)
                 for s in masks(w,r-1)} for j in range(0 if d==w else d)]
        out.append((base,lift))
    assert sum(len(b)+sum(map(len,l)) for b,l in out)==p["taps"]
    return out


def decode(w,r,t,obs):
    """Extend truncated upper zeta transform. Remove unknown low-degree polynomial."""
    n = 1<<w
    assert set(obs)==set(masks(w,r))
    a = [obs.get(i,0) for i in range(n)]
    for j in range(w):
        for i in range(n):
            if not i>>j&1:
                a[i] ^= a[i+(1<<j)]
    for k in reversed(range(w-r)):
        for m in range(n):
            if m.bit_count()!=k:
                continue
            votes = [0]*(n)
            for x,z in enumerate(a):
                votes[x & ~m] ^= z
            if 2*sum(votes) > n>>k:
                for x in range(n):
                    if x&m==m:
                        a[x]^=1
    found = [i for i,z in enumerate(a) if z]
    assert len(found)<=t and all(moment(found,s)==z for s,z in obs.items())
    return found


def recover(p,panel):
    d,w,r,t = map(p.get,("d","w","r","t"))
    options = [decode(w,r,t,b) for b,_ in panel]
    u = max(range(len(panel)),key=lambda i:len(options[i]))
    ys = options[u]
    if w==d:
        return ys,options,u
    base,lifts = panel[u]
    x = {y:0 for y in ys}
    for j,up in enumerate(lifts):
        pairs = decode(w+1,r,t,base|up)
        assert sorted(v % (1<<w) for v in pairs)==ys
        for v in pairs:
            x[v % (1<<w)] |= (v>>w)<<j
    return sorted(x.values()),options,u


def sparse_trial(d,t,stream):
    p = plan(d,t)
    panel = acquire(stream,p)
    got,options,u = recover(p,panel)
    assert got == odd(stream)
    return dict(**p,stream=stream,odd_support=got,chosen=u,projected=options,
                modulus=None if p["w"]==d else modulus(p["w"]))


def robust():
    # Two addresses with exactly two collisions as polynomials (z^2 + z).
    d,t,e = 8,2,1
    p = plan(d,t,e)
    w = p['w']
    a = [0,(1<<w)+(1<<(2*w))]
    b = [3,5]
    panels = [acquire(stream,p) for stream in (a,b)]
    def one(b,lifts):
        ys = decode(w,p["r"],t,b)
        x = {y:0 for y in ys}
        for j,up in enumerate(lifts):
            pairs = decode(w+1,p["r"],t,b|up)
            if sorted(v%(1<<w) for v in pairs)!=ys:
                return ()
            for v in pairs:
                x[v%(1<<w)] |= (v>>w)<<j
        return tuple(sorted(x.values()))
    assert w==3 and p["seeds"]==8
    results = []
    for damaged in range(p["seeds"]):
        votes = [one(*panels[int(i==damaged)][i]) for i in range(p["seeds"])]
        assert votes.count(tuple(a))>p["seeds"]//2
        results.append(dict(replaced=damaged,votes=votes))
    return dict(**p,errors=e,stream=a,rival=b,checks=results)


def obstruction(r):
    a = list(range(1<<r))
    b = [x+(1<<r) for x in a]
    vals = lambda points:[moment(points,s) for s in range(2<<r)]
    x,y = vals(a),vals(b)
    assert x[:-1]==y[:-1] and x[-1]!=y[-1]
    return dict(r=r,first=a,second=b,left=x,right=y)


def run():
    cases = [trial(i,b,l,m) for i in range(1,64) for b,l in product(range(2),repeat=2)
             for m in ("live","bypass","substitute")]
    codes = {c["receipt"] for c in cases if c["mode"]!="substitute"}
    assert len(codes)==253
    paths = []
    for order in [(1,4),(4,1)]:
        trail = [10]
        for g in order+(1,20):
            assert B(g,trail[-1])==1
            trail.append(turn(g,trail[-1]))
        paths.append(trail)
    assert paths==[[10,11,15,14,26],[10,14,15,14,26]]
    print(len(cases),"turn controls,",len(codes),"receipt values including idle, paths",paths)
    checks = 0
    for d,t in [(1,1),(2,2),(3,3),(4,3),(5,2),(6,1)]:
        p = plan(d,t)
        for stream in chain.from_iterable(combinations(range(1<<d),j) for j in range(t+1)):
            assert recover(p,acquire(stream,p))[0]==list(stream)
            checks+=1
    print(checks,"exhaustive small-set recovery checks")
    examples = [sparse_trial(d,t,s) for d,t,s in [
        (8,2,[15,15]), (9,2,[15,271]), (8,3,[15,79,218]),
        (12,3,[0,16,32]), (72,2,[0,1<<71]), (16,4,[3,131,259,515]),
        (16,3,[15,15,26,79,79,90,218])]]
    assert examples[3]["chosen"]!=0
    for e in examples:
        print("d,t,r,w",*map(e.get,("d","t","r","w")),"taps",e["taps"],
              "first projection",e["projected"][0],"chosen",e["chosen"],"odd",e["odd_support"])
    corruption = robust()
    print("One replaced packet, all",len(corruption["checks"]),"positions corrected")
    bad = [obstruction(r) for r in range(6)]
    print("first sharp equal-data pairs through degree",bad[-1]["r"],"PASS")
    return dict(cases=cases,paths=paths,codes=sorted(codes),small_checks=checks,
                sparse=examples,boundary=bad,robust=corruption,
                plans=[plan(d,t) for d in [8,16,32,68,72] for t in [1,2,3,4,7,8,15,16]])


if __name__=="__main__":
    ap=argparse.ArgumentParser()
    ap.add_argument("--write",action="store_true")
    dest=Path(__file__).with_suffix(".json")
    text=json.dumps(run(),indent=2)+"\n"
    if ap.parse_args().write:
        dest.write_text(text)
    assert dest.read_text()==text
