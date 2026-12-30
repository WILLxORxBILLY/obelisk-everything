"""Direct matrix calculations, independent of the receiver and its formulas."""
from fractions import Fraction as Q
from itertools import product
import csv

def transpose(a):
    return list(map(list,zip(*a)))


def diag(xs):
    return [[x if i==j else 0 for j in range(len(xs))] for i,x in enumerate(xs)]


def times(a,*xs):
    for b in xs:
        assert len(a[0])==len(b)
        a=[[sum(x*y for x,y in zip(r,c)) for c in transpose(b)] for r in a]
    return a


def sub(a,b):
    return [[x-y for x,y in zip(r,s)] for r,s in zip(a,b)]


def cp(w,keys):
    return [[Q(z,sum(t for j,t in zip(keys,w) if i==j)) if i==j else 0
             for j,z in zip(keys,w)] for i in keys]


def check(w):
    B=range(2)
    ai=[0,0,1,1]
    ki=[0,1,0,1]
    P=cp(w,ai)
    T=diag([1,-1,1,-1])
    W=diag(w)
    I=diag([1]*4)
    assert times(P,P)==P and times(T,T)==I
    assert times(transpose(P),W)==times(W,P)
    H=times(P,T,P)
    D=sub(P,times(H,H))
    L=times(sub(I,P),T,P)
    assert times(P,T,L)==D
    assert times(W,D)==times(transpose(L),W,L)
    n=sum(w)
    u=sum(a*sum(r) for a,r in zip(w,D))/n
    A=[w[0]+w[1],w[2]+w[3]]
    K=[w[0]+w[2],w[1]+w[3]]
    F=[[Q(w[2*a+k],A[a]) for k in B] for a in B]
    R=[[Q(w[2*a+k],K[k]) for a in B] for k in B]
    assert times(diag(A),F)==times(transpose(R),diag(K))
    for x in product(B,repeat=2):
        for y in product(B,repeat=2):
            assert times([x],diag(A),F,transpose([y]))==times([y],diag(K),R,transpose([x]))
    C=times(R,F)
    assert times(diag(K),C)==transpose(times(diag(K),C))
    assert times([K],C)==[K]
    p,q,z=Q(A[1],n),Q(K[1],n),Q(w[3],n)
    v=4*q*(1-q)-u
    lam=C[1][1]-C[0][1]
    assert lam==v/(4*q*(1-q))
    assert times(C,C)[1][1]-times(C,C)[0][1]==lam**2
    assert (times(F,R)==diag([1,1]))==all(w[j]*w[j+2]==0 for j in B)
    assert (times(R,F)==diag([1,1]))==all(w[i]*w[i+1]==0 for i in (0,2))
    if w==(5,1,3,3):
        assert times(F,R)[0]==[Q(9,16),Q(7,16)] and C[0]==[Q(17,24),Q(7,24)]
    # The projection onto product-coordinate readings commutes for these
    # positive 2x2 laws only at independence.
    if min(w)>0:
        Z=cp(w,ki)
        assert (times(P,Z)==times(Z,P))==(z==p*q)
    return u,v,lam


def sharp(ms,ps):
    assert sum(ps)==1 and min(ps)>=0 and all(abs(m)<=1 for m in ms)
    mu=sum(p*m for p,m in zip(ps,ms))
    a=1-abs(mu)
    v=sum(p*(m-mu)**2 for p,m in zip(ps,ms))
    gain=sum(p*abs(m-mu) for p,m in zip(ps,ms))/4
    actual=max(abs(sum(b*p*(m-mu) for b,p,m in zip(bs,ps,ms)))/2
               for bs in product((0,1),repeat=len(ms)))
    assert gain==actual and v/4<=gain
    if v<=a*a:
        assert 16*gain**2<=v
    else:
        assert 2*gain*(v+a*a)<=v*a
    return gain


tested=0
for w in product(range(4),repeat=4):
    if min(w[0]+w[1],w[2]+w[3],w[0]+w[2],w[1]+w[3])>0:
        check(w)
        tested+=1
with open('data/laws.csv') as f:
    for r,w in zip(csv.DictReader(f),[(5,1,3,3),(4,2,4,2),(3,3,5,1)],strict=True):
        assert check(w)==tuple(Q(r[k]) for k in ('U','V','cycle'))
print('weighted projections and adjoints',tested,'small tables and 3 presets')
for ms in product([Q(i,3) for i in range(-3,4)],repeat=3):
    sharp(ms,[Q(1,6),Q(1,3),Q(1,2)])
for i in range(6):
    d=Q(i,6)
    a,b=1-d,1+d
    for j in range(13):
        v=a*b*Q(j,12)
        assert sharp([1,d,-1],[v/(2*a),1-v/(a*b),v/(2*b)])==v/4
        if v>=a*a:
            assert sharp([1,d-v/a],[v/(v+a*a),a*a/(v+a*a)])==v*a/(2*(v+a*a))
    for j in range(7):
        t=a*Q(j,6)
        assert sharp([d+t,d-t],[Q(1,2)]*2)==t/4
print('gate bounds and equality controls passed')
# Compression by constant public value of a signed answer vs the 3-bit shift.
words=list(product(range(2),repeat=3))
S=[[int(x[1:]+x[:1]==y) for y in words] for x in words]
P=cp([1]*8,[x[0] for x in words])
I=diag([1]*8)
L=times(sub(I,P),S,P)
assert times(P,S,L)==diag([0]*8)
assert times(transpose(L),L)!=diag([0]*8)
assert times(S,S,S)==I and times(transpose(S),S)==I
# F18 comparison on binary profiles, (a,b) encoded (1,2).
def turn(a,x):
    return x^a if (((x>>1)&a)^((a>>1)&x))&1 else x
for a,b,x in product(range(4),repeat=3):
    assert turn(a,turn(b,turn(b,turn(a,x))))==x
    if turn(a,b)==b: assert turn(a,turn(b,x))==turn(b,turn(a,x))
assert turn(2,turn(1,2))==1 and turn(1,turn(2,2))==3
print('shift counterexample, noncommutation and reversed action passed')
