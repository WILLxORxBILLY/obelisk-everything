"""Run with python3 -I check.py. Exact unless marked numerical."""
from itertools import product, permutations, combinations
from fractions import Fraction as F
from math import factorial as fac, log2, sin, pi, comb
import numpy as np

assert __debug__
def kw(n):
    m=2**n
    # Row bit strings in LSB-first order. Transpose of source, scalar removed.
    def sh(i): return (i>>1)|((i&1)<<(n-1))
    a=np.array([[(-1)**((j&(i^sh(i))).bit_count()) for j in range(m)] for i in range(m)],dtype=np.int64)
    eye=np.eye(m,dtype=np.int64)
    plus=eye+eye[::-1]
    shift=eye[[sh(i) for i in range(m)]]
    assert np.array_equal(a.T@a,m*plus) and np.array_equal(a@a.T,m*plus)
    assert np.array_equal(a@a,m*plus@shift)
    assert np.array_equal(a@plus@a.T,2*m*plus)
    assert not (a@(eye-eye[::-1])).any()
    if n<=5:
        # Full matrix-unit test, unconstrained parity. HS basis norms sqrt(2).
        b=np.eye(m//2)
        blocks=[np.kron(np.eye(2),np.outer(x,y)) for x in b for y in b]
        M=np.stack([(a@K-K@a).ravel() for K in blocks],1)/(2*m)**.5
        ev=np.linalg.eigvalsh(M.T@M)
        gap=2*sin(pi/(4*n-4))
        assert abs(ev[0])<1e-11 and abs(ev[1]-gap**2)<1e-11
        print("numerical commutator",n,round(ev[1]**.5,10))
for n in range(2,9):kw(n)
print("exact signed matrix products, N=2..8")
# F2^2 twisted example. x⊕x' closes the word.
def c(x,y): return ((x&1)*(y>>1))^((x>>1)*(y&1))
def phase(x,y,u,v): return (-1)**(c(x,v)^c(y,u))
G=range(4)
for x,y,u,v,a,b in product(G,repeat=6):
    assert phase(x,y,u,v)*phase(x^u,y^v,a,b)==phase(u,v,a,b)*phase(x,y,u^a,v^b)
assert all(phase(i,j,i,j)==1 for i,j in product(G,repeat=2))
W=[(1,0),(0,2),(0,0)]
R=[[phase(x,y,u,v) for y,v in W]for x,u in W]
assert R==[[1,-1,1],[-1,1,1],[1,1,1]]
assert sum(R[0][j]*(R[1][(j+1)%3]*R[2][(j+2)%3]-R[1][(j+2)%3]*R[2][(j+1)%3]) for j in range(3))==-4
print("4096 cocycle triples, two-site pass, three-site determinant -4")
# Exhaust subgroups of S3 x S3. Generate by adjoining elements.
G=list(permutations(range(3)))
M=[[G.index(tuple(x[z] for z in y)) for y in G] for x in G]
T=[[6*M[i//6][j//6]+M[i%6][j%6] for j in range(36)]for i in range(36)]
def gen(f,i):
    g=set(f)|{i}
    while True:
        h={T[x][y] for x in g for y in g}
        if h==g:return frozenset(g)
        g=h
q=[frozenset([0])]
seen=set(q)
counts={}
for f in q:
    for i in set(range(36))-f:
        h=gen(f,i)
        if h not in seen:
            q.append(h)
            seen.add(h)
    A=np.array([int(i in f)for i in range(36)]).reshape(6,6)
    keys={tuple(row)for row in A if any(row)}
    good=np.array_equal(A,A.T) and all(A[i,i] and np.array_equal(A[i],A[j]) for i,j in zip(*np.nonzero(A)))
    H=[i for i in range(6) if A[i,i]]
    K=[i for i in H if A[i,0]]
    assert good==all(A[i,j]==int(i in H and j in H and any(M[j][k]==i for k in K))for i,j in product(range(6),repeat=2))
    if good:
        r=len(keys)
        assert r*len(K)==len(H)
        assert np.array_equal(A@A,len(K)*A)
        counts[r]=counts.get(r,0)+1
print("S3 x S3 subgroups",len(seen),"valid by quotient order",counts)
# All binary tables, four distinct names allowed.
def latin(a):return all(a[i]!=a[i^j] for i in range(4) for j in [1,2])
def H(p):return -sum(float(x)*log2(float(x)) for x in p if x)
p=[F(3,4),F(1,4)]
z=[i*j for i in p for j in p]
L=[a for a in product(range(4),repeat=4) if latin(a)]
ans=[(H([sum(v for u,v in zip(a,z) if u==r) for r in range(4)]),len(set(a)))for a in L]
assert all((abs(h-H([F(5,8),F(3,8)]))<1e-10)==(k==2) for h,k in ans)
print(len(L),"Latin tables,",sum(k==2 for h,k in ans),"XOR relabelings at the numerical minimum")
def layer(p):
    return [(i+1)*(p[i]-(p[i+1] if i+1<len(p) else 0)) for i in range(len(p))]
laws=[list(map(lambda z:F(z,16),a))for a in product(range(17),repeat=3) if sum(a)==16 and a[0]>=a[1]>=a[2]]
for p,q in product(laws,repeat=2):
    a,b=layer(p),layer(q)
    for j in range(1,4):
        assert sum(x*y*min(F(1),F(j,max(i,l)))for i,x in enumerate(a,1)for l,y in enumerate(b,1))==sum(p[:j])*sum(q[:j])+j*sum(x*y for x,y in zip(p[j:],q[j:]))
def canonical(k,t):return [(k+t)/(k*(k+1))]*k+[(1-t)/(k+1)]
for k in range(2,6):
    p,q=canonical(k,F(1,2)),canonical(k,F(2,3))
    a=range(k+1)
    # Max over any two disjoint partial matchings via row subset DP.
    dp={(0,)*(k+1):F(0)}
    for x in p:
        ne={}
        for state,v in dp.items():
            for r in range(3):
                for J in combinations([j for j in a if state[j]<2],r):
                    y=tuple(t+(j in J) for j,t in enumerate(state))
                    ne[y]=max(ne.get(y,0),v+x*sum(q[j]for j in J))
        dp=ne
    bound=sum(canonical(k,F(1,3))[:2])
    assert max(dp.values())==bound-min(p[-1]*q[-1],(p[0]-p[-1])*(q[0]-q[-1]))
    gap=bound-max(dp.values())
    assert gap>0
    print("canonical capacity-two gap",k,gap)
print("layer prefix comparison",len(laws)**2,"pairs (all prefixes)")
print("numerical mod-three b,a",2*H([5/9,2/9,2/9])-H([11/27,8/27,8/27]),H([11/27,8/27,8/27])-H([5/9,2/9,2/9]))
def per(A):
    if not A:return 1
    return sum(x*per([r[:j]+r[j+1:]for r in A[1:]]) for j,x in enumerate(A[0]) if x)
a=F(1,2)
D=[[1,0,1,0],[0,0,0,1],[-a,a,1,1],[a,a,1,-1]]
assert per(D)==1 and per([r[2:]for r in D[2:]])==0
for i,j in product(range(2),repeat=2):
    assert per([r[:j]+r[j+1:]for h,r in enumerate(D) if h!=i])==(i==j)
print("Xu (13) all balanced port minors")
for n in range(2,13):
    b=sum(F((-1)**j*fac(n),fac(n-j)*n**j)for j in range(n+1))
    if n<=7:
        P=[[int(i==j)-F(1,n)for i in range(n)]for j in range(n)]
        assert per(P)==b
    if n<=4:
        # Expand Per(PXP) as a dictionary of commutative monomials.
        coeff={}
        for perm in permutations(range(n)):
            tmp={():F(1)}
            for i,j in enumerate(perm):
                ne={}
                for key,v in tmp.items():
                    for x,y in product(range(n),repeat=2):
                        t=tuple(sorted(key+(x*n+y,)))
                        ne[t]=ne.get(t,0)+v*P[i][x]*P[y][j]
                tmp=ne
            for t,v in tmp.items():coeff[t]=coeff.get(t,0)+v
        from math import prod
        assert sum(v*v*prod(fac(t.count(i))for i in set(t))for t,v in coeff.items())==fac(n)*b*b
    for l in range(n+1):
        assert F(fac(n+l)**2*comb(n,l)**2*fac(n-l),fac(n)**3)<=F((4*n**3)**l,fac(l)**2)
    print("retained square",n,b*b)
