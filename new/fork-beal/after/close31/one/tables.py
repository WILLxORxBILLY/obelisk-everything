"""All occupied quotient words, plus a four-product full-rank control and one flipped answer."""
from pathlib import Path
from itertools import product
import json,sys
sys.path.insert(0,str(Path('../../rigid30').resolve()))
from profiles import G,L
tags=[(1,2),(1,4),(1,5),(4,0),(4,1),(4,4),(4,5)]
def records(a,b):
    hs=[0,a,a] if a!=4 else [1,2,3]
    rows=[]
    for i,x,y in product(range(6),G,G):
        s,h=[(1,0),(2,0),(3,0),*[(0,j) for j in hs]][i]
        z=x^y
        key=64*s+4*z+(h^L(b)[x])
        val=int(s==3)^int(z in G[1:])
        assert val==int(s==3)^(x==0)^(y==0)
        rows.append((i,x,y,key,val))
    return rows
def control(x):
    a,b,c,d,e,f,g,h=[(x>>i)&1 for i in range(8)]
    u=e&f
    v=(g^u)&h
    w=(c^u)&(d^v)
    z=(a^v)&(b^w)
    return u^w^z^d^g
if __name__=='__main__':
    old=json.loads(Path('../../rigid30/profiles.json').read_text())
    for i,(a,b) in enumerate(tags,37):
        assert [0,0,a]==old[i]['singles'] and [b]==old[i]['coupled']
        f=[-1]*256
        for _,_,_,k,v in records(a,b):
            assert f[k] in (-1,v)
            f[k]=v
        assert all((v>=0)==bool(old[i]['h'][x//4]>>(x%4)&1) for x,v in enumerate(f))
        print(i,*f)
    print(1,*map(control,range(256)))
    print(2,*[control(x)^(x==47) for x in range(256)])
