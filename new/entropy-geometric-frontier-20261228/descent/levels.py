"""Exact controls for fixed address, hidden translations and the twelve designs."""
import json, os, math, sys, itertools as it
from pathlib import Path
from fractions import Fraction as F
from functools import reduce
from operator import xor
if not __debug__:raise RuntimeError("assertions required")
os.chdir(Path(__file__).resolve().parent)
d0,U0=F(6,7),F(4,147)
def chi(a,b):return (-1)**((a&b).bit_count())
def inv(a):return [sum(chi(i,j)*y for j,y in enumerate(a)) for i in range(8)]
def mean(x):return sum(x)/len(x)
def cost(s):return 12-3*s.bit_count()
def moments(m):return [mean([z**j for z in m]) for j in range(10)]
def gramrank(L):
    basis={}
    for r in L:
        z=list(map(F,r))
        for k,a in basis.items():
            if z[k]:z=[t-v*z[k] for t,v in zip(z,a)]
        j=next((k for k,v in enumerate(z) if v),None)
        if j is not None:basis[j]=[v/z[j] for v in z]
    return len(basis)
u=F(-2310,21038)
magn=[F(a,21038) for a in [597,499,507,417]]
v=sum(t*t for t in magn)
q=v+u*u
d=d0+U0*u;U=U0*(1-q);t=d*d+U
assert 64*U==3*t*t and d==F(62894,73633) and t==F(55696,73633)
def level(a):
    s=v/2
    poly=[1,0,-8*s,0,20*s*s,0,-16*s**3,0,(2-2*a)*s**4]
    power=[F(8)]
    for k in range(1,9):power.append(-k*poly[k]-sum(poly[j]*power[k-j] for j in range(1,k)))
    M=[sum(math.comb(k,l)*u**(k-l)*power[l]/8 for l in range(k+1)) for k in range(9)]
    assert M[:3]==[1,u,q]
    return dict(coefficients=poly,moments=M)
cheb=[level(1),level(-1)]
A,B=[x['moments'] for x in cheb]
assert A[:8]==B[:8] and A[8]-B[8]==v**4/4
print('Eight-address extremum, exact TV',v**4/8)
def twin(k):
    step=F(1,100*k);n=2*k-1
    def law(parity):
        out=[]
        for j in range(parity,2*k,2):
            m=d0+(F(j)-F(n,2))*step
            out.append((m,U0*F(math.comb(n,j),2**(n-1))/(1-m*m)))
        p=1-sum(w for m,w in out)
        z=d0-sum(w*m for m,w in out)
        out+=[(F(1),(p+z)/2),(F(-1),(p-z)/2)]
        assert all(w>0 for _,w in out)
        return out
    laws=[law(0),law(1)]
    M=[[sum(w*m**r for m,w in L) for r in range(2*k+2)] for L in laws]
    assert M[0][:-1]==M[1][:-1] and M[0][:4]==[1,d0,1-U0,d0*(1-U0)]
    TV=abs(M[0][-1]-M[1][-1])/2
    assert TV==U0*math.factorial(n)*step**n/(2**n)
    H=math.lcm(*[(F(75264)*w*(1+m*z)).denominator for L in laws for m,w in L for z in [1,-1]])
    assert (k+2)*511<2048*H
    return dict(k=k,law=laws,H=str(H),TV=TV,order=2*k+1)
twins=[twin(k) for k in range(2,9)]
print('Literal witnesses',[(r['k'],r['order']) for r in twins])
def subsets(S):
    for j in range(len(S)+1):yield from it.combinations(S,j)
def parity(S):return reduce(xor,S,0)
def circuits(S):
    return [a for a in subsets(S) if a and not parity(a)
            and all(parity(b) for b in subsets(a) if b and b!=a)]
def balls(S,w):
    res={}
    for z in subsets(S):
        t=parity(z)
        res[t]=min(res.get(t,1000),sum(w(s) for s in z))
    return [res.get(j,None) for j in range(8)]
