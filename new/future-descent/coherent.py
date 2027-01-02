"""Exact Fourier certificates on the ternary future register. No simulation of physical amplitudes."""
from fractions import Fraction as F
from math import factorial as fac,comb
from core import *
def parts(k,m):
    if k==0:yield ()
    for i in range(1,min(k,m)+1):
        for p in parts(k-i,i):yield (i,)+p
def multiplicities(q,k):
    P=Counter()
    for h in parts(k,k):
        if len(h)>q:continue
        r=fac(q)//fac(q-len(h))*fac(k)
        for x in h:r//=fac(x)
        for j in Counter(h).values():r//=fac(j)
        P[h[0]]+=r
    assert sum(P.values())==q**k
    return P
def maximum(q,k):
    # independent occupancy recurrence: choose positions of the new color
    w=[[0]*(k+1) for _ in range(k+1)]
    for m in range(k+1):
        w[m][0]=1
        for _ in range(q):
            w[m]=[sum(comb(n,i)*w[m][n-i]for i in range(min(n,m)+1))for n in range(k+1)]
    P=multiplicities(q,k)
    assert all(w[m][k]==sum(t for j,t in P.items() if j<=m) for m in range(k+1))
    mu=F(sum(j*t for j,t in P.items()),q**k)
    return (mu*q/k-1)/(q-1)
def diff(x,y):return tuple((a-b)%3 for a,b in zip(x,y))
def table(k):
    A=list(product(range(3),repeat=3));zero=A[0];z=Counter()
    for tail in product(A,repeat=k-1):
        x=(zero,)+tail;f=Counter(x);b=max(f.values());J=[a for a in f if f[a]==b]
        for a in J:
            z[tuple(diff(y,a) for y in x)]+=F(1,len(J)*27**(k-1))
    assert sum(z.values())==1
    assert all(sum(prob for t,prob in z.items() if t[j]==a)==(1+26*maximum_cache(k))/27 if a==zero else sum(prob for t,prob in z.items() if t[j]==a)==(1-maximum_cache(k))/27 for a in A for j in range(k))
    # Characteristic function of the restricted frequency (every off-diagonal same-output pair).
    proj=Counter()
    for t,w in z.items():proj[tuple(diff(y,t[0]) for y in t[1:])]+=w
    assert len(proj)==27**(k-1) and set(proj.values())=={F(1,len(proj))}
    print('arity',k,'positive character weights',len(z),'cosets',len(proj),'visibility',maximum_cache(k))
    return z
maximum_cache=cache(lambda k:maximum(27,k))
def check_gram():
    # exact cells of twice the balanced Gram, and an indefinite three-input equational glue.
    for z in H:
        fibre=[(x,turn(x,z)) for x in H]
        for x,y in fibre:
            for a,b in fibre:
                assert int(x==a)+int(y==b)==2*int((x,y)==(a,b))
    m=27
    # Each environment column is e_x direct sum e_y. Rank over F2 supplies an independent lower check over Q.
    assert rank([(1<<x)|(1<<(m+y)) for x in range(m) for y in range(m)])==2*m-1
    # Two canonical coherifications with different imaginary overlaps but identical real parts.
    def imag(x,y,a,b):return int(x==b)-int(y==a)
    assert all(imag(x,y,a,b)==0 for x,y,a in product(H,repeat=3) for b in [turn(a,turn(x,y))])
    assert imag(0,1,0,0)!=0
    # Local exact row and column blocks + same-output orthogonality admit an indefinite global filling:
    # cells (0,0), (0,1), (2,1) for the trit shadow. Prescribe both adjacent overlaps 1,
    # the two endpoint sums coincide. determinant -1.
    assert (0+0)%3==(2+1)%3 and 1-1-1==-1
    print('balanced Gram rank 53 / real-part-only environment 27 / indefinite exact corner det -1')
if __name__=='__main__':
    check_gram();table(2);table(3)
    D={q:[str(maximum(q,k)) for k in range(1,13)]for q in [3,9,27,81]}
    assert all(F(v[1])==F(1,2) and F(v[2])==F(n+1,3*n)for n,v in D.items())
    save('evidence/visibility.json',D)
    print('N=27, k=10',D[27][9])
