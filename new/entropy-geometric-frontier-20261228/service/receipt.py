"""Rational intervals for all two-way disclosures of one old row and the best four-row policy."""
from fractions import Fraction as Q
from functools import lru_cache
from itertools import combinations_with_replacement
from math import comb
import json
from pathlib import Path
assert __debug__
n=64
l=sum(2*Q(1,3)**(2*i+1)/(2*i+1)for i in range(n))
h=l+3*Q(1,3)**(2*n+1)
half=Q(1,2)
v=sum(half**i/(2*i+1) for i in range(n))
s0=v/(2*h)
s1=(v+2*half**n/(2*n+1))/(2*l)
@lru_cache(None)
def f(x):
    assert 0<=x<=1
    if x==1:return (Q(0),Q(0))
    y=sum(x**j/(2*j*(2*j-1))for j in range(1,n+1))
    e=x**(n+1)/((2*n+2)*(2*n+1)*(1-x))
    return max(0,1-(y+e)/l),1-y/h
def split(q,b):
    return [(Q(t,128),Q(a,t)**2) for t,a in [(q,b),(128-q,8-b)] if t]
def calc(rows):
    P=[(p/len(rows),x)for q,b in rows for p,x in split(q,b)]
    t=sum(p*x for p,x in P)
    C=[sum(p*f(x)[i] for p,x in P) for i in (0,1)]
    return t,C,[C[i]+f(1-t)[i] for i in (0,1)]
def box(z):
    return [z[0]*10**15//1,-(-z[1]*10**15//1)]
def outward(z):return list(map(int,box(z)))
def rec(rows):
    t,C,F=calc(rows);return dict(rows=rows,U=str(1-t),C=outward(C),score=outward(F))
best=(59,-41)
a=calc([best])[2]
cut=4*(2*f(half)[1]-a[0])
candidates=[];steps=[0,0,0]
for u in range(69):
    for v in range(61):
        q,b=u+v,u-v;steps[0]+=1
        P=split(q,b)
        if sum(p*(x-half)**2 for p,x in P)/(12*h)>cut:continue
        steps[1]+=1
        t,C,_=calc([(q,b)])
        gap=f(half)[0]-C[1]+min(s*(half-t)for s in (s0,s1))
        if gap>cut:continue
        steps[2]+=1
        candidates.append(min((q,b),(128-q,8-b)))
candidates=sorted(set(candidates))
print('splits and survivors',steps,candidates)
Q4=list(combinations_with_replacement(candidates,4))
others=[(calc(x)[2][1],x) for x in Q4 if x!=(best,)*4]
assert all(t<a[0] for t,x in others)
assert candidates==[(57,-41),(58,-42),(59,-41)]
print('quartets',len(Q4),'best',rec([best]),'runner within screen',rec(max(others)[1]))
for k in range(1,91):
    z=45*k
    for t in (-z,z):
        m=Q(64*k)*(1-Q(4*k,t))
        assert (m.denominator==1 and (m-(t-4*k))%2==0)==(k==90)
one=comb(128,68)**4
two=comb(128,109)**4
capacity=-(-one//two)
out=dict(screen=candidates,survivors=steps,quartets=len(Q4),best=rec([best]),runner=rec(max(others)[1]),states=str(capacity),bits=(capacity-1).bit_length())
print('independent unknown ordering extra bits',out['bits'])
Path('bounds.json').write_text(json.dumps(out)+'\n')
