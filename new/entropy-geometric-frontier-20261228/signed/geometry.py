"""Rational controls for crossing, signed recovery, closest plane and exact repartition."""
from fractions import Fraction as Q
from pathlib import Path
from itertools import combinations, product
from collections import defaultdict
from math import sqrt, log2, comb
import json, csv, os, hashlib
if not __debug__:raise RuntimeError('assertions required')
os.chdir(Path(__file__).resolve().parent)
def fetch(name):
    p=Path(name)
    print(name,hashlib.sha256(p.read_bytes()).hexdigest())
    return json.loads(p.read_text())
h=fetch('trajectories.json')
l=fetch('lifts.json')
old=fetch('../clocks/atlas/data.json')
def average(x):return sum(x)/Q(8)
def walsh(m):
    return [average(y*(-1)**((j&i).bit_count()) for i,y in enumerate(m)) for j in range(8)]
def residual(u,q):
    d=Q(6,7)+Q(4,147)*u
    U=Q(4,147)*(1-q)
    t=d*d+U
    return 64*U-3*t*t
def g(x):
    a=(1+float(x))/2
    return -(a*log2(a)+(1-a)*log2(1-a))
def row(m):
    u=average(m)
    q=average(y*y for y in m)
    M3=average(y**3 for y in m)
    d=Q(6,7)+Q(4,147)*u
    U=Q(4,147)*(1-q)
    t=d*d+U
    a=(u-M3)/(1-q)
    z=(d*U-(1-d*d)*a)/(1-t)
    assert -1<z<1 and residual(u,q)==0 and a<d
    c=(sqrt((1+z)*(1-d))+sqrt((1-z)*(1+d)))/2
    dist=sqrt(float(U*(1-t)/(1-d*d))*(2-2*c))
    w=walsh(m)
    assert [8*x for x in walsh(w)]==m and sum(x*x for x in w)==q
    loss=[2*abs(x)*(1-abs(x))/3 for x in m]
    for y,e in zip(m,loss):
        x=abs(y)
        assert 0<=x-e<=1 and 2*(x-e)-1-(2*x*x-1)==e
    return dict(m=m,walsh=w,q=q,u=u,m3=M3,d=d,t=t,U=U,F=residual(u,q),a=a,z=z,
        distance=dist,conditional=sum(g(x) for x in m)/294,lagError=loss)
r=[]
for vec in [[Q()]*8,list(map(Q,l["m"])),list(map(Q,h["v"]))]:
    r.append(row(vec))
assert r[1]['m']==list(map(Q,old['laws'][-1]['m']))
for sign in [1,-1]:
    v=[Q(x,21038) for x in [-2310,sign*597,499,0,507,0,-417,0]]
    r.append(row([8*x for x in walsh(v)]))
assert sorted(r[-1]['m'])==sorted(r[-2]['m'])
assert r[-1]['walsh'][1]!=r[-2]['walsh'][1]
assert r[-1]['a']!=r[1]['a'] and r[-1]['d']==r[1]['d']
for v in r:
    print('Crossing',v['d'],v['U'],v['t'],'hidden discrepancy',v['d']-v['a'],'nearest displacement %.11f'%v['distance'])
# Exact active-name root isolation when j extra pairs of signs go negative.
def root(j):
    def F(a):return residual(-j*a/4,a*a)
    lo,hi=Q(1,100000),Q(1,5)
    assert F(lo)>0>F(hi)
    for _ in range(80):
        mid=(lo+hi)/2
        if F(mid)>0:lo=mid
        else:hi=mid
    assert F(lo)>0>F(hi)
    return dict(j=j,aLo=lo,aHi=hi,count=comb(8,4-j))
roots=[root(j) for j in range(1,5)]
for z in roots:print('Constant magnitude',z['j'],'%.12f'%float(z['aLo']),z['count'])
sets=[list(t) for t in combinations(range(8),3)]
assert len(sets)==56
# The cyclic shadow bound. Each individual circle sees at most 4 starts.
for n in range(5):
    for starts in combinations(range(8),n):
        assert 4*len(set(starts)|{(i+1)%8 for i in starts})>=5*n
