"""Bidirectional exact synthesis. Only target changes. Controls are actors, never decoded."""
from itertools import product
from native import E
def pair(a,b):return sum((row&b).bit_count() for i,row in enumerate(E) if a>>i&1)%2
tab=[bytes(t^(a if pair(a,t) else 0) for t in range(256)) for a in [1<<i for i in range(8)]]
def solve(k):
    rows=list(product([1,2],repeat=k+1))
    src=bytes(r[-1] for r in rows)
    dst=bytes(r[-1]^(3 if all(v==2 for v in r[:-1]) else 0) for r in rows)
    def moves(s):
        for j,f in enumerate(tab):yield s.translate(f),'abcdefgh'[j]
        for j in range(k):
            stride=2**(k-j)
            yield b''.join(s[i:i+stride].translate(tab[i//stride%2]) for i in range(0,len(s),stride)),'XYZ'[j]
    L,R={src:''},{dst:''};l,r=[src],[dst]
    levels=[]
    while l:
        levels.append(len(l))
        future=[]
        for a in l:
            for b,c in moves(a):
                if b in L:continue
                L[b]=L[a]+c
                if b in R:
                    w=L[b]+R[b][::-1]
                    if len(levels)%2==0:w=w[::-1]
                    s=src
                    for z in w:s=next(v for v,t in moves(s) if z==t)
                    assert s==dst
                    return dict(word=w,frontier=levels)
                future.append(b)
        l,r=r,future
        L,R=R,L
    raise AssertionError
if __name__=='__main__':
    import json
    print(json.dumps([solve(k) for k in range(3)],indent=1))
