"""Exact GL(3,2) audit by integers. No external dependencies."""
from itertools import combinations
from fractions import Fraction
from pathlib import Path
def dot(x,y): return (x&y).bit_count()%2
V=range(1,8)
P=[(x,y)for x in V for y in V if dot(x,y)]
B=[t for t in combinations(V,3)if t[0]^t[1]^t[2]]
M=[[int(x in t and sum(dot(z,y)for z in t)==1)for x,y in P]for t in B]
A=[[int(sum(dot(y,z)for z in t)%2 and sum(dot(x,b)*flag for (_,b),flag in zip(P,row))%2)
    for t,row in zip(B,M)]for x,y in P]
def mul(X,Y):
    cols=list(zip(*Y))
    return [[sum(a*b for a,b in zip(r,c))for c in cols]for r in X]
def shift(H,d):return [[x-d*(i==j)for j,x in enumerate(row)]for i,row in enumerate(H)]
def det(H):
    h=[list(map(Fraction,r)) for r in H]
    d=1
    for i in range(len(h)):
        j=next(j for j in range(i,len(h))if h[j][i])
        h[i],h[j]=h[j],h[i]
        d*=h[i][i]*(1 if i==j else -1)
        for k in range(i+1,len(h)):
            z=h[k][i]/h[i][i]
            h[k]=[x-y*z for x,y in zip(h[k],h[i])]
    return d
def certificate():
    # Difference of two inverse rows. Each linear equation is one basis.
    w=[i-j for i,j in zip(A[P.index((1,1))],A[P.index((2,2))])]
    lines=['import Std','namespace Incidence','open Lean.Grind',
           '-- Each hypothesis is one transported basis, in incidence.py order.',
           'theorem collapse {R : Type} [CommRing R]',
           '    ('+' '.join('x'+str(i) for i in range(28) if i!=12)+' t : R)']
    for k,(r,c) in enumerate(zip(M,w)):
        if c:
            lines+=['    (b'+str(k)+' : '+' + '.join('x'+str(i)for i,x in enumerate(r)if x)+' = t)']
    for s,name in [(1,'u'),(-1,'v')]:
        lines+=['    -- '+name+' uses '+', '.join('b'+str(i)for i,c in enumerate(w)if c==s)]
    lines+=['    : 2 * (x0 - x4) = 0 := by','  grind','#print axioms collapse','end Incidence']
    return '\n'.join(lines)+'\n'
if __name__=='__main__':
    assert len(B)==len(P)==28 and all(sum(r)==3 for r in M+list(zip(*M)))
    assert mul(A,M)==[[1+2*(i==j)for j in P]for i in P]
    H=mul(list(zip(*M)),M)
    poly=mul(mul(shift(H,9),shift(H,4)),shift(H,1))
    assert any(map(any,poly))
    assert mul(poly,shift(mul(shift(H,3),shift(H,3)),8))==[[0]*28 for _ in P]
    print('basis incidence',len(P),'det',det(M),'AM=J+2I')
    assert abs(det(M))==768
    print('spectrum lies in {1,4,9,3±sqrt(8)}, irrational pair present')
    assert all(sum(row)==10 for row in A)
    for k in range(28):
        for l in range(28):
            if k!=l: assert any(a!=b for a,b in zip(M[k],M[l]))
    assert Path('Incidence.lean').read_text()==certificate()
    print('Lean reduction matches integer incidence')
    # Breaking a prescribed incidence invalidates the inverse
    bad=[r[:] for r in M];bad[0][0]=0
    assert bad!=M and mul(A,bad)!=mul(A,M)
    assert det([r[1:]for r in shift(H,9)[1:]])!=0
    assert sum(H[i][i]for i in range(28))==84 and sum(x*x for r in H for x in r)==420
    diff=[i-j for i,j in zip(A[0],A[4])]
    assert [diff.count(i)for i in (1,-1,0)]==[9,9,10]
    assert mul([diff],M)==[[2*((j==0)-(j==4))for j in range(28)]]
    def xor3(a,b,c): return a^b^c
    centers=[(xor3(*b),xor3(*(y for (_,y),v in zip(P,r) if v)))for b,r in zip(B,M)]
    assert sorted(centers)==P
    for (x,y),r in zip(centers,M):
        assert r==[int(x!=u and y!=v and dot(x,v) and dot(u,y)) for u,v in P]
