"""Distribution of the first return, with outward-rounded fixed-point power bounds."""
from fold import D,P,json
from fractions import Fraction as Q
import numpy as np
data=json.loads((D/'native'/'compiled.json').read_text())
pi={int(k):Q(v) for k,v in json.loads((P/'study.json').read_text())['pi'].items() if Q(v)}
L=list(pi);n=len(L)
assert set(map(int,data))==set(L)
A=np.zeros((n,n),dtype=object);H=A.copy()
for f,entries in data.items():
    i=L.index(int(f))
    for t,g,k in entries:
        (H if t==8 else A)[i,L.index(g)]+=k
p=np.array(list(pi.values()),dtype=object)
assert all((A+H).sum(1)==270) and all(p@(A+H)==270*p)
mass=p@H/270;rate=sum(mass)
assert rate==Q(json.loads((D/'law.json').read_text())['8'][0])
a=mass/rate
assert all(p*270-p@A==270*rate*a)
print('after an eighth',[(L[i],float(v)) for i,v in enumerate(a) if v])
print('mean gap',float(1/rate))
# Exact discrete phase-type probabilities for the first 20 trials.
short=[];w=a
for k in range(1,21):
    b=sum(w@H)/270
    short.append(str(b));w=w@A/270
    if k<=8:print('gap',k,'per million',float(b*10**6))
assert sum(map(Q,short))+sum(w)==1
# All entries are nonnegative. Lower and upper rounding at every operation
# gives rigorous comparisons to each quantile, including single-trial neighbors.
S=1<<80
def down(x):return int(x*S)
def up(x):return -int((-x*S)//1)
def mul(x,y,c):return (x@y+c)//S
powers=[(A*S//270,(A*S+269)//270)]
for _ in range(22):
    x,y=powers[-1]
    powers.append((mul(x,x,0),mul(y,y,S-1)))
def remain(k):
    x=np.array(list(map(down,a)),dtype=object)
    y=np.array(list(map(up,a)),dtype=object)
    for i,(lo,hi) in enumerate(powers):
        if k>>i&1:x=mul(x,lo,0);y=mul(y,hi,S-1)
    assert 0<=k<2**len(powers) and sum(x)<=sum(y)
    return sum(x),sum(y)
intervals={}
for level in [1,10,25,50,75,90,95,99]:
    target=Q(100-level,100)*S
    lo,hi=0,2**22
    while hi-lo>1:
        k=(lo+hi)//2
        x,y=remain(k)
        if x>target:lo=k
        else:assert y<=target;hi=k
    before=remain(lo);after=remain(hi)
    assert before[0]>target>=after[1]
    print(level,'percentile',hi)
    intervals[level]=[hi,before,after]
out=dict(scale=S,rate=str(rate),alpha={f:str(x) for f,x in zip(L,a) if x},short=short,quantiles=intervals)
(D/'renewal.json').write_text(json.dumps(out,indent=1)+'\n')
