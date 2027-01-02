from itertools import combinations,product
from fractions import Fraction as F
from math import comb
import sympy as s
assert __debug__

def edge(i,j):return (i^j).bit_count()==2
N={i for i in range(32)if i.bit_count()%2==0}
C=[{i for i in N if (i^x).bit_count()==1}for x in set(range(32))-N]
def seed(A):
    pairs=sum(edge(i,j) for i,j in combinations(A,2))
    return pairs>=5
def close(A):
    while True:
        inc={i for i in N-A if any(map(seed,combinations([j for j in A if edge(i,j)],4)))}
        if not inc:return A
        A=A|inc
n=0
for K in C:
    for L in C:
        if len(K&L)!=2:continue
        for A in combinations(K-L,2):
            for B in combinations(L-K,2):
                assert close((K&L)|set(A)|set(B))==N
                n+=1
    for j in N-K:
        if sum(edge(i,j)for i in K)==3:assert close(K|{j})==N
assert n==1440
print(n,"ordered six-anchor patterns force D")
d=0
for i in N:
    for j in N:
        if i!=j and edge(i,j):continue
        Y={i,j}
        cover=[K for K in C if not K&Y]
        done=[cover[0]]
        for K in done:
            done.extend(L for L in cover if L not in done and len(K&L)==2)
        assert set().union(*done)==N-Y
        assert len(done)==len(cover)
        assert all(any(L&Y=={k} for L in C)for k in Y)
        if i!=j:
            sites=N-Y
            assert all(edge(k,i) or edge(k,j) for k in sites)
            face={k for k in sites if (i^k)&(~(i^j)&31)}
            assert len(face)==8
            choices=[{a for a in face if edge(a,k)}for k in sites-face]
            assert all(len(S)==4 for S in choices)
            assert all(len(A&B) in (0,2) for A,B in combinations(choices,2))
            assert all(len([x for x in sites-face if edge(k,x)])>0 for k in sites-face)
        d+=1
print(d,"singular deletion patterns")
I=s.eye(2);X=s.Matrix([[0,1],[1,0]]);Y=s.Matrix([[0,-s.I],[s.I,0]]);Z=s.diag(1,-1)
G=[s.kronecker_product(a,b)for a,b in [(X,I),(Y,I),(Z,X),(Z,Y),(Z,Z)]]
I=s.eye(4)
from sympy import sqrt as r
def M(v):return sum((x*g for x,g in zip(v,G)),s.zeros(4))
def clean(A):return A.applyfunc(lambda q:s.expand(q))
def contact(a,b):
    X,t=a;Y,u=b
    C=clean(X*Y-t*u*I)
    return clean(C*C)==s.zeros(4)
def check(T,E,name):
    for X,t in T.values():
        assert X.trace()==4 and X==X.H and s.expand(X.det(method='domain-ge')-t**4)==0
    assert all(contact(T[i],T[j])for i,j in E)
    print(name,len(E),"exact full matrix equations")
W={(i,u):(I+G[-1]+r(2)*u*G[i],r(2)) for i,u in product(range(4),[1,-1])}
P=(I-G[-1])/2
a,b=[j for j in range(4)if P[j,j]==1]
W[4,1]=(4*I[:,a]*I[a,:],s.Integer(0))
W[4,-1]=(5*I[:,a]*I[a,:]-I[:,b]*I[b,:],s.Integer(0))
check(W,[(i,j)for i,j in combinations(W,2) if i[0]!=j[0]],'W')
assert not contact((4*I[:,0]*I[0,:],s.Integer(0)),W[0,1])
u=s.Matrix([1]*5)/r(5)
D={}
for i in N-{0}:
    v=s.Matrix([1-2*((i>>j)&1)for j in range(5)])/r(2)
    z=v.dot(u)
    f,g=(1,2*r(15)/5)if edge(i,0)else(-s.Rational(3,7),8*r(15)/35)
    c=5*r(10)/14;h=3*r(6)/14
    assert s.expand(c*z+h*r(6)/2-f)==s.expand(h*z+c*r(6)/2-g)==0
    D[i]=(clean(I+M(v+(f-z)*u)),g)
P=clean((I-M(u))/2)
D[0]=(8*P[:,0]*P[0,:]/(2*P[0,0]),s.Integer(0))
D[0]=(D[0][0].applyfunc(s.radsimp).applyfunc(s.expand),s.Integer(0))
check(D,[(i,j)for i,j in combinations(D,2)if edge(i,j)],'D')
from fractions import Fraction as F
# Two orthogonal rank-one sites in a single fiber.
p=lambda u,v:F(86,100)*(u*u+v*v)/4-F(72,100)*F(u+v,4)**2
assert 0<p(4,4)==4<p(16,0)/2
print('Split pair loss',p(0,0)-4,'full iid surplus',p(16,0)/2-4,'noncontact rejected')
