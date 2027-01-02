"""Independent discovery and replay on the six-dimensional quotient.
The source route and paid lift are checked separately by the main study.
"""
import json,sys
from pathlib import Path
from collections import Counter
from functools import reduce
from itertools import combinations,product
from operator import xor

def add(terms):
    return reduce(xor,terms,0)
def bits(w,n):
    return [i for i in range(n) if w>>i&1]
def span(v):
    S={0}
    for x in v:S|={s^x for s in S}
    return S
def dot(a,b):
    return (a&b).bit_count()%2
def outer(a,b,n):
    return sum(b<<(n*i) for i in bits(a,n))
def pf(w):
    # Bit order (12,13,23,14,24,34), low bit first.
    return add(((w>>i)&(w>>(5-i))&1) for i in range(3))
def wedge(a,b):
    return sum((dot(a,1<<i)*dot(b,1<<j)^dot(a,1<<j)*dot(b,1<<i))<<p
               for p,(j,i) in enumerate((j,i)for j in range(4)for i in range(j)))
def dimensions():
    simple={wedge(a,b) for a,b in product(range(16),repeat=2)}
    assert simple=={v for v in range(64) if pf(v)==0} and len(simple)==36
    # Polar nonsingular. Check via all nonzero directions.
    assert all(any(pf(i^j)^pf(i)^pf(j) for j in range(64)) for i in range(1,64))
    # The 16 evaluation rows determine every degree <=2 polynomial in five bits.
    cover=[]
    for x in range(32):
        if x.bit_count()<=2:
            cover.append(1+2*x+sum((dot(1<<i,x)*dot(1<<j,x))<<(6+p)
                                  for p,(i,j) in enumerate(combinations(range(5),2))))
    assert len(span(cover))==65536
    print('Pfaffian zeros',len(simple),'polar radical size 1, slice rank',len(cover))
def discover():
    # Ten actual evaluation points, corresponding to the nine rank-one
    # 2x2 matrices, plus I_2. Columns of the evaluation map have length ten.
    points=sorted({outer(a,b,2) for a,b in product(range(1,4),repeat=2)}|{9})
    assert len(points)==10
    primary=[x for x in points if x.bit_count()!=1]
    labels=[sum(int(bool(x&y) if x not in primary else x==y)<<j
                for j,y in enumerate(primary)) for x in points]
    def label(t):
        return add(labels[i] for i in bits(t,10))
    def evaluate(a):
        return sum(dot(a,x)<<j for j,x in enumerate(points))
    C={evaluate(a) for a in range(16)}
    Z=range(1024)
    assert len(C)==16 and C=={t for t in Z if label(t)==0}
    # A diagonal triple is equivalent to a product of two zero masks.
    def all_three(h):
        masks=[t for t in Z if label(t)==h]
        return next((m for m in combinations(masks,3)
                     if all(not(a&b)for a,b in combinations(m,2))),None)
    candidates={}
    for a,b in combinations(range(1,16),2):
        p,q=evaluate(a),evaluate(b)
        h=label(p&q)
        candidates.setdefault(h,(a,b))
    assert len(candidates)==35 and 0 not in candidates
    assert sorted(candidates)==[h for h in range(1,64)if all_three(h)]
    basis=[label(evaluate(1<<i)&evaluate(1<<j)) for j in range(4)for i in range(j)]
    polar={add(basis[i] for i in bits(p,6)):p for p in range(64)}
    assert len(polar)==64 and sorted(candidates)==sorted(x for x,p in polar.items()if x and not pf(p))
    # The exceptional loop is the unit at the 2x2 identity.
    loop=labels[points.index(9)]
    assert pf(polar[loop])==1
    # Search only linear embeddings of the actual six independent columns.
    visited=Counter()
    def extend(F,T):
        visited[len(F)]+=1
        if len(F)==6:return F
        for j in sorted(T-span(F)):
            W=extend(F+[j],{z for z in T if z>j and (loop^j^z)in candidates})
            if W:return W
    F=extend([loop],set(candidates))
    assert F==[4,1,3,9,36,59] and len(span(F))==64
    # original basis: loop, then terminal-plus-incidence columns of 01,...,05
    H={(i,j):loop^(F[i]^loop if i else 0)^(F[j]^loop if j else 0)
       for i,j in [(0,0)]+list(combinations(range(6),2))}
    assert len(set(H.values()))==16
    print('points',points,'labels',labels)
    print('nonzero diagonal targets',len(candidates),'exceptional',loop,
          'Pfaffian',pf(polar[loop]))
    print('first basis',F,'recursion nodes by depth',sorted(visited.items()))
    # Per type and slot, actual 3x3 rank-one factors in trios of local letters.
    def gate(h,x):
        if h==loop:
            if x==9:return (4,4)
            return next((a,b)for a,b in product(range(1,4),repeat=2)if outer(a,b,2)==x)
        a,b=candidates[h]
        e=2*dot(a,x)+dot(b,x)
        return [(0,0),(1,1),(2,2),(4,4)][e]
    def read(G,a,b):
        return add(y for (u,v),y in zip(G,labels)if dot(a,u)and dot(b,v))
    rows=[]
    for edge,h in H.items():
        G=[gate(h,x)for x in points]
        for j in range(6):
            assert add(outer(a,b,3)for (a,b),u in zip(G,labels)if u>>j&1)==(273 if h>>j&1 else 0)
        for a,b in product(range(8),repeat=2):
            assert read(G,a,b)==(h if dot(a,b)else 0)
        if h==loop:
            masks=[t for t in Z if label(t)==h]
            pair=next((x,y)for x,y in combinations(masks,2)if not x&y)
            assert pair==(64,147)
            triple=[*pair,1024]
        else:
            triple=[sum(1<<j for j,(a,b)in enumerate(G)if a==t) for t in (1,2,4)]
        assert all(not(a&b)for a,b in combinations(triple,2))
        assert all(label(t)^(loop if t>>10 else 0)==h for t in triple)
        errors=[]
        for j in range(10):
            Y=G[:];Y[j]=(0,0)
            errors.append(sum(read(Y,a,b)!=(h if dot(a,b)else 0)
                              for a,b in product(range(8),repeat=2)))
        assert all(e==(16 if G[j]!=(0,0)else 0)for j,e in enumerate(errors))
        rows.append(dict(edge=edge,h=h,pf_coordinates=polar[h],
                         forms=candidates.get(h),factors=G,eleven=triple,omission_errors=errors))
    assert rows[0]['omission_errors']==[16]*10
    print('local tests',64*len(rows),'tensor checks',6*len(rows),
          'slot deletion tests',640*len(rows),'all ten deletions detected on loop')
    print('eleven-slot diagonal triple recovery, loop masks',rows[0]['eleven'])
    return dict(points=points,labels=labels,F=F,basis=basis,rows=rows)
if __name__=='__main__':
    dimensions()
    body=json.dumps(discover(),sort_keys=True,separators=(',',':'))+'\n'
    path=Path('witness.json')
    if '--write'in sys.argv:path.write_text(body)
    assert path.read_text()==body
