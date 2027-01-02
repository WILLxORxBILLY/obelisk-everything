"""Reconstruct the cut counts independently with Python integers and no visibility pruning."""
from world import *
from itertools import accumulate
from functools import reduce
from operator import or_
from fractions import Fraction as Q
from collections import defaultdict
d=Path('evidence')
charts=[start];idx={start:0};edges=[]
for frame in charts:
    t=[]
    for nxt in moves(frame):
        if nxt not in idx:idx[nxt]=len(charts);charts.append(nxt)
        t.append(idx[nxt])
    edges.append(t)
assert len(idx)==12096
vision=[reduce(or_,(hits[x] for x in frame)) for frame in charts]
assert {v.bit_count() for v in vision}=={150}
assert all(sum(x in s for x in start) in (0,2) for s in L)
words=defaultdict(list)
for a in range(len(charts)):
    for b in edges[a]:
        for c in edges[b]:
            s=allS^(vision[a]|vision[b]|vision[c])
            assert s
            for e in edges[c]:
                if not s&~vision[e]:words[a].append((a,b,c,e))
assert list(words)==[int(x) for x in (D/'possible.ids').read_text().split()]
sums=[l.split() for l in (d/'final.cost').read_text().splitlines()]
g,scale,cold=map(Q,sums[0]);price={int(i):Q(int(x),int(scale)) for i,x in sums[1:]}
assert len(price)==89 and sum(len(words[a]) for a in price)==268
z=json.loads((d/'verified.json').read_text())
opt=json.loads((d/'study.json').read_text())
assert max(price.values())-min(price.values())<1
for a,p in price.items():
    counts=z['counts'][str(a)];joint=z['joint'][str(a)]
    assert sum(t*n for b,t,n in joint)+sum(n*q for n,q in zip(counts,price.values()))==270*(g+p)
    assert max(t+b for b,t,n in joint)==24
    if a not in (73,387,759,2062):continue
    total=0
    for w in words[a]:
        blind=allS^reduce(or_,(vision[i] for i in w[:-1]))
        lim=8 if blind.bit_count()==48 else 9
        masks={allS:0}
        union=set().union(*(charts[i] for i in w[:-1]))
        for x in sorted(union,reverse=True):
            new=masks.copy()
            for s,k in masks.items():
                if k+1>=lim:continue
                y=s&~hits[x]
                if new.get(y,lim)>k+1:new[y]=k+1
            masks=new
        total+=1+sum(not s&~vision[w[-1]] for s in masks)
    print(a,'word and residual count',total)
    assert any(l.startswith(f'{a} choices {total} ') for l in (d/'proof.log').read_text().splitlines())
pi={int(k):Q(p) for k,p in opt['pi'].items()}
assert len(pi)==89 and min(pi.values())==0 and sum(pi.values())==1
assert sum(Q(n)*pi[a]/270*t for a in price for b,t,n in z['joint'][str(a)])==g
assert all(sum(pi[a]*z['counts'][str(a)][k] for a in price)==270*pi[u] for k,u in enumerate(price))
bad=sum(n for a in price for b,t,n in z['joint'][str(a)] if t>7)
assert bad==3
print('eight-turn support paths',bad,'positive-mass starts',sum(p>0 for p in pi.values()))
print('PASS independent cut counts and price identities')
