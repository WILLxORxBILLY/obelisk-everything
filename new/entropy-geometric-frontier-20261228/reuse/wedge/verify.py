"""Exact wedge, conditional record and rank-six controls. Python standard library."""
from collections import Counter
from itertools import combinations, product
from fractions import Fraction as Q
from pathlib import Path
import json, hashlib
if not __debug__: raise RuntimeError('enable assertions')
root=Path(__file__).resolve().parents[2]
def frames(r,a=()):
    if len(a)==r:
        yield a
    else:
        for v in range(a[-1]+1 if a else 1,1<<r):
            if parity(v) and not any(parity(v&w) for w in a):
                yield from frames(r,a+(v,))
def parity(x):return x.bit_count()%2
def C(F,x,y,z):return sum(parity(v&x)*parity(v&y)*parity(v&z) for v in F)%2
panel=[(1,2,4),(3,5,8),(3,5,16),(3,9,17),(5,9,17)]
def code(F):
    return sum(C(F,*q)<<i for i,q in enumerate(panel))
def spectrum(f):
    return tuple(sum((-1)**(v^parity(i&j)) for i,v in enumerate(f)) for j in range(32))
fs=sorted(frames(6),key=code)
assert list(map(code,fs))==list(range(32))

def rank(rows):
    # The nonzero pivot product below is a signed full minor (up to column order).
    basis=[]
    det=Q(1)
    for r in rows:
        r=list(map(Q,r))
        for i,v in basis:
            if r[i]:r=[x-r[i]*y for x,y in zip(r,v)]
        if any(r):
            i=next(k for k,u in enumerate(r) if u)
            det*=r[i]
            basis.append((i,[x/r[i] for x in r]))
    return len(basis),abs(det)

queries=[(x,y,z) for x in range(1,32) for y in range(x+1,32) if x^y>y
         for z in range(y+1,32) if min(z^x,z^y,z^x^y)>z]
rows=[[1]*32]+[[(-1)**C(F,*q) for F in fs] for q in queries]
assert len(queries)==155 and rank(rows)==(32,2**60)
f=tuple(C(F,1,6,26) for F in fs)
assert [(i,a) for i,a in enumerate(spectrum(f)) if a]==[(1,16),(7,16),(25,16),(31,-16)]
print('32 rank-six frames, five-bit code bijection. Real rank 32 via absolute minor',2**60)
print('C(1,6,26) signed Walsh sums: 1:+16, 7:+16, 25:+16, 31:-16.')
def signs(x):return [(-1)**(x>>i&1) for i in range(5)]
for x in range(32):
    a,b,c,d,e=signs(x)
    assert (-1)**f[x]==a*(1+b*c+d*e-b*c*d*e)//2
for theta in (Q(-1,2),Q(0),Q(3,5)):
    w=[(1+theta*(-1)**parity(i))/32 for i in range(32)]
    assert sum(w)==1 and min(w)>0
    assert all(sum(p*(-1)**parity(i&j) for i,p in enumerate(w))==0 for j in range(1,31))
    assert sum(p*(-1)**f[i] for i,p in enumerate(w))==-theta/2
print('Positive tilted priors agree on all proper coordinate marginals. Later signed mean = -theta/2.')

def shape(ps):
    # Inputs p_i are error probabilities. Chosen so sum/difference coordinates
    # have rational amplitudes c_i, s_i. Integer powers use no tolerances.
    from math import prod
    n=len(ps)
    x=[a*a for a,b in ps]
    q=[2*a*b for a,b in ps]
    assert all(a*a+b*b==1 for a,b in ps)
    masses=[prod((1-p if i>>j&1 else p) for j,p in enumerate(x)) for i in range(1<<n)]
    return masses,prod(q)/2**n
