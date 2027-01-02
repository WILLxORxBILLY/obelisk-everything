"""Ring coordinates, rank certificate and the transparent 24-bit label chart."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parents[1]))
from bank import *
from collections import Counter
from itertools import product
import numpy as np
from functools import reduce
from operator import xor
axes=(19,38,100,200,137,76,50,145)
def comm(x,y): return parity(((x&15)&(y>>4))^((x>>4)&(y&15)))
def wt(x): return ((x>>4)|(x&15)).bit_count()
def pair(x):return tuple(bits((x>>4)|(x&15)))
def name(x):return ''.join('IXZY'[(x>>i&1)+2*(x>>(i+4)&1)] for i in range(4))
def section(a):
    x=s=0
    for i in bits(a):
        v=axes[i]
        s^=parity((x>>4)&v)
        x^=v
    return x,s
def matrix(a):
    v,s=section(a)
    r=np.zeros((16,16),dtype=np.int64)
    for i in range(16):r[i^(v&15),i]=(-1)**(s^parity(i&(v>>4)))
    return r
def frames():
    pool=[x for x in range(256) if parity((x&15)&(x>>4)) and wt(x)<=2]
    def dfs(L):
        n=len(L)
        if n==8:
            yield L
            return
        for v in pool:
            if all(comm(v,y)==B(1<<n,1<<i) for i,y in enumerate(L)):
                yield from dfs(L+[v])
    # All maps preserve real skew Paulis. Normalize the first by wire and local H.
    assert not list(dfs([17]))
    count=Counter()
    for L in dfs([19]):
        assert all(wt(x)==2 for x in L)
        masks=Counter(map(pair,L))
        assert sorted(masks.values())==[2]*4
        assert all(sum(i in edge for edge in masks)==2 for i in range(4))
        count[wt(reduce(xor,L[:3]))]+=1
    print('normalized frame count by weight of grade 7',sorted(count.items()))
    assert count=={2:32,4:64}
    # Direct real orthogonal intertwiner from the original representation.
    from physical.aperture import pauli
    M=[matrix(i) for i in V]
    O=[pauli(*xz(i),phase(i)) for i in V]
    for v in V:
        for a in E:
            assert np.array_equal(M[a]@M[v],(-1)**eta(a,v)*M[a^v])
    for i in V:
        C=np.zeros((16,16),dtype=int);C.flat[i]=1
        L=sum(a@C@b.T for a,b in zip(M,O))
        if L.any():break
    L//=np.gcd.reduce(abs(L).ravel())
    scale=(L.T@L)[0,0]
    assert np.array_equal(L.T@L,scale*np.eye(16))
    assert all(np.array_equal(L@b,a@L) for a,b in zip(M,O))
    assert section(7)==(81,0)
    print('orthogonal frame change scale squared',scale,'all 256 signed grades')
    return L,int(scale)
# Input state = (controller x,t,e ; independent signed y,s). Components low bit first.
def Ppair(r):return P(7,P(1,r))
def coords(g,r):
    x,t,e=g&255,(g>>8)&1,g>>9
    y,s=r&255,r>>8
    j=joint(x)
    p=B(32,x)
    a=j&(t^p)
    w=j&B(6,y)
    d=j&(Ppair(y)>>8)
    c=j&B(7,y)
    v=y>>1&1
    # x uses x_1 as pivot of 6, keeping x_1+x_2. y shifts in span {1,6}.
    static=[t,p^a,x&1,(x>>1^x>>2)&1]+[(x>>i)&1 for i in range(3,8)]
    static+=[(y&1)^d,(y>>1^y>>2)&1]+[(y>>i)&1 for i in range(3,8)]
    return sum(b<<i for i,b in enumerate([j,a,e,w,d,s,c,v]+static))
# Affine centering makes the two experimental inputs differ only on the five sources.
lo=(1,33)
hi=(2,33)
base=coords(*lo)
mask=(coords(*hi)^base)&~255
def encode(g,r):
    v=coords(g,r)
    return v^base^(mask*(v&1))
ops=[(1,2),(0,1),(4,5),(3,4),(6,7)]
def circuit(x):
    for i,j in ops:x^=((x>>i)&1)<<j
    return x
def check():
    assert encode(*lo)==0 and encode(*hi)==91 # 0,1,3,4,6
    out=circuit(91)
    assert out==237 # 0,2,3,5,6,7
    b=Basis()
    for g,r in product(CTRL,range(512)):
        v=encode(g,r)
        b.add(v|1<<24)
        assert v&1==joint(g)
        assert circuit(v)==encode(K(g),Ppair(r) if joint(g) else r)
    assert len(b.cols)==25
    # Raw and output features span the chart: 19 raw bits, five independent changes.
    for k in range(24):
        src=1<<k
        assert not b.reduce(src)[0]
    print('245760 joint cases; affine dimension including constant 25; cat inputs 0 91; outputs 0',out)
if __name__=='__main__':
    import json
    L,k=frames()
    check()
    Path(sys.argv[1]).write_text(json.dumps(dict(masks=axes,operators=list(map(name,axes)),basis=L.tolist(),squared_denominator=k,center=base,shear=mask),separators=(',',':'))+'\n')
