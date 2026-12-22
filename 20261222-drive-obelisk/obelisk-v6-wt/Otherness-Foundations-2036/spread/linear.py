"""Exact linear witnesses. Coordinates are least significant bit first."""
import json
from build import verify,orbit
from search import B

BLOCKS = ((4,8,5,10), (4,13,5,14), (2,3,8,12))

def apply(cols,x):
    y=0
    for i,c in enumerate(cols):
        if x>>i&1:
            y^=c
    return y

def rank(columns):
    pivots={}
    for x in columns:
        while x:
            i=x.bit_length()-1
            if i not in pivots:
                pivots[i]=x
                break
            x ^= pivots[i]
    return len(pivots)

def certificate(h):
    a=min(h,2)
    b=h-a
    cols=BLOCKS[a]+tuple(16*c for c in BLOCKS[b])
    J=lambda x:apply(cols,x)
    X=range(256)
    q=[B(x,J(x)) for x in X]
    polar=lambda x,y:q[x]^q[y]^q[x^y]
    r=rank([sum(polar(1<<i,1<<j)<<j for j in range(8)) for i in range(8)])
    assert all(J(J(x))==(x^J(x)) and q[J(x)]==q[x] for x in X)
    assert r==2*h
    assert all(not q[x] for x in X if not any(polar(x,1<<i) for i in range(8)))
    k=(256-(-2)**h*4**(4-h))//6
    L=orbit(J)
    verify(L,k)
    return {'basis_images':list(cols),'polar_rank':r,'active':k,'triples':L}

if __name__=='__main__':
    data={h:certificate(h) for h in range(5)}
    with open('linear.json','w') as f:
        json.dump(data,f)
    for h,c in data.items():
        print('h = %d, polar rank %d, active %d, columns %s' %
              (h,c['polar_rank'],c['active'],c['basis_images']))
