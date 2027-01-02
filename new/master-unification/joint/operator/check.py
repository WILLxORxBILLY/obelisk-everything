"""Independent matrix and rational checks of the operator proof."""
import itertools as it
import numpy as np
from fractions import Fraction as Q
from math import floor
assert __debug__
def power(M,n):
    A=np.array([[1]])
    for _ in range(n):A=np.kron(A,M)
    return A
def span(I):
    return range(1<<I)
def trace_out(A,n,k):
    d=2**(n-k)
    return A.reshape(2**k,d,2**k,d).trace(axis1=1,axis2=3)
def eq(a,b):assert np.array_equal(a,b)
I=np.eye(2,dtype=int)
X=np.array([[0,1],[1,0]])
Z=np.diag([1,-1])
J=[I,X,Z,Z@X]
def chi(a,b):return 1-2*(((a>>1)&b)^((b>>1)&a))
def bell(b):
    v=J[b].reshape(4)
    return np.outer(v,v)
for n in [2,4,6]:
    for b in range(4):
        # Four times the exact sector projection, in chronological share order.
        H=sum(chi(a,b)*power(A,n) for a,A in enumerate(J))
        eq(H@H,4*H)
        assert H.trace()==2**n
        for k in range(n):
            R=4**(k//2)
            target=np.eye(2**k,dtype=int)
            eq(trace_out(H,n,k),target*(2**(n-k)))
            # Sector-supported positive rank-one operators, non-diagonal included.
            u=H@(np.arange(2**n,dtype=int)**2+1)
            G=trace_out(np.outer(u,u),n,k)
            for A in J:eq(power(A,k)@G,G@power(A,k))
            if k%2:
                h=2**(k-1)
                # Every eigenspace contains the collective X pair. Check by
                # reordering basis into parity-zero and its collective flip.
                zero=[i for i in span(k) if i.bit_count()%2==0]
                L=zero+[i^(2**k-1) for i in zero]
                M=G[L][:,L]
                eq(M[:h,:h],M[h:,h:])
                eq(M[:h,h:],M[:h,h:]*0)
            # Test every matched tuple of Bell labels against the global sector.
            for labels in it.product(range(4),repeat=k//2):
                P=np.array([[1]])
                for l in labels:P=np.kron(P,bell(l))
                P=np.kron(P,power(I,n-2*len(labels)))
                eq(P@H,H@P)
                assert (P@H).trace()*R==H.trace()*2**len(labels)
    print('PASS d=2,',n,'shares, all sectors, proper prefix reductions, parity pairing and every Bell tuple')
for r in [1,2,4,8,16]:
    # Extreme meter distributions on r atoms give exact equal-prior risk.
    for s in (Q(i,8) for i in range(4*r+1)):
        x=[min(1,max(0,s-i)) for i in range(r)]
        y=[1-z for z in x]
        # Maximise tr P(X-Y) over ranks. Maximal value on any given
        # coordinate subset follows by filling its entries before the rest.
        D=max(2*(min(h,s)-max(0,h-s))-(2*s-r) for h in range(r+1))
        dist=min(abs(s-h) for h in range(r+1))
        assert sum(abs(a-b) for a,b in zip(x,y))==D==r-2*dist
        if r>1:
            eps=s/r
            for p in [eps,1-eps]:
                for t in [max(0,1-r*(1-p)),min(1,r*p)]:
                    z=(r*p-t)/(r-1)
                    assert 0<=z<=1
                    assert t+(r-1)*z==r*p
print('PASS exact equal-prior risk and response edge constructions')
def raw(A,alpha,D,L,g):
    best=Q()
    for mask in range(1,1<<g):
        v=[(1-alpha)*A/g+alpha*L*(mask>>i&1) for i in range(g)]
        if not sum(v): continue
        best=max(best,sum(abs(x/sum(v)-Q(1,g)) for x in v)/2)
    return best
for L in [32,64,128,256]:
    D=256
    g=D//L
    for a in range(17):
        alpha=Q(a,16)
        ans=max(alpha*j*L*(1-Q(j,g))/((1-alpha)*120+alpha*j*L) for j in range(1,g+1))
        assert ans==max(raw(A,alpha,D,L,g) for A in [120,136])
        if a==16:assert ans==1-Q(1,g)
    print('PASS L',L,'all group subsets at 17 amplitudes')
for r in [1,2,4,8,16]:
    for e in [Q(i,16) for i in range(9)]:
        for delta in [Q(i,8) for i in range(9)]:
            u=floor(min(r*e,r*delta/(2*(1-e))))
            possible=[]
            for a in range(r+1):
                for b in range(r-a+1):
                    feasible=True
                    for p in [e,1-e]:
                        left=r*p-b
                        if not 0<=left<=r-a-b or a*p+b*(1-p)+abs(left-(r-a-b)*p)>r*delta:
                            feasible=False
                    if feasible:possible.append(a+b)
            assert max(possible)==2*u
print('PASS trace-tolerant herald optimum, 405 small spectra')
