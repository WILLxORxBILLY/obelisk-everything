"""Rational inversion, algebraic obstruction, hybrid charts. No sampled data."""
import runpy
from pathlib import Path
from math import isqrt
globals().update({k:v for k,v in runpy.run_path(str(Path(__file__).with_name("panel.py"))).items() if not k.startswith('_')})
def Ls(s,t):return Q(s)/(1+Q(s)*t)
def total(c,t):
    return ((261+c)*Ls(1,t)+(17-c)*Ls(1,-t)+(8-c)*(Ls(Q(3,2),t)+Ls(Q(1,2),-t))
            +c*(Ls(Q(1,2),t)+Ls(Q(3,2),-t))) if c else 261*Ls(1,t)+17*Ls(1,-t)+8*(Ls(Q(3,2),t)+Ls(Q(1,2),-t))
def cost(p,q):return 1/Q(p)+1/Q(q)
def root(c):
    lo,hi=Q(1,6),Q(2,3)-Q(1,100000)
    assert total(c,lo)<294<total(c,hi)
    for _ in range(58):
        m=(lo+hi)/2
        if total(c,m)<294:lo=m
        else:hi=m
    assert total(c,lo)<294<total(c,hi) and hi-lo<Q(1,10**17)
    for t in [lo,hi]:
        for z in [Q(1),Q(1,2),Q(3,2)]:
            for w in [Q(1),Q(1,2),Q(3,2)]:
                assert cost(Ls(z,t),Ls(w,-t))==cost(z,w)
        assert Ls(Q(3,2),t)>Ls(Q(1,2),-t) and Ls(Q(3,2),-t)>Ls(Q(1,2),t)
        assert cost(2*Ls(1,t),Ls(1,-t))!=cost(2,1)
    return [str(lo),str(hi)]
def sqrtq(x):
    a=Q(isqrt(x.numerator),isqrt(x.denominator))
    assert a*a==x and a>0
    return a
def invert(c,raw,seq):
    d=chart(c);v=d['pure'];neg=261+c
    pure=[raw[i]for i in v]
    pos=[W.index(k)for k in I]
    def forward(i):
        a=raw[286+512*i:286+512*(i+1)]
        fl=raw[269+i if i<c else 17-c+i-c]
        n=[sum(x for k,x in enumerate(a) if b[(pos[k]+j)%512])+(fl if i<c else 0) for j in I]
        return n,fl+sum(a)-n[0]
    marked=[forward(i)for i in range(8)]
    p0,q0=pure[0],pure[neg]
    data=[cost(p0,pure[i]) if i>=neg else cost(pure[i],q0) for i in range(278) if i!=neg]
    data+=[cost(p0+pure[1],q0)]
    for n,g in marked:data+=[cost(p0,x) for x in n]
    data+=[cost(g,q0)for n,g in marked[:7]]
    assert len(data)==4381
    # The inverse only sees areas (as reciprocal costs), the prepared chart and normalization.
    def decode(C,T):
        q=C[277]-sqrtq((C[0]-C[277])*(C[1]-C[277]))
        p=C[0]-q
        clean=[1/(x-q)for x in C[:neg]]+[1/q]+[1/(x-p)for x in C[neg:277]]
        N=[[1/(x-p)for x in C[278+i*512:278+(i+1)*512]] for i in range(8)]
        P=[1/(x-q)for x in C[-7:]]
        P.append(T-sum(clean)-sum(P)-sum(n[0]for n in N))
        out=[0]*4382
        for i,x in zip(v,clean):out[i]=x
        for i,n in enumerate(N):
            total=n[0]+P[i]
            src=[total-x for x in n] if i<c else n
            vals=[int(x)for x in src]
            assert src==vals
            # n[j]=sum_i g[i+j]w[i]. Positive trace has inverse inv_pos.
            arr=conv(inv_pos if i<c else inv,vals)
            for j in I:out[286+i*512+W[j]]=arr[-j%512]
            out[269+i if i<c else 17-c+i-c]=total-sum(arr)
        return out
    rec=decode(data,sum(raw))
    assert rec==raw
    print(seq,'attachments',c,'4381 exact inverse | range',min(rec),max(rec),'| prefix',data[:2])
# Positive trace is minus the negative one on the mean-zero space.
inv_pos=[(2*pow(256*512,-1,L)-x)%L for x in inv]
assert conv([1-u for u in b],inv_pos)==[1]+[0]*511
assert total(0,Q(2,3))==Q(1098,5)
witness=[None]+[root(c)for c in range(1,9)]
for c in range(1,9):print(c,'second root approx',float(Q(witness[c][0])))
for c in [0,1,4,8]:
    invert(c,[t[-1]for t in rows],'count')
    invert(c,[1+(i*59+7)%4021 for i in range(4382)],'skew')
# Enumerate the possible allocations of squared weights on components of a counted graph.
def ways(k,m,n):
    if not k:
        if m==n==0:yield []
        return
    for r in range(1,m+1):
        for h in range((r*271)%4,n+1,4):
            for t in ways(k-1,m-r,n-h):yield [(r,h)]+t
assert not list(ways(4,4,8)) and len(list(ways(3,4,8)))==3
for a,u,b0,v in [(67,3,4,3),(67,3,4,3),(135,2,9,2)]:assert 19*(4*a+u)==271*(4*b0+v)
# Occurrence counts and time occupation can exchange roles on the same colors.
tick1=[r[-1]for r in rows]
tick2=[v*(1 if i<286 else 2) for i,v in enumerate(tick1)]
assert sum(tick1)==150528 and sum(tick2)==154624
assert sum(tick1[286:])*2==sum(tick2[286:])==8192
save('gauge',dict(second=witness,components=list(ways(3,4,8)),times=[sum(tick1),sum(tick2)]))
print('PASS')
