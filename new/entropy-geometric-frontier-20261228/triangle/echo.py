"""Exact circular inversion of the first separating two-slide response."""
from math import gcd
from pathlib import Path
from fractions import Fraction as Q
import os,json,sys
if not __debug__:raise RuntimeError('assertions required')
os.chdir(Path(__file__).resolve().parent)
s=[1-2*int(t)for t in Path('../cycle/winner.txt').read_text().strip()]
assert len(s)==512 and not sum(s)
def spec(a):
    missing=[1]if sum(a)==0 else []
    for k in range(1,10):
        p=1<<k
        if all(sum(a[i::p])==sum(a[i+p//2::p]) for i in range(p//2)):
            missing.append(p)
    return missing
def multiply(a,b):
    c=[0]*len(a)
    for i,x in enumerate(a):
        for j,y in enumerate(b):c[(i+j)%len(a)]+=x*y
    return c
def inverse(a):
    if len(a)==1:
        assert a[0]
        return [1 if a[0]>0 else -1],abs(a[0])
    alt=[-x if i&1 else x for i,x in enumerate(a)]
    d=multiply(a,alt)
    assert not any(d[1::2])
    u,z=inverse(d[::2])
    v=multiply(alt,[b for x in u for b in (x,0)])
    g=gcd(*v,z)
    return [x//g for x in v],z//g
def signvec(l):return [x*s[(i+l)%512]for i,x in enumerate(s)]
single=spec(s)
assert single==[1,2,4,8,16,32]
allrows=[]
for l in range(1,257):
    a=signvec(l);F=spec(a)
    r=512-sum(k//2 for k in F)
    allrows.append(dict(lag=l,missing=F,rank=r,total=sum(a)))
print('single missing',single,'rank with constant',481)
for w in allrows[:10]:print(w)
assert next(w['lag']for w in allrows if w['rank']==512)==9
assert next(w['lag']for w in allrows if not set(w['missing']).intersection(single[1:]))==9
assert set(allrows[0]['missing'])&set(allrows[3]['missing'])=={1}
assert all(2 in w['missing']for w in allrows[:3])
a=signvec(9);b,den=inverse(a)
assert multiply(a,b)==[den]+[0]*511
# p maps to m_j=sum_i a_(i+j) p_i. The inverse is b_(-i-j)/den.
# Reconstruct each point prior. The i,k entry depends only on k-i.
unit=[sum(b[-j]*a[(j+k)%512] for j in range(512)) for k in range(512)]
assert all(unit[(k-i)%512]==den*(k==i) for i in range(512) for k in range(512))
assert sum(b[j]*a[j] for j in range(512))!=den
print('512 point laws recovered, wrong inverse orientation rejected')
med=sorted(b)[255];R=sum(abs(x-med)for x in b)
rho=Q(R,den)
eta=max(Q(sum(abs(x-y)for x,y in zip(b,b[i:]+b[:i])),2*den)for i in range(1,512))
print('full-rank lags',sum(z['rank']==512 for z in allrows))
print('lag 9 DC',sum(a),'inverse denominator bits',den.bit_length())
print('sharp sup',rho.numerator*10**9//rho.denominator,'to',rho.numerator*10**9//rho.denominator+1,'times 1e-9')
print('sharp l1',eta.numerator*10**9//eta.denominator,'to',eta.numerator*10**9//eta.denominator+1,'times 1e-9')
def act(u,p):return multiply(u,[p[0]]+p[:0:-1])
z=[0]*512
for j,i in enumerate(sorted(range(512),key=lambda i:b[i])):z[-i]=1 if j>=256 else -1
assert sum(z)==0 and act([b[0]]+b[:0:-1],z)[0]==R
# Same one-slide means at every delay. Normalization denominator 1024.
p=[2+(-1)**i for i in range(512)]
assert act(s,p)==[0]*512
means=act(a,p)
assert means[0]!=means[1] and act([b[0]]+b[:0:-1],means)==[x*den for x in p]
print('parity prior numerators /1024',means[:4])
# Exact action on the intersection of all new charts.
data=json.loads(Path('packet.json').read_text())
for k,Z in data['charts'].items():
    A=Z['phase']
    assert [(-1)**((A[i]^A[(i+9)%512])&1)for i in range(512)]==a
obj=dict(rows=allrows,vector=a,inverse=list(map(str,b)),den=str(den),sup=str(rho),one=str(eta))
file=Path('echo.json')
txt=json.dumps(obj,separators=(',',':'))+'\n'
if '--build' in sys.argv:file.write_text(txt)
assert file.read_text()==txt
print('PASS')