def noisy(params):
    from math import prod
    assert len(params)==5
    d=[2*c*s for c,s in params]
    bsc=[(1-e)/2 for e in d]
    a,b,c=d[0],d[1]*d[2],d[3]*d[4]
    # Enumerate every posterior, including sign changes of its Bayes rule.
    dist=[prod((p if i>>j&1 else 1-p) for j,p in enumerate(bsc)) for i in range(32)]
    means=[sum(dist[i^r]*(-1)**f[i] for i in range(32)) for r in range(32)]
    assert sum(v*v for v in means)/32==a*a*(1+b*b)*(1+c*c)/4
    classical=Q(1,2)+sum(abs(v) for v in means)/64
    assert classical==Q(1,2)+a/4*max(1,(1+b)*(1+c)/2)
    # Complement blocks for the two pairs of bits.
    R,dB=shape(params[1:3])
    S,dC=shape(params[3:5])
    L=dB*dC
    trace=Q(0)
    for s,t in product(range(2),repeat=2):
        m=[R[i]*S[j] for i,j in product((s,s^3),(t,t^3))]
        assert sum(l/(l+L) for l in m)==2
        # Direct rank-one update check on the four by four matrix.
        mB=[[R[s],-dB],[-dB,R[3^s]]]
        mC=[[S[t],-dC],[-dC,S[3^t]]]
        block=[[mB[i//2][j//2]*mC[i%2][j%2] for j in range(4)] for i in range(4)]
        assert rank(block)[0]==1 and all(block[i][i]==m[i] for i in range(4))
        v=[r[0]/(l+L) for r,l in zip(block,m)]
        assert all((m[i]+L)*v[i]*2==sum(b*y for b,y in zip(block[i],v)) for i in range(4))
        trace+=sum(m)/2+2*L
    coherent=(1+a*trace)/2
    assert coherent==Q(1,2)+a*(1+b*c)/4
    assert coherent-classical==a/8*min(2*b*c,(1-b)*(1-c))>0
    keep=prod(u*u for u,v in params)
    assert Q(sum(prod((1 if (x^y)>>j&1==0 else u*u-v*v) for j,(u,v) in enumerate(params))
                 for x in range(32) for y in range(32)),1024)==keep
    return 1-keep,classical,coherent
# rational parameter t gives cos and sin of the half angle
def circle(t):return ((1-t*t)/(1+t*t),2*t/(1+t*t))
for k in (4,6,8,10):
    noisy([circle(Q(1,k))]*5)
noisy([circle(Q(1,k)) for k in (3,5,7,9,11)])
# epsilon 1/5 has c=3/sqrt(10), s=1/sqrt(10). Verify directly in
# the reported-sign basis with unnormalized integer tags (2,1).
Y=[(-1)**u for u in f]
vec=[[2**(5-(i^j).bit_count()) for j in range(32)] for i in range(32)]
M=[[sum(v[i]*v[j]*u for v,u in zip(vec,Y)) for j in range(32)] for i in range(32)]
den=32*5**5
assert (Q(1)+sum(Q(abs(r[i]),den) for i,r in enumerate(M)))/2==Q(13,20)
# A direct orthogonal involution realizes the optimum. Compute the
# positive and negative spectral subspaces from rational basis columns.
def kron(A,B):
    return [[a*b for a in row for b in line] for row in A for line in B]
def mat(A,B):
    return [[sum(x*y for x,y in zip(row,col)) for col in zip(*B)] for row in A]
def eye(n):return [[int(i==j) for i in range(n)] for j in range(n)]
def plus(A,B,k=1):return [[a+k*b for a,b in zip(r,t)] for r,t in zip(A,B)]
def trace(A):return sum(v[i] for i,v in enumerate(A))
def psd(A):
    while A:
        if any(r[i]<0 for i,r in enumerate(A)):return False
        J=[i for i,r in enumerate(A) if r[i]]
        if not J:return not any(any(r) for r in A)
        p=J[0]
        A=[[Q(A[i][j])-Q(A[i][p],A[p][p])*A[p][j] for j in range(len(A)) if j!=p]
            for i in range(len(A)) if i!=p]
    return True
# X_1 contributes an independent sign. Build the other 16 by 16
# signed mixture and verify its one possible negative eigenvalue, -81.
tail=[r[::2] for r in vec[::2]]
H=[[sum(v[i]*v[j]*u for v,u in zip(tail,Y[::2]))//4 for j in range(16)] for i in range(16)]
assert trace(H)==16*625//2
# Normalizing H by 16*625, lambda=(3/10)^4=81/10000.
assert rank(plus(H,eye(16),81))[0]==12
assert sum(r[i]>0 for i,r in enumerate(H))>=12
# The mean minus its negative-label terms is a rank-four subtraction.
assert len([y for y in Y[::2] if y<0])==4
assert psd(plus(H,eye(16),81))
assert M==kron(H,[[3,0],[0,-3]])
coh=(1+Q(6*(trace(H)+8*81),den))/2
assert coh==Q(2092,3125)
assert 1-Q(sum(sum(v)**2 for v in zip(*vec)),32**2*5**5)==1-Q(9,10)**5
print('Exact five-query optimum at epsilon=1/5: leakage 40951/100000, read 13/20, coherent',coh)
print('Checked all 32 by 32 signed decision entries, negative eigenspace and 5 heterogeneous or homogeneous controls.')

# Four-slot real Clifford generators via toggles and marks.
def gamma(v):
    n=1<<len(v)
    G=[[0]*n for _ in range(n)]
    for i,t in enumerate(v):
        for k in range(n):G[k^(1<<i)][k]+=(-1)**parity(k&((1<<i)-1))*t
    return G
def scale(A,k):return [[x*k for x in r] for r in A]
def transpose(A):return list(zip(*A))
I=eye(16)
for a in ([Q(1,2)]*4,[Q(x,5) for x in (1,2,2,4)]):
    u=[x*x for x in a]
    A=gamma(a)
    P=scale(plus(I,A),Q(1,2))
    assert mat(P,P)==P and trace(P)==8
    for X,Y in [([1,1,-1,-1],[1,-1,1,-1]),([1,1,1,-1],[-1,1,-1,-1]),
                ([1]*4,[1,1,1,-1]),([1,1,1,-1],[-1,-1,-1,1])]:
        avg=lambda z:sum(i*j for i,j in zip(u,z))
        B=gamma([i*j for i,j in zip(a,X)])
        C0=gamma([i*j for i,j in zip(a,Y)])
        dx=1-avg(X)**2
        dy=1-avg(Y)**2
        t=avg([i*j for i,j in zip(X,Y)])
        s=t-avg(X)*avg(Y)
        K=scale(mat(mat(P,plus(mat(B,C0),mat(C0,B),-1)),P),Q(1,2))
        assert mat(transpose(K),K)==scale(P,dx*dy-s*s)
        assert mat(mat(mat(P,B),plus(I,P,-1)),mat(B,P))==scale(P,dx)
        assert sum(u[i]*u[j]*(X[i]-X[j])*(Y[i]-Y[j]) for i,j in combinations(range(4),2))==s
        assert trace(mat(P,mat(mat(B,C0),mat(B,C0))))==8*(2*t*t-1)
        if dx:
            r=0
            for y in (-1,1):
                b=[int(i==y) for i in X]
                r+=avg(b)*(1-(avg([i*j for i,j in zip(b,Y)])/avg(b))**2)
            assert dx*r==dx*dy-s*s
print('Clifford generators and compressed commutator tested directly at 8 joint laws including singular controls.')
def pinned(path,digest):
    source=(root/path).read_bytes()
    assert hashlib.sha256(source).hexdigest()==digest
    return json.loads(source)
r=pinned('capture/rig.json','544f098041ce9fdb188cb6421974fc974118c41ea4d0c90ecbaa724eb59145d9')
s=list(map(int,pinned('cycle/native/words.json','d487c75e0bf21b5f06f79de00a30e6721fca28e353a77d16d557e998593ff0d8')['trace']))
X=[sum(s[(i+j)%512] for j in (0,4,6,10))%2 for i in range(512)]
assert X==r['sign']
for i,z in enumerate(r['series']):
    t=Q(sum((-1)**(x^y) for x,y in zip(X,z['bits'])),512)
    assert sum(z['bits'])==sum(X)==256 and t==1-Q(i,128)
    if i==18:
        assert t==Q(55,64) and 2*t*t-1==Q(977,2048)
        assert (1-t*t)/2==Q(1071,8192)
        assert (1-t*t)*4/294==Q(51,14336)
print('All 129 sites. At 55/64 the Clifford fourth return is 977/2048, signed return 1, counted sharp leakage 51/14336.')
