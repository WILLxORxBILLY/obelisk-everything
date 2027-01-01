"""Pre-positioned positive children. Cost is simultaneous additional roles."""
import json,runpy
from collections import Counter
from pathlib import Path
from itertools import combinations
assert __debug__
B=runpy.run_path('audit.py')['B']
data=json.load(open('routes.json'))
summary=Counter()
def wt(t):return t.bit_count()
def dot(x,y):return wt(x&y)%2
def audit(r):
    H=r['slots'];X=r['bank']
    outside=[j for j in range(9) if j not in H]
    assert len(outside)==4
    dep=sum(1<<i for i in H)
    def relation(x):
        y=0
        for i,w in enumerate(X):
            if x>>i&1:y^=w
        return y
    assert [i for i in range(512) if relation(i)==0]==[0,dep]
    P={}
    for i,j in combinations(range(9),2):
        if not B(X[i],X[j]):continue
        t=sum(1<<u for u,k in enumerate(outside) if k in (i,j))
        if t:P.setdefault(t,(i,j))
    assert all(1<<k in P for k in range(4))
    best={}
    for k in range(1,5):
        for Q in combinations(sorted(P),k):
            cols=[sum(dot(u,m)<<j for j,m in enumerate(Q))for u in range(16)]
            singles=[cols[1<<i]for i in range(4)]
            if all(singles):best.setdefault('detect',Q)
            if len(set(singles+[0]))==5:best.setdefault('locate',Q)
            if len(set(cols))==16:best.setdefault('recover',Q)
    d,l,b=map(len,best.values())
    assert (d,l,b)==(2 if any(m^15 in P for m in P if wt(m)==2)else 3,3 if any(wt(x)==wt(y)==2 and x!=y and x&y for x,y in combinations(P,2))else 4,4)
    for Q in best.values():
        for u in range(16):
            discrep=sum(((u>>j)&1)<<t for j,t in enumerate(outside))
            assert dot(discrep,dep)==0
            for m in Q:
                i,j=P[m]
                assert dot(m,u)==dot(discrep,(1<<i)|(1<<j))
    return dict(outer=outside,edges=sorted(P),cost=[d,l,b],**{n:[P[i] for i in Q]for n,Q in best.items()})
out=[audit(l)for l in data['layouts']]
for i,r in enumerate(out):
    if i<270:summary[tuple(r['cost'])]+=1
print('detect locate recover',sorted(summary.items()))
for s in (0,5):print(data['layouts'][270+s]['tag'],out[270+s])
Path('witness.json').write_text(json.dumps(out,separators=(',',':'))+'\n')
# Recheck conditional original-eight entry from d49caaaf, including all legal continuations.
for tag,base,path in [('E',[1,2,4,8],[(8,5),(0,1),(5,1),(1,2),(2,6)]),
                      ('U',[14,13,11,7],[(8,5),(5,3),(3,6),(0,1),(5,1)])]:
    orig=base+[16,32,64,128]
    assert B(*orig[:2]) and orig[0]^orig[1]==3 and not B(3,64)
    w=orig+[3];w[8]^=64
    def hit(i,j):
        assert B(w[i],w[j])
        w[j]^=w[i]
    for i,j in path:hit(i,j)
    assert w==([1,96,100,8,16,99,36,128,67] if tag=='E' else [14,96,11,100,16,99,36,128,67])
    H=[36,96,67,99,100]
    slots=[w.index(h)for h in H]
    r=audit(dict(bank=w,slots=slots))
    print(tag,'entry',w,'witness minima',r['cost'])
    for t in data['words']:
        for k,c in enumerate(t['w']):
            if k==4:assert not B(w[7],100)
            hit(slots[ord(c)-65],7)
        assert w[7]==128
    for i,j in path[::-1]:hit(i,j)
    assert w==orig+[67]
    w[8]^=64
    assert w.pop()==w[0]^w[1] and w==orig
# Every attained witness graph, arbitrary independent discrepancy strings.
graphs=set()
for r in out:
    for i in range(1<<len(r['edges'])):
        graphs.add(tuple(e for j,e in enumerate(r['edges'])if i>>j&1))
for g in sorted(graphs):
    N=[u for u in range(16)if all(not dot(m,u)for m in g)]
    comps=set()
    for j in range(4):
        c=1<<j
        for _ in range(4):
            for m in g:
                if wt(m)==2 and m&c:c|=m
        if not any(m&c and wt(m)==1 for m in g):comps.add(c)
    assert len(N)==1<<len(comps)
    for y in N:assert all((y&c)in (0,c)for c in comps)
    # Include nonuniform and sparse deterministic counts on a fibre.
    reps=[a for a in range(16)if a&~sum(1<<(c.bit_length()-1) for c in comps)==0]
    for ns in [[1]*len(N),[v for v in N],[v+1 for v in N]]:
        tot=sum(ns)
        if not tot:continue
        m=[sum((1-2*dot(a,u))*s for u,s in zip(N,ns)) for a in reps]
        assert sum(x*x for x in m)==len(N)*sum(x*x for x in ns)
print('witness subgraphs and signed sums',len(graphs))
# Compare the general bank formula on every outside graph attained, including all ranks.
spaces={(0,)}
for i in range(16):
    spaces|={tuple(sorted(set(L)|{x^i for x in L})) for L in spaces}
families={tuple(t['edges']) for t in out}
assert len(spaces)==67
for g in sorted(families):
    menus={}
    for i in range(1<<len(g)):
        J={0}
        for j,u in enumerate(g):
            if i>>j&1:J|={x^u for x in J}
        key=tuple(sorted(J))
        menus[key]=min(menus.get(key,5),wt(i))
    connected=set()
    for s in range(1,16):
        c=s&-s
        for _ in range(4):
            for u in g:
                if u&s==u and u&c:c|=u
        if c==s:connected.add(s)
    for J in spaces:
        p=[0]*16
        for c in connected:
            if all(not dot(c,a) for a in J):
                for q in range(16):
                    if q&c==c:p[q]=max(p[q],1+p[q^c])
        assert 4-p[15]==min(cost for L,cost in menus.items() if set(J)<=set(L))
print(len(families),'outside graphs x',len(spaces),'future banks')
