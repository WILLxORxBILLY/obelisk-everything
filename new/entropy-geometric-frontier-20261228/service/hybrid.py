"""Occupied incidence, terminal components and exact temporal costs."""
import json,runpy
from itertools import combinations
from pathlib import Path
from collections import Counter,defaultdict
assert __debug__
B=runpy.run_path('../gate/audit.py')['B']
H=[36,96,67,99,100]
seeds={'E':[1,96,100,8,16,99,36,128,67],'U':[14,96,11,100,16,99,36,128,67]}
def span(rows):
    S={0}
    for t in rows:S|={a^t for a in S}
    return tuple(sorted(S))
def rank(rows):return len(span(rows)).bit_length()-1
def dot(a,b):return (a&b).bit_count()%2
def ker(rows):return [v for v in range(16)if all(not dot(a,v) for a in rows)]
def subsets(A):
    for i in range(len(A)+1):yield from combinations(A,i)
spaces=sorted({span(t)for t in subsets(range(1,16))if len(t)<=4},key=lambda x:(len(x),x))
assert len(spaces)==67
def audit(tag):
    grades=seeds[tag]
    O=[i for i,x in enumerate(grades) if x not in H]
    P={}
    for i,j in combinations(range(9),2):
        if not B(grades[i],grades[j]):continue
        m=sum(1<<l for l,x in enumerate(O) if x in (i,j))
        if m:P.setdefault(m,[i,j])
    assert rank(grades)==8 and rank([x for i,x in enumerate(grades)if i!=7])==7
    G=sorted(P)
    assert all(x in G for x in (1,2,4,8))
    out=[]
    for S in subsets(G):
        K=ker(S)
        comps=[k for k in K if k and not any((u&k)==u for u in K if 0<u<k)]
        assert sorted(span(comps))==K
        V=list(range(16));f=defaultdict(list)
        for v in V:f[tuple(dot(a,v)for a in S)].append(v)
        for cells in f.values():
            assert len(cells)==2**len(comps)
            p=[(v+1)**2 for v in cells];n=sum(p)
            c=[sum((1-2*dot(a,v))*w for v,w in zip(cells,p)) for a in V]
            assert sum(x*x for x in c)==16*sum(x*x for x in p)
            for a in V:
                l=sum(w for v,w in zip(cells,p) if not dot(v,a));h=n-l
                assert n*n-c[a]*c[a]==4*l*h
                if h*l:
                    for b in V:
                        d=sum(w*(1-2*dot(v,b))for w,v in zip(p,cells) if not dot(v,a))
                        e=c[b]-d
                        assert (d*d*h+e*e*l)*n-c[b]**2*h*l==(d*h-e*l)**2
        out.append(dict(rows=S,K=K,C=comps,h=len(comps)))
    results=[]
    for J in spaces:
        candidates=[]
        for j,R in enumerate(out):
            c=R['C'];u=[v for v in c if any(dot(v,a)for a in J)]
            L=rank([sum(dot(v,a)<<i for i,v in enumerate(c)) for a in J])
            assert L==rank((*R['rows'],*J))+len(c)-4
            assert 2**L==len({tuple(dot(x,r)for r in J)for x in R['K']})
            candidates.append((len(R['rows']),L,len(u),j))
        B0=[min((d,i)for d,m,s,i in candidates if m<=k)for k in range(5)]
        def label(t):return sum(dot(t,x)<<i for i,x in enumerate(J))
        connected=set()
        for t in range(1,16):
            q=t&-t
            for i in range(4):
                for e in G:
                    if e&t==e and q&e:q|=e
            if q==t:connected.add(t)
        limits=[4]*5
        for T in spaces:
            U=span([label(x)for x in T]);b=rank(U)
            dp=[0]*16
            for c in connected:
                if label(c) in U:
                    for t in range(16):
                        if c&t==c:dp[t]=max(dp[t],1+dp[t^c])
            for k in range(b,5):limits[k]=min(limits[k],4-dp[15])
        assert limits==[n for n,i in B0]
        results.append(dict(J=J,limits=limits,example=[i for n,i in B0]))
    print(tag,O,G,len(out),'totals',Counter(tuple(r['limits']) for r in results))
    return dict(bank=grades,outer=O,pairs=P,rows=G,panels=out,queries=results)
d={t:audit(t)for t in seeds}
Path("hybrid.json").write_text(json.dumps(d,separators=(',',':'))+'\n')
