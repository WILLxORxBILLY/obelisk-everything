import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
"""Verify every finite premise, independently enumerate the reduced truth tables."""
from cutgen import *
from octa import Y,T3,rows
def verify_octa():
 squares=[f for f in F if all(set(E[i])<=set(Y)for i,s in f)]
 assert len(squares)==15
 # one relation per square, in precisely the chosen order
 names=[]
 for j,(a,b) in enumerate((h for h in C(Y,2)if edge(*h)not in I)):
    d={u for u in Y if edge(u,a)in I and edge(u,b)in I}
    q,=[f for f in squares if set().union(*(set(E[i])for i,s in f))==d]
    for k,p in enumerate((a,b)):
        r=rows[5+2*j+k]
        assert {T3[v]for v in bits(r>>1)}=={t for t in T3 if p in t and set(t)<=(d|{p})}
    names.append(q)
 assert set(names)==set(squares) and len(parityrows())==15
 assert rank(sum(1<<i for i,s in f)for f in squares)==14
 assert all(sum(i in dict(f) for f in squares)==2 for i in set().union(*(dict(f).keys()for f in squares)))
 def clique(l):return [HH[0]^HH[1]^x^y for x,y in C(l,2)]
 # triangles + squares bootstrap from a tree
 edges=[i for i,e in enumerate(E) if set(e)<=set(Y)]
 G=[{I[edge(x,y)]for x,y in around(t)}for t in T3]
 S=[set(dict(f))for f in squares]
 def close(d,rels):
    while True:
        new=set.union(set(),*(r for r in rels if len(r-d)==1))-d
        if not new:return d
        d|=new
 d={edges[i]for i in tree([E[i]for i in edges])[0]}
 assert len(d)==9 and close(d,G+S)==set(edges)
 # Sector connectivity, including the three-cover argument
 for a in BB:
    t=clique([b for b in BB if b!=a])
    assert len(t)==6 and all(sum(x in e and set(e)<=set(t)for e in E)==4 for x in t)
 for l in C(BB,3):
    subsets=[set(clique([b for b in BB if b!=a]))for a in l]
    assert len(set.intersection(*subsets))==1
    assert all(len(j&k)==3 for j,k in C(subsets,2))
    d={i for i in edges if any(set(E[i])<=k for k in subsets)}
    assert len(d)==27 and close(d,S)==set(edges)
 print('Y cycles, squares, fan dependence, sector triples',len(T3),len(S),len(parityrows()),10)
 assert all(sum((a,t)in X for t in Y)==9 and len(list(components(a)))==1 for a in Ts[:10])
 for m in range(1024):
    if all(sum(m>>j&1 for j,a in enumerate(C(BB,3)) if h not in a)%2==0 for h in BB):
        if m:assert sum(not any(m>>j&1 for j,a in enumerate(C(BB,3)) if h not in a)for h in BB)<=2
 print('All 1024 core patterns checked')
def verify_links():
 for k in [0,1]:
    cut(k,True)
    r,n=sides(k);deletions=[0]*len(r);hist=[0]*len(r)
    for x in range(2**n):
        f=[i for i,(a,b)in enumerate(r)if not ((x&a).bit_count()%2 or (x&b).bit_count()%2)]
        assert f
        hist[f[0]]+=1
        if len(f)==1:deletions[f[0]]+=1
    assert min(deletions)>0
    print('tests and witnesses for deletion',k,2**n,deletions)
    print('first failure',hist)
 # Actor map symmetries and actual rank comparison, no extra chart moves.
 assert sum(1 for _ in orbit())==1440
 ax.period();assert ax.check_slide()==9000
 for i,j in C(BB,2):
    d=ax.pencil(i)|ax.pencil(j)
    h=ax.exterior(d)
    assert h[:3]==[1793,5890,42]
    assert rank(sum(1<<U.index(ax.actor(e)) for e in [i])for i in ax.active if ax.actor(i) not in d)==50
 print('10 choices of surviving three pencils, 1793 edges, 5890 faces, 42 periods')
if __name__=='__main__':
 verify_octa();verify_links()
