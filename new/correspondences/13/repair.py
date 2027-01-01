"""Optimal signed recovery after an arbitrary target change plus one other residual."""
import os,sys
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from bank import *
edges={'E':[(0,2),(0,4),(3,5),(3,7),(3,7),(4,6),(7,8)],
       'U':[(0,3),(0,7),(1,2),(2,4),(2,7),(4,5),(6,7)]}
weights={'E':[1,2,4,8,7,10,15,13],'U':[1,2,4,8,7,10,12,14]}
def rows(tag):
 # Stored product order. h normalized by minus because ABCDE = -1.
 Hrow=[6,1,8,5,2 if tag=='E' else 3]
 return [Hrow]+[[i,j,9+k] for k,(i,j) in enumerate(edges[tag])]
def build(tag):
 cols=[sum((i in r)<<j for j,r in enumerate(rows(tag)))for i in range(16)]
 idx=[mask(c,weights[tag]) for c in cols]
 assert idx[7]==0 and sorted(idx)==list(range(16))
 k=4 if tag=="E" else 2
 assert cols[7]&(1<<k) and cols[7].bit_count()==3
 tests=[sum(((x>>j)&1)<<i for i,x in enumerate(weights[tag])) for j in range(4)]+[1<<k]
 # simplify raw products to a calibrated ordered subset, no free syndrome vector.
 R=enter(tag,0)
 for i,j in edges[tag]:born(R,i,j)
 raw=[]
 for t in tests:
    support=mask(t,[sum(1<<i for i in r)for r in rows(tag)])
    indices=[i for i in range(16) if support>>i&1]
    assert mask(support,grades(R))==0
    val=reduce(mul,(R[i] for i in indices))
    assert val in (0,256)
    raw.append((indices,val))
 lookup={}
 for i in range(32):
    a=idx.index(i&15)
    flag=(i>>4)^((cols[a]>>k&1) if a!=7 else 0)
    lookup[i]=(a if a!=7 else None,flag)
 return raw,lookup,cols,idx,tests
def audit():
 for tag in tags:
    raw,lookup,cols,idx,tests=build(tag)
    print(tag,'columns',cols,'labels',idx,'tests',tests)
    print('five reads and baselines',raw)
    C=Counter()
    for m in range(256):
        origin=enter(tag,m)
        V=origin[:]
        for i,j in edges[tag]:born(V,i,j)
        assert reduce(mul,[V[j] for j in rows(tag)[0]])==256
        # At fixed return grade all words with a given net target bit coincide.
        for theta,err in product(range(2),[None]+[i for i in range(16) if i!=7]):
            T=V[:];T[7]^=theta<<8
            if err is not None:T[err]^=256
            answer=sum(((reduce(mul,[T[i] for i in r])^v)>>8)<<l for l,(r,v) in enumerate(raw))
            letter,t=lookup[answer]
            assert (letter,t)==(err,theta)
            if letter is not None:T[letter]^=256
            T[7]^=t<<8
            assert T==V
            for i,j in reversed(edges[tag]):close(T,i,j)
            exitbank(tag,T);assert T==roots(tag,m)
            C[answer]+=1
    assert sorted(C.values())==[256]*32
    for w,s in words():
        for f in range(2):
            V=enter(tag,0)
            for i,j in edges[tag]:born(V,i,j)
            T=V[:];gate(T,w,f)
            V[7]^=(s^f)<<8
            assert V==T
    # Explicit alias under the joint three-child menu.
    V=enter(tag,0);n=N(tag)
    for i in [6,8,n]:born(V,7,i)
    a,b=V[:],V[:];a[n]^=256;b[11]^=256
    assert [a[i]^b[i] for i in range(12)]==[256*int(i in (n,11)) for i in range(12)]
    assert any(all((x&z).bit_count()%2==int(i in (n,11)) for i,x in enumerate(grades(V)))for z in range(256))
    for T in [a,b]:
        assert mul(inv(T[11]),mul(T[7],T[n]))==256
        T[11]^=256
        for i in [n,8,6]:close(T,7,i)
        exitbank(tag,T)
    assert a!=b and b==roots(tag,0)
    print('alias residual original mask',sum((x^y)>>8<<i for i,(x,y) in enumerate(zip(a,b))))
 print('PASS 16384 exact corrections, discharges and original signed returns')
if __name__=='__main__':audit()

# Independently match the representation count with eight installed pivots.
if __name__=='__main__':
 for tag in tags:
    raw,lookup,*_=build(tag)
    piv=[0,1,2,3,4,5,6,7] # omit axis C at slot 8
    G=grades(enter(tag,0))[:8]
    assert len({mask(x,G) for x in range(256)})==256
    states=set();packed=set();trusted=set();temporal=set()
    for m in range(256):
        V=enter(tag,m)
        for theta in [0,1]:
            Z=V[:];born(Z,7,6);Z[7]^=theta<<8
            trusted.add(tuple(Z));temporal.add(tuple(Z[:9]))
        for a,c in edges[tag]:born(V,a,c)
        for index,(fault,t) in lookup.items():
            Z=V[:];Z[7]^=t<<8
            if fault is not None:Z[fault]^=256
            states.add(tuple(Z))
            packed.add((tuple(Z[i] for i in piv),index))
    assert len(states)==len(packed)==8192 and len(trusted)==512 and len(temporal)==256
    print(tag,'terminal states',len(temporal),len(trusted),len(states),len(packed))
