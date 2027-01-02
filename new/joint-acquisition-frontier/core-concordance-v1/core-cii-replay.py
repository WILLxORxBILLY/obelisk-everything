from fractions import Fraction as F
from itertools import product
from collections import Counter
T=(23,61,91,238,103,250,252,104)
S=(2,3,118,217,94,229,188,232)
I=tuple(1<<i for i in range(8))
def app(A,x):
    y=0
    while x:
        b=x&-x;y^=A[b.bit_length()-1];x^=b
    return y
def mul(A,B):return tuple(app(A,x) for x in B)
G=mul(T,S);H=mul(mul(T,G),mul(T,T));Z=mul(G,G);K=mul(G,H)
# Quaternion exact multiplication
one=(F(1),F(0),F(0),F(0)); i=(0,1,0,0);j=(0,0,1,0);k=(0,0,0,1)
def qm(x,y):
    a,b,c,d=x;e,f,g,h=y
    return (a*e-b*f-c*g-d*h,a*f+b*e+c*h-d*g,a*g-b*h+c*e+d*f,a*h+b*g-c*f+d*e)
p=(F(-1,2),)*4
def powr(x,r,mu,one):
    y=one
    for _ in range(r):y=mu(y,x)
    return y
def mpow(x,r):return powr(x,r,mul,I)
def qp(x,r):return powr(x,r,qm,one)
assert qp(p,3)==one
assert qm(qm(p,i),qp(p,2))==j and qm(qm(p,j),qp(p,2))==k
M={}
for a,b,c,d in product(range(2),range(2),range(2),range(3)):
    mat=mul(mul(mul(mpow(G,a),mpow(H,b)),mpow(Z,c)),mpow(T,d))
    quat=qm(qm(qm(qp(i,a),qp(j,b)),qp((-1,0,0,0),c)),qp(p,d))
    assert mat not in M;M[mat]=quat
assert len(M)==24 and len(set(M.values()))==24
for A,B in product(M,repeat=2):assert M[mul(A,B)]==qm(M[A],M[B])
assert all(sum(v*v for v in q)==1 for q in M.values())
# Every odd-sign orbit generates a rank-12 signed ledger; maps to all 24 Hurwitz units.
free=[x for x in range(256) if app(Z,x)!=x]
todo=set(free);orbits=[]
while todo:
    x=min(todo);o={app(g,x):q for g,q in M.items()}
    assert len(o)==24
    for A in M:
        for y,q in o.items():assert o[app(A,y)]==qm(M[A],q)
    assert all(o[app(Z,y)]==tuple(-v for v in q) for y,q in o.items())
    orbits.append(o);todo-=o.keys()
assert len(free)==192 and len(orbits)==8
# AND word recursion; no mixing of raw grade signs, only full transformation equality.
def inv(A):return next(B for B in M if mul(A,B)==I)
def comm(A,B):return mul(mul(mul(A,B),inv(A)),inv(B))
tests=0
for d in range(1,13):
    nontriv=G
    for _ in range(d-1):nontriv=comm(nontriv,T)
    assert nontriv not in [I,Z]
    for bits in product(range(2),repeat=d):
        A=G if bits[0] else I
        for bit in bits[1:]:A=comm(A,T if bit else I)
        assert A==(nontriv if all(bits) else I)
        tests+=1
print('24-group multiplication receipts',24**2,'free native grade orbits',len(orbits),'equivariance checks',8*24**2,'AND evaluations',tests)
# The independent central C2 of the V7 Borromean paper is supplied here
# by a native charged turn (not by identifying it with Q8 central Z).
rows=(22,41,73,134,97,146,148,104)
def B(x,y):
    v=0
    for i in range(8):
        if x>>i&1:v^=rows[i]
    return (v&y).bit_count()&1
a=64
C=tuple(x^(a if B(a,x) else 0) for x in I)
assert app(G,a)==app(H,a)==a and mul(C,G)==mul(G,C) and mul(C,H)==mul(H,C) and mul(C,C)==I
native={}
for alpha,c,b,a0 in product(range(2),repeat=4):
    el=mul(mul(mul(mpow(C,alpha),mpow(Z,c)),mpow(G,a0)),mpow(H,b))
    lab=8*alpha+4*c+2*b+a0 # G label 1, H label 2, GH label 3
    assert el not in native;native[el]=lab
assert len(native)==16
invnat={v:k for k,v in native.items()}
mt=[[native[mul(invnat[u],invnat[v])] for v in range(16)] for u in range(16)]
xx=[u&1 for u in range(16)];yy=[(u>>1)&1 for u in range(16)];aa=[u>>3 for u in range(16)]
for u,v in product(range(16),repeat=2):
    for bit in [xx,yy,aa]:assert bit[mt[u][v]]==bit[u]^bit[v]
def coc(g,h,k,l):return xx[g]&xx[h]&yy[k]&aa[l]
for g,h,k,l,m in product(range(16),repeat=5):
    assert not (coc(h,k,l,m)^coc(mt[g][h],k,l,m)^coc(g,mt[h][k],l,m)^coc(g,h,mt[k][l],m)^coc(g,h,k,mt[l][m])^coc(g,h,k,l))
print('native Q8 x C2 isomorphism',len(native),'cocycle parity identities',16**5)
