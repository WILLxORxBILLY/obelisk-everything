"""Exact temporal carrier search on three independent ordered grades."""
from itertools import product,combinations
from functools import cache
from pathlib import Path
import runpy,json
from collections import Counter
assert __debug__
HERE=Path(__file__).resolve().parent
aux=runpy.run_path(str(HERE/'service.py'))
B,q,H=map(aux.get,('B','q','H'))
ATOMS=(1,2,4)
EDGES=[(0,1),(0,2),(1,2)]
def model(a,b):
    # Products in increasing generator order. A sign bit sits above the three grades.
    @cache
    def beta(u,v):
        return ((a&u&v).bit_count()+sum(1 for k,(i,j)in enumerate(EDGES) if b>>k&1 and u>>j&1 and v>>i&1))%2
    @cache
    def cross(t,k,undo=False):
        p=list(t)
        m,n=p[k:k+2]
        if undo:m,n=n,m
        x,y=m&7,n&7
        if beta(x,y)!=beta(y,x):
            n^=m^((beta(y,x)^(beta(x,x)if undo else 0))<<3)
        p[k:k+2]=[m,n]if undo else [n,m]
        return tuple(p)
    return cross
def distinct(x,y):return any((i^j)&7 for i,j in zip(x,y))
def solve(a,b,total):
    cross=model(a,b)
    # F_k reachable triples and R_n nodes clearing to the root.
    seq=[[{ATOMS}] for _ in range(2)]
    for i,v in enumerate(seq):
        for k in range(total-2):v.append({cross(t,k,i)for t in v[-1] for k in range(2)})
    for k in range(1,total-1):
        for p,r in combinations(sorted(seq[0][k]),2):
            t={(p,r)}
            for l in range(1,total-k):
                t={(cross(x,i),cross(y,i))for x,y in t for i in [0,1]}
                for x,y in t:
                    if (y,x)in t and distinct(x,y):
                        for n in range(1,total-k-l+1):
                            if x in seq[1][n] and y in seq[1][n]:return True
    return False
def walk(s,w,T):
    for i in w:s=T(s,int(i))
    return s
def search(b):
    # Same pulse for every square assignment. Each test checks both states.
    graphs=[model(a,b)for a in range(8)]
    start=(ATOMS,)*8
    for n in range(1,9):
        words=[''.join(w)for w in product('01',repeat=n)]
        def apply(S,w):return tuple(walk(t,w,T)for t,T in zip(S,graphs))
        pos={w:apply(start,w)for w in words}
        idle=[w for w in words if pos[w]==start]
        good=[(u,w) for w in words if distinct(pos[w][0],ATOMS)
              and apply(pos[w],w)==start for u in idle if apply(pos[w],u)==pos[w]]
        if good:
            assert n==8
            pair=sorted(good)[0]
            for T in graphs:
                for d in product([0,8],repeat=3):
                    s=tuple(x^y for x,y in zip(ATOMS,d))
                    for a,c in product(range(2),repeat=2):
                        t=walk(walk(s,pair[a],T),pair[c],T)
                        assert distinct(t,s)==bool(a^c)
                        assert walk(t,pair[a^c],T)==s
            print('Edge mask',b,'shortest pulses',len(good),'first',*pair)
            return pair
    raise AssertionError
def graph(v):return sum(B(v[i],v[j])<<k for k,(i,j)in enumerate(EDGES))
def audit():
    for maxlen in (8,9,10):
        good=[(a,b)for a,b in product(range(8),repeat=2) if solve(a,b,maxlen)]
        print('Three-stage total <=',maxlen,'square and edge masks',good)
        assert good=={8:[],9:[(7,3),(7,6)],10:[(0,6),(1,3),(7,3),(7,6)]}[maxlen]
    pairs={b:search(b)for b in (3,5,6,7)}
    census=Counter()
    for l in json.loads((HERE.parent.parent/'gate/routes.json').read_text())['layouts'][:270]:
        ext=[x for j,x in enumerate(l['bank'])if x not in H and j!=l['target']]
        assert len(ext)==3
        b=graph(ext)
        census[b.bit_count()]+=1
        if b not in pairs:continue
        for signs in product(range(2),repeat=3):
            s=tuple(zip(ext,signs));p,r=pairs[b]
            f=lambda x,w:walk(x,w,aux['signed_cross'])
            t=f(s,r)
            assert distinct(tuple(1 if i[0]!=j[0]else 0 for i,j in zip(t,s)),(0,0,0))
            assert f(t,r)==f(s,p)==s and f(t,p)==t
    print('Outer edge census on the 270',sorted(census.items()))
    for tag,bank in [('E',[1,96,100,8,16,99,36,128,67]),('U',[14,96,11,100,16,99,36,128,67])]:
        v=[x for x in bank if x not in H+[128]]
        print('Original eight',tag,'outside',v,'edges',graph(v))
        assert graph(v)==(2 if tag=='E' else 5)
        assert all(q(x)for x in v)
if __name__=='__main__':audit()
