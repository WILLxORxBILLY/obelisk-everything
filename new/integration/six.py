"""Exhaust the unsigned graph choices. Verify actual words, independently of search."""
from ast import literal_eval
from itertools import combinations, permutations
from pathlib import Path
from collections import Counter
from swapcheck import edges, D, dot, run, S, col
from listening import fired

pairs = list(combinations(range(8),2))
bit = {(i,j):1<<k for k,(i,j) in enumerate(pairs)}
bit.update({(j,i):b for (i,j),b in bit.copy().items()})
def graph_table():
    for line in Path('logs/pulses.txt').read_text().splitlines():
        index,m,t = line.split(' ',2)
        u=iter(map(int,m))
        yield index,list(zip(u,u)),literal_eval(t)

def allgraphs():
    seen = {}
    for i,T,_ in graph_table():
        orbit = {sum(bit[p[a],p[b]] for a,b in T) for p in permutations(range(8))}
        assert not orbit.intersection(seen)
        seen.update(dict.fromkeys(orbit,i))
    counts = Counter()
    for M in combinations(range(28),6):
        sig = [0]*8
        for j in M:
            for v in pairs[j]:
                sig[v] |= 1<<j
        k = sum(1<<j for j in M)
        assert (len(set(sig))==8)==(k in seen)
        counts[seen.get(k,'insertion')] += 1
    print('all six-edge sets',sum(counts.values()),'by shape',sorted(counts.items()))
    return counts

def bank(T,p):
    return [tuple(sorted((p.index(a)+1,p.index(b)+1))) for a,b in T]
def mask(x):
    y=set()
    for k,e in enumerate(edges):
        if x>>k&1:y ^= e
    return tuple(sorted(y))
lifts = {t:sorted(x for x in S if mask(x)==t) for t in combinations(range(1,9),2)}
def examples():
    for i,T,t in graph_table():
        if i=='2':
            yield i,bank(T,(0,3,1,5,6,4,2,7)),'FEGCHBGFEBCHFEFGADEFAHDGHEF','GCHFEBGBCFEHFGEFADAHEFDGH'
            continue
        if i=='271':
            yield i,bank(T,(0,3,1,4,5,6,2,7)),'FEGCHFDHEFEAAFEGBGFE','GCHFEFDHEAFEAGFEBG'
            continue
        if t[0]=='none':continue
        p,w,_=t
        U=w.replace('+','EF').replace('-','')
        V=w.replace('-','EF').replace('+','')
        yield i,bank(T,p),U,V
def test():
    counts=allgraphs()
    print('shape bank left right first column listener answers')
    for i,T,u,v in examples():
        for e in T:
            assert len(lifts[e])==2
            for x in lifts[e]:
                assert fired(u,x)[0]==fired(v,x)[0]
        gaps=[run(u,f)^run(v,f) for f in range(256)]
        f=next(1<<j for j in range(8) if gaps[1<<j])
        g=gaps[f]&-gaps[f]
        print(i,','.join(str(a)+str(b) for a,b in T),u,v,f,g,dot(g,run(u,f)),dot(g,run(v,f)))
        counts.pop(i)
    counts.pop('insertion')
    print('unresolved shapes',counts,'labelled banks',sum(counts.values()))
    assert set(counts)=={'270','11'}
if __name__=='__main__':test()
