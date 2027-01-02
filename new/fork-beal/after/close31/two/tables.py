"""Exact four-site projections obtained by eliminating the fifth site."""
import json,sys
from pathlib import Path
from itertools import combinations,product
from collections import Counter
sys.path.insert(0,str(Path('../../rigid30').resolve()))
from profiles import G,L,canon

def B(x,y):
    return ((x&y).bit_count()+x.bit_count()*y.bit_count())%2

def F(z):
    return int(z in G[1:])

def dot(x,v):
    return (x&v).bit_count()%2

def fullcase():
    # Two equally coloured sites, with a nonsingular residual map H.
    H=L(4)
    ker=[x for x in range(16) if not H[x]]
    assert len(ker)==4 and B(ker[1],ker[2])
    comp=[x for x in range(16) if all(not B(x,y) for y in ker)]
    assert len(comp)==4 and B(comp[1],comp[2])
    vals=Counter(H[x] for x in G)
    assert sorted(vals.values())==[1,1,1,3]
    base=vals.most_common(1)[0][0]
    # Pick complementary coordinates on ker by the two pairings against ker.
    T=[(dot(ker[1],x)+2*dot(ker[2],x)) for x in range(16)]
    assert len(set(zip(H,T)))==16
    for m in range(4):
        for n in range(4):
            A=lambda x:T[x]^(m if H[x]&1 else 0)^(n if H[x]&2 else 0)
            non={A(x) for x in G if H[x]!=base}
            triple={A(x) for x in G if H[x]==base}
            if len(non)==1 and len(triple)==3:
                c=next(iter(non))
                assert {t^c for t in triple}=={1,2,3}
                return
    raise AssertionError

def odd3(f):
    # E consists of words 4W+h. Compute directions of every attained odd three-flat.
    E={x for x in range(64)if f[x]>=0}
    flats=set()
    for a,b,c in combinations(range(1,64),3):
        if a^b==c:continue
        s=tuple(sorted([0,a,b,c,a^b,a^c,b^c,a^b^c]))
        if (0,a,b,a^b,c)!=s[:5]:continue
        if any(all(x^d in E for d in s) and sum(f[x^d]for d in s)%2 for x in E):flats.add(s)
    D=set(range(64)).difference(*flats)
    assert D=={a^b for a in [0,24,32,56]for b in [1,2,3]}
    assert len(flats)==24
    assert all(x%4 for x in D)
    print("Odd three-flat directions",len(flats),"uncovered",sorted(D),file=sys.stderr)

def main():
    data=json.loads(Path('../../rigid30/profiles.json').read_text())
    fullcase()
    assert all(F(x^y)==int((x==0)^(y==0)) for x,y in product(G,G))
    ids={}
    for i in range(93,101):
        h=data[i]
        a,b=h['coupled']
        ids[canon((),(a,b))[1]]=i
        f=[-1]*1024
        J,K=L(a),L(b)
        for x,y,u,v in product(G,repeat=4):
            z,w=x^y,u^v
            idx=64*z+4*w+(J[x]^K[u])
            val=F(z)^F(w)
            assert f[idx] in (-1,val)
            f[idx]=val
        assert all((v>=0)==bool(h['h'][x//4]>>(x%4)&1) for x,v in enumerate(f))
        if i==94:odd3(f)
        if i>=95:print(i,*f)
    groups={}
    for i in range(93,125):
        h=data[i]
        if h['test']!='unresolved':continue
        t=canon((),tuple(h['coupled']))[1]
        k=ids.get(t,0)
        if not k:assert t in ((0,1),(1,1))
        groups.setdefault(k,[]).append(i)
    assert sum(map(len,groups.values()))==30
    for i,rows in sorted(groups.items()):
        print(i if i else 'rank≤9',rows,file=sys.stderr)
if __name__=='__main__':
    main()
