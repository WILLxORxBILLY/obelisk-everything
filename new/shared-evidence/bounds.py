"""Finite exact fractional envelopes and local comparison game."""
from fractions import Fraction as R
from slices import *
from math import prod
def comp(n,d):
    if d==1:yield (n,);return
    for k in range(n+1):
        for b in comp(n-k,d-1):yield (k,)+b
bases=[I for I in itertools.combinations(range(8),4) if total(I)]
assert len(bases)==56
def detectors(L):return sum(prod(L[i] for i in I) for I in bases)
def envelope(m):
    best=[0]*(m//2+1)
    witness=[None]*len(best)
    for L in comp(m,8):
        k=sum(L[4:])
        if k>m//2:continue
        h=detectors(L)
        assert 24*h*64<=21*m**4
        # Average along the first bit. Multiply masses by 2 to keep integral.
        assert 16*h<=detectors([v+L[j^1] for j,v in enumerate(L)])
        if best[k]<h:best[k]=h;witness[k]=L
    rows=[]
    for w in range(1,len(best)):
        k=max(range(w+1),key=best.__getitem__)
        L=witness[k];q=[pack(a>>i&1 for a in range(8) for _ in range(L[a])) for i in (2,1,0)]
        assert weight(q,m)<=w
        # Literal orthogonal switches, no affine criterion used by cube.
        A=axes(m);cnt=0
        for I in itertools.combinations(A,4):
            s=total(I);G=[a^(s if a in I else 0) for a in A]
            cnt+=cube(A,*q)^cube(G,*q)
        assert cnt==best[k]
        rows.append(dict(m=m,w=w,touched=cnt,sets=comb(m,4),query=q,hist=L))
    return rows
def minimax(h,t):
    # State counts remaining flips for all-attached and for each one-detached alternative.
    @cache
    def win(a,B,d):
        if a<0 or max(B)<0:return True
        if d==0:return False
        for b in set(B):
            if b<0:continue
            rest=list(B);rest.remove(b)
            yes=tuple(sorted(rest+[b-1]))
            no=tuple(sorted([v-1 for v in rest]+[b]))
            if win(a,yes,d-1) and win(a-1,no,d-1):return True
        return False
    n=h*(t+1)+t
    assert win(t,(t,)*h,n) and not win(t,(t,)*h,n-1)
    return n
def private(r):
    A=axes(r);J=list(itertools.combinations(A[:-1],3))
    for q in J:
        s=total(q)^A[-1];F=[x^s*dot(x,s) for x in A]
        assert [cube(F,*a) for a in J]==[int(q==a) for a in J]
if __name__=='__main__':
    data=[row for m in (4,5,6,7,8,9,10,12,16) for row in envelope(m)]
    print('finite envelope 8 and 16',[(v['m'],v['w'],v['touched'],v['sets']) for v in data if v['m'] in (8,16)])
    games=[[minimax(h,t) for t in range(4)] for h in range(1,7)]
    for r in range(4,14):private(r)
    print('local attachment exact minimax game h=1..6, s=0..3',games)
    Path('data/bounds.json').write_text(json.dumps(dict(games=games,panels=data),indent=1)+'\n')
