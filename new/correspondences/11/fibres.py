from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from itertools import product,combinations
from collections import Counter
from functools import reduce
from operator import xor
from six import mul,W,seed,braid,read
forms={6:[36,20,11,4,2,1],8:[22,41,73,134,97,146,148,104]}
def lin(F,x):return reduce(xor,(v for i,v in enumerate(F) if x>>i&1),0)
def b(n,x,y):return (lin(forms[n],x)&y).bit_count()%2
def trace(n):
    c=list(map(int,Path('trace.txt').read_text().strip()))
    assert len(c)==512
    w=51 if n==6 else 204
    X=[sum(c[(i+j)%512]<<l for l,j in enumerate([0,4,2,8,6,10,1,3][:n])) for i in range(512)]
    h=[b(n,w,x) for x in X]
    assert h==[sum(c[(i+j)%512] for j in [0,4,6,10])%2 for i in range(512)]
    return X,h
def frame():
    def search(L,A):
        if len(L)==8:
            if reduce(xor,L)==204:return L
            return
        if len(A)<8-len(L):return
        for i,x in enumerate(A):
            z=search(L+[x],[y for y in A[i+1:] if b(8,x,y)])
            if z:return z
    return search([39,103],[x for x in range(256) if all(b(8,x,z) for z in [39,103,204])])
def adj(v,j):
    # v = ordered parent product mask, bit 8 is minus. Take plus contacts.
    a=v&255;m=a>>(2*j)&3
    return (v^(3<<(2*j) if m in [1,2] else 0)
            ^(((a.bit_count()-m.bit_count()+(m==3))%2)<<8))
def act(v,g,signed=True):
    for j in range(4):
        if (g>>j)&1:v=adj(v,j)
    return v if signed else v&255
def witt(H):
    L={frozenset([0])}
    for x in sorted(H):
        for A in list(L):
            B=A|{u^x for u in A}
            if all(mul(g,g)==0 for g in B):L.add(B)
    return max(L,key=len)
def check():
    F=frame();print('eight',F)
    assert len({lin(F,v) for v in range(256)})==256
    assert all(b(8,x,y) for x,y in combinations(F,2)) and reduce(xor,F)==204
    for n in [6,8]:
        X,h=trace(n);print(n,len(set(X)),sum(h))
    assert all(act(act(v,i),j)==act(v,mul(i,j)) for v,i,j in product(range(512),W,W))
    candidates={}
    for x in product(range(3),repeat=6):
        st=frozenset(i for i in W if read(braid(x,W[i]))==read(x))
        if 16 not in st:
            assert len(st)==2
            candidates[next(iter(st-{0}))]=x
    print('realized stabilizers',sorted(candidates))
    assert len(candidates)==10
    for signed in (False,True):
        freq=Counter();total=0;seen=set();orbits=0
        for v in range(512 if signed else 256):
            if v in seen:continue
            Y={act(v,i,signed) for i in W}
            seen.update(Y);orbits+=1
            H={i for i in range(16) if act(v,i,signed)==v}
            M=witt(H)
            need=2*len(H)//len(M)
            s=candidates[next(iter(M-{0})) if len(M)>1 else 1]
            lift={(act(v,i,signed),read(braid(s,W[i]))) for i in W}
            assert all(sum(y==t for y,r in lift)==need for t in Y)
            total+=len(lift);freq[need]+=len(Y)
        print('signed',signed,'orbits',orbits,'sheets by base point',sorted(freq.items()),'total',total)
    X,h=trace(8)
    perm={lin(F,v):v for v in range(256)}
    def price(x):
        H={i for i in range(16) if act(perm[x],i,False)==perm[x]}
        return 2*len(H)//len(witt(H))
    print('512 unsigned inherited prices',sorted(Counter((r,price(x)) for x,r in zip(X,h)).items()))
    for x in [7,39,103,71]:
        print(x,perm[x],b(8,204,x),price(x))
if __name__=='__main__':check()
