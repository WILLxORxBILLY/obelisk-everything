"""Exact 42 point compression-Gram checks via realification, in the Pauli reader basis."""
from itertools import product,combinations_with_replacement
from fractions import Fraction as Q
from replay import G,W,base,one,gram,Mat
import sys
if not __debug__:raise SystemExit("assertions required")

def pair(M,N):return M*N+N*M
def gamma(u):return sum((a*B for a,B in zip(u,G)),0*one)
for i,j in combinations_with_replacement(range(5),2):
    assert pair(G[i],G[j])==2*int(i==j)*one
for B in W:
    for T in G:
        assert all(gram(A,pair(B,T))==0 for A in base[:6])
    for C in W:
        T=pair(B,C)
        assert 8*T==sum((gram(T,A)*A for A in base[:6]),0*one)
print('PASS Clifford, anticommutator and common Z squared identities')

words=[tuple(h*int(i==j) for i in range(5)) for j in range(5) for h in [1,-1]]
cubes=list(product([1,-1], repeat=5))
assert 141421**2<2*10**10<141422**2
unit=Mat([[int(i==j) for j in range(15)] for i in range(15)])
rows=[]
for frame in [words,cubes]:
    L=2 if frame is words else 4
    q=L-1
    lower=Q(2,3) if frame is words else Q(1)
    for site in frame:
        E=[v for v in words if 1+2*sum(x*y for x,y in zip(site,v))==q]
        assert len(E)==(8 if frame is words else 5)
        Ns=[tuple(x-q*y for x,y in zip(site,v)) for v in E]
        for N,v in zip(Ns,E):
            assert 2*gamma(N)**2==(L*L)*one
            assert 2*sum(x*y for x,y in zip(N,v))==-L
        mats=[gamma(N) for N in Ns]
        B=base[1:]
        A=Mat([[L**2*len(Ns)*gram(r,s)+2*sum(gram(t*r,t*s) for t in mats) for r in B] for s in B])
        D=Mat([[-L*sum(gram(t,pair(r,s)) for t in mats) for r in B] for s in B])
        assert A==A.transpose() and D==D.transpose()
        # P=(I-sqrt(2) G(N)/L)/2. Real trace doubles complex trace.
        nulls=[]
        for h in (141421,141422):
            T=lower.denominator*(100000*A+h*D)-100000*8*L**2*lower.numerator*unit
            c=(-T).charpoly().coeffs()
            assert len(c)==16 and min(c)>=0
            nulls.append(next(i for i,a in enumerate(c) if a))
        rows.append(('W' if frame is words else 'C',''.join('+' if i>0 else '-' if i<0 else '0' for i in site),len(E),lower,*nulls))
print('PASS',len(rows),'contact Grams,',sum(v[2] for v in rows),'projectors, rank 15 each stacked family')
out='frame,site,edges,gram_floor,nullity_low,nullity_high\n'+''.join(','.join(map(str,row))+'\n' for row in rows)
if sys.argv[1:]==['--write']:open('contacts.csv','w').write(out)
assert open('contacts.csv').read()==out

# Adversarial input to the determinant-free relaxation.
w,s=Q(19,20),Q(9,10)
A=10*w*w+s-1
assert A==Q(357,40)<9 and 10*w*w>9 and 2*s<4
assert Q(63,100)**2 < Q(2,5) < Q(64,100)**2
for sign in (1,-1):
    B=s*(Q(6,5)-sign*(Q(63,100) if sign>0 else Q(64,100)))
    H=(1+2*sign*w)**2
    assert H+B<A and H<A
    assert max(A,H,10*H-9*A+10*B,6*H-5*A+6*B,4*H-3*A)==A
assert 0==A-A<Q(2,5)*3*s
print("PASS fake relaxed cost",A/10,"< 9/10, forbidden by determinant")