support=[]
for mask in range(128):
    S=[j for j in range(1,8) if mask>>(j-1)&1];C=circuits(S)
    P=balls(S,lambda s:1); R=balls(S,cost)
    assert max(x or 0 for x in R)<=27
    assert all(len(z)<=4 and sum(map(cost,z))<=30 for z in C)
    signatures=set()
    for z in range(1<<len(S)):
        a=[s for i,s in enumerate(S) if z>>i&1]
        sig=tuple((-1)**len(set(a)&set(c)) for c in C)
        shifted=any(all(chi(i,s)==(-1 if s in a else 1) for s in S) for i in range(8))
        assert shifted==all(v==1 for v in sig)
        signatures.add(sig)
    assert len(signatures)*sum(x is not None for x in R)==1<<len(S)
    support.append(dict(S=S,C=C,preparations=P,raw=R,orbits=len(signatures)))
print('128 translation supports, 2187 sign assignments. Every zero syndrome is a translation.')
S=[1,2,4,7]
pair=[]
for h in [1,-1]:
    a=[u]+[F(0)]*7
    for s,y in zip(S,magn):a[s]=y
    a[7]*=h
    m=inv(a)
    assert min(m)>-1 and max(m)<1 and moments(m)[:3]==[1,u,q]
    raw=[F(0)]*8
    for x in range(4096):
        X=chi(x,4095)
        r=sum(((x>>j ^ x>>(j+3) ^ x>>(j+6))&1)<<j for j in range(3))
        for s in range(8):
            leaf=4095^sum(73<<j for j in range(3) if s>>j&1)
            assert chi(x,leaf)==X*chi(r,s) and leaf.bit_count()==cost(s)
            raw[s]+=(1+X*m[r])*chi(x,leaf)/4096
    assert raw==a
    pair.append(dict(m=m,a=a,moments=moments(m)))
A,B=[z['moments'] for z in pair]
assert A[:4]==B[:4] and A[4]-B[4]==48*math.prod(magn)
print('Quartet 1,2,4,7 first difference at 30 raw leaves, TV',math.prod(magn))

E=[[0,1],[1,2],[2,3],[3,4],[0,4]]
M=[7,3,5,6,1]
peer=json.load(open('peers.json'))
Z=[[2*r[peer['edges'].index(e)]-1 for e in E] for r in peer['cycles']]
assert len(set(map(tuple,Z)))==12
p=[F(1 if i in peer['orbit_A'] else -1,6) for i in range(12)]
table=[]
for sub in subsets(range(5)):
    u0=[math.prod(r[i] for i in sub) for r in Z]
    table.append(dict(sub=sub,cost=sum(cost(M[i]) for i in sub),z=u0,difference=sum(a*b for a,b in zip(p,u0))))
def ranks(field,lim):
    return [gramrank([r['z'] for r in table if field(r)<=j]) for j in range(lim+1)]
degree=ranks(lambda r:len(r['sub']),3)
leaf=ranks(lambda r:r['cost'],30)
assert degree==[1,6,11,12]
assert min(r['cost'] for r in table if r['difference'])==15
assert max(abs(r['difference']) for r in table if r['cost']<=15)==F(4,3)
print("Embedded design ranks",degree,"passive increases",[(j,n) for j,n in enumerate(leaf) if j==0 or n>leaf[j-1]])
# On this exact rational latitude a positive garbling from one observer triple exists.
assert (1-abs(u))**2>F(625,4)*v/5
# The twelve packet laws are indexed by five signs. Their early density is linear.
orbit=dict(edges=E,masks=M,z=Z,table=table,rank=degree,leaf=leaf,polarity=p)
# Interchange bits 1 and 2 on the active address (masks 2 and 4).
patterns=[[0,1,1,1,1,-1,0,0],[0,1,1,-1,1,1,0,0]]
assert sorted(inv(patterns[0]))==sorted(inv(patterns[1]))
assert [math.prod(r[j] for j in [1,2,3]) for r in patterns]==[1,-1]
assert min(sum(cost(j) for j in z) for z in circuits([1,2,3,4,5]))==24
print('Same spectrum, different three-preparation line. Minimum passive cost 24.')
out=dict(swapped=patterns,u=u,q=q,v=v,d=d,U=U,t=t,extrema=cheb,tv8=v**4/8,twins=twins,
         support=support,pair=pair,quartet=math.prod(magn),design=orbit)
name=Path('atlas/levels.json')
s=json.dumps(out,default=str,indent=1)+'\n'
if '--build' in sys.argv:name.write_text(s)
assert name.read_text()==s
