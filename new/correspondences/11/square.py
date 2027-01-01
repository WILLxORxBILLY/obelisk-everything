import sys,os
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from fixtures import *
from collections import Counter
S=[3,4,7,32,35,39,64,68,71,103]
H=[36,67,96,99,100]
b=lambda x,y:par(lin(B[8],x)&y)
def mask(p,q,r,s):
    return sum(b(x,y)<<i for i,(x,y) in enumerate(product([p,q],[r,s])))
def pairs(V):
    for p,q in combinations(V,2):
        for r,s in combinations(V,2):
            if p^q==32 and r^s==64 and b(p,q) and b(r,s) and span([p,q,r,s])[0]==4:
                yield p,q,r,s
def examples():
    return list(pairs(S+H))
def run():
    assert sorted(x^y for x,y in combinations(H,2))==S
    assert all(b(x,y) for x,y in combinations(H,2))
    C=Counter()
    for p,q,r,s in permutations(S,4):
        if b(p,q) and b(r,s) and span([p,q,r,s])[0]==4:
            C[mask(p,q,r,s)]+=1
    assert C==Counter({m:120 for m in [1,2,3,4,5,8,10,12,15]})
    assert Counter(mask(*e)for e in pairs(S))==Counter([15,3,5,10,12])
    assert Counter(mask(*e)for e in examples())==Counter([0,3,5,10,12,15]*2)
    Z=[x for x in range(256)if all(not b(x,y) for y in S)]
    assert len(Z)==16 and span(Z)[0]==4
    for p,q,r,s in examples():
        c=Counter()
        for x,y in product(Z,repeat=2):
            e=p^x,q^x,r^y,s^y
            assert mask(*e)==mask(p,q,r,s)^(15*b(x,y))
            assert span(e)[0]==4
            c[b(x,y)]+=1
        assert c=={0:136,1:120}
    print('square 1080 ordered internal charts, five private actor decompositions, twelve extended, 136 unchanged and 120 complemented per chart')
if __name__=='__main__':run()
def shield():
    Z=[x for x in range(256)if all(not b(x,y) for y in S)]
    u,v=next((x,y) for x,y in product(Z,repeat=2)if b(x,y))
    t,w=next((x,y)for x,y in product(Z,repeat=2)if b(x,y) and not any(b(i,j)for i,j in product((x,y),(u,v))))
    outcomes=Counter()
    for x,y in product(Z,repeat=2):
        # y = beta*u+(alpha+beta)*v for x=alpha*u+beta*v
        rr=[b(i,j)for i,j in product((x,y),(t,w))]+[b(y,u)^b(x,v)^b(x,u), b(y,v)^b(x,u), b(x,y)]
        # use the two linear equations beta'=alpha+beta and alpha'=beta
        outcomes[tuple(rr)]+=1
        assert any(rr)==bool(x or y)
    assert outcomes[(0,)*7]==1
    print('seven checks isolate the two original numerical pairs against all 255 joint translations')
if __name__=='__main__':shield()