# Explicit per-word partitions.  One unit is 1/(294*512) in total probability.
out=Path('atlas')
def checkpart(part,den,k):
    agg=defaultdict(lambda:[0,0])
    for i,x,s,count,label in part:
        agg[label][s<0]+=count
    assert sum(sum(z) for z in agg.values())==294*512*den
    mixes=[(p,n) for p,n in agg.values() if p*n]
    W=sum(Q(4*p*n,p+n) for p,n in mixes)
    A=sum(Q(4*p*n*(p-n),(p+n)**2) for p,n in mixes)
    assert W==4096*den and A==Q(6,7)*W
    assert len({i for i,x,s,count,label in part if i<269 and all(agg[label])})==k
    print('Repair, auxiliary states',den,'positive flats',k,'mixed rows',mixes,'defect',W,'signed',A)
    return mixes
def partition(H):
    k=25 if H==1 else 24
    for i in range(294):
        if i<286:
            yield i,0,1 if i<269 else -1,512*H,('A' if i<(16 if H==1 else 24) else 'B') if i<k else 'F'+str(i)
        else:
            for x in range(512):
                s=(-1)**(x%2)
                j=(i-286)*256+x//2
                if H==1:
                    group=('A' if j<1056 else 'B') if s==1 else ('A' if j<578 else 'B' if j<1103 else 'hidden-')
                    yield i,x,s,1,group
                elif s==1:yield i,x,s,H,'A'
                else:
                    yield i,x,s,7,'A'
                    yield i,x,s,6,'hidden-'
parts=[]
for H in [1,13]:
    part=list(partition(H))
    pairs=checkpart(part,H,25 if H==1 else 24)
    parts.append(pairs)
    with (out/('partition'+str(H)+'.csv')).open('w') as f:
        w=csv.writer(f,lineterminator='\n')
        w.writerow(['name','rank','sign','count','new_record'])
        w.writerows(part)
assert parts[0]==[(9248,578),(5600,525)] and parts[1]==[(186368,14336)]
for H in range(1,1000):assert (28*512*H%13==0)==(H%13==0)
# Fixed conditional sign. Same-name two-rank tilt preserving every signed reading.
for x in r[1]['m']:
    for s in (-1,1):
        a=(1+s*x)/512
        for weight in (a/2,a,a*Q(3,2)):
            new=(x+s*weight)/(1+weight)
            assert (new-x)/(s-new)==weight and new!=x
# Rounded sampling for plots only. Exact inequalities are proved in the report.
def geom(u):
    d=6/7+4/147*u
    t=2*d*d/(1+sqrt(1-3*d*d/16))
    q=1-441*t*t/256
    return d,t,q
beta=-float(roots[-1]['aLo'])
curve=[]
for j in range(361):
    u=beta*(1-j/360)
    d,t,q=geom(u)
    sd=sqrt(max(0,q-u*u))
    worst=-u+sqrt(7)*sd
    required=4*(1-q)/(1-d)-4*(1+u)
    assert 23<required<=24+1e-11 and worst<.253
    base=3*u*q-2*u**3
    spread=6/sqrt(7)*sd**3
    g0=d-(u-base)/(1-q)
    curve.append([u,t,q,worst,required,g0-spread/(1-q),g0+spread/(1-q)])
with (out/'curve.csv').open('w') as f:
    w=csv.writer(f,lineterminator='\n')
    w.writerow(['u','r_squared','q','max_abs','positive_flats_continuous','min_gap','max_gap'])
    w.writerows(curve)
(out/'source.json').write_text(json.dumps(dict(rows=r,roots=roots,classes=sets,parts=parts,
    paths=h,private=l,parser=[['Names',1,1,295],['Command',2,2,303],['Raw word',512,23,4405]],
    curve=curve),default=str,indent=1)+'\n')
print('PASS')
