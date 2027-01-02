"""Extract small sufficient obstructions using only forced records."""
from bank import *
import os,itertools as it
from collections import Counter
x=min(A)
inside=frozenset.union(*(g for g in L if x in g))
rules=[g for g in L if x not in g]
def mask(s):return sum(1<<v for v in s)
def options(g,p):
    h=g&p;e=g-inside
    for c in it.combinations(e,4-len(h)):
        if len(span(h|set(c)))==16:
            yield mask(c),mask(e)-mask(c)
def project(R):
    # Integer masks of options violating a proposed selection or deletion.
    U={}; Y={};N={};domain=0
    for i,r in enumerate(R):
        U[i]=(1<<len(r))-1
        for j,(a,b) in enumerate(r):
            domain|=a|b
            for v in rules[i]-inside:
                t=1<<v
                if a&t:Y.setdefault(t,{}).setdefault(i,0);Y[t][i]|=1<<j
                if b&t:N.setdefault(t,{}).setdefault(i,0);N[t][i]|=1<<j
    return U,Y,N
def solve(U,Y,N,kept):
    def go(R,decided):
        todo=list(R)
        while todo:
            i=todo.pop();m=R[i]
            if not m:return False
            for v in rules[i]-inside:
                t=1<<v
                if t&decided:continue
                if not m&Y[t].get(i,0):kill=Y
                elif not m&N[t].get(i,0):kill=N
                else:continue
                decided|=t
                for k,z in kill[t].items():
                    if R.get(k,0)&z:
                        R[k]&=~z;todo.append(k)
        if not R:return True
        i=min(R,key=lambda j:R[j].bit_count() if R[j].bit_count()>1 else 999)
        if R[i].bit_count()==1:return True
        for v in rules[i]-inside:
            t=1<<v
            if not t&decided:
                return any(go({k:z&~kill[t].get(k,0) for k,z in R.items()},decided|t) for kill in (Y,N))
        raise AssertionError
    return go({i:U[i] for i in kept},0)
out=[]
for seed in json.load(open('seeds.json')):
    p=set(seed)
    R=[list(options(g,p)) for g in rules]
    print('options',Counter(map(len,R)),flush=True)
    Q=project(R)
    K=set(range(len(R)))
    assert not solve(*Q,K)
    for i in sorted(K,key=lambda j:(-len(R[j]),j)):
        if not solve(*Q,K-{i}):K.remove(i)
    print('core',len(K),sorted(K),Counter(len(R[i]) for i in K),flush=True)
    out.append(sorted(K))
Path(os.environ['OUT'],'core.json').write_text(json.dumps(out)+'\n')
