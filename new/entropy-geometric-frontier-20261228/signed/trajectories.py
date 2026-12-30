"""Exact window counterexamples and sparse-query capacity. Python standard library."""
from fractions import Fraction as F
from itertools import product
from pathlib import Path
from collections import Counter
from math import prod, comb
import json, sys

if not __debug__:
    raise RuntimeError("enable assertions")

here = Path(__file__).resolve().parent
prev = json.loads((here/'../clocks/atlas/data.json').read_text())
N = 294
A, B, p = map(F,next(o['p'] for o in prev['sourceLaws'] if o['key']=='all'))
P = [A]*269+[B]*17+[p]*8
assert A != B and sum(P)==1 and p==F(3,620)
a = 1-p
h = 142
assert a**h > F(1,2) > a**(h+1)
mix = (F(1,2)-a**(h+1))/(a**h-a**(h+1))
assert 0 < mix < 1 and mix*a**h+(1-mix)*a**(h+1)==F(1,2)

def credited(c):
    miss,same,move=c
    row=[(1-x)*miss+x*(same if i<286 else (same+move)/2) for i,x in enumerate(P)]
    return [w/sum(row) for w in row]

for costs in product(map(F,(1,2,3)),repeat=3):
    assert (len(set(credited(costs)))==1)==(len(set(costs))==1)
moveclock=credited((F(1),F(1),F(2)))
assert sum(moveclock[286:])==8*(1+p/2)/(294+4*p)
print('27 status clocks. Extra pivot tick, active share',sum(moveclock[286:]))

def flip(s,j):
    return j if s==-1 else -1 if s==j else s

def loop(P,k):
    # Hidden source = pre-arrival slot and visible suffix. Two loop perturbations.
    n=len(P)
    slots=list(range(-1,n))
    eps=P[0]**k/(2*(n+1))
    inc,out,public,entries,exits,holds=[Counter() for _ in range(6)]
    for word in product(range(n),repeat=k):
        base=prod(P[j] for j in word)/(n+1)
        j=word[-1]
        for s in slots:
            e=base+(eps*((s==1)-(s==2)) if not any(word) else 0)
            assert e>0
            out[s,word[:-1]]+=e
            inc[flip(s,j),word[1:]]+=e
            public[word]+=e
            if s==-1:entries[j]+=e
            else:holds[s]+=e
            if s==j:exits[j]+=e
        assert public[word]==base*(n+1)
    assert inc==out and sum(public.values())==1
    assert entries==exits and sum(entries.values())==F(1,n+1)
    for j in range(n):
        assert entries[j]==P[j]/(n+1)
        assert holds[j]==F(1,n+1)+eps*((j==1)-(j==2))
    assert min(comb(n+1,r) for r in range(1,n+1))==n+1
    return holds[1]/sum(holds.values())

for k in range(1,7):
    assert loop([F(1,2),F(1,3),F(1,6)],k)==(1+F(1,2)**(k+1))/3
print('All k-grams exact for three names through k=6. Packet k=1, second name',loop(P,1))

def buffered(prob,k):
    n=len(prob)
    blank=-1
    slots=range(blank,n)
    start,finish=Counter(),Counter()
    contrast=F()
    for w in product(range(n),repeat=4*k):
        mass=prod(prob[j] for j in w)
        def path(s):
            q=s
            v=0
            y=0
            for i,j in enumerate(w):
                if i%4==0:
                    pulse=(w[i:i+4]==(0,1,1,0))-(w[i:i+4]==(1,0,0,1))
                    y+=pulse*(6 if q==blank else -3 if q in (0,1) else 0)
                v+=(q==0)-(q==1)
                q=flip(q,j)
            return q,v,y,(y>0)-(y<0)
        records=[path(s) for s in slots]
        mean=F(sum(z[-1] for z in records),n+1)
        total=F()
        for s,(q,v,y,b) in zip(slots,records):
            e=mass*(1+(b-mean)/4)/(n+1)
            assert e>0
            total+=e
            contrast+=v*e
            start[s]+=e
            finish[q]+=e
        assert total==mass
    assert start==finish and set(start.values())=={F(1,n+1)}
    assert contrast>0 and contrast**2>=F(27*k,16*(n+1)**2)*prob[0]**4*prob[1]**4
    return contrast

for k in (1,2):
    val=buffered([F(1,2),F(1,3),F(1,6)],k)
    print('Buffered block k',k,'expected name-count difference',val)

def R(k,j):
    b=a**(k-1)
    return p*(b*(1-b**j)/(1-b) if b!=1 else j)

def bound(k):
    return 2*(mix*a**h*R(k,h)+(1-mix)*a**(h+1)*R(k,h+1))

def check(k):
    # Scan survival by physical position through the last sparse query.
    for j in (h,h+1):
        # Under no sparse hit through j, the other trials remain independent.
        expected=sum(a**(n-n//k) for n in range(k*j))+a**((k-1)*j)/p
        assert p*expected-1==R(k,j)
    # Exchange proof dual. Decompose at the first sparse hit and value the median.
    cum=F()
    by_hit=[]
    for n in range(1,h+2):
        cum+=a**((n-1)*(k-1))*(1-a**k)
        by_hit.append((a**(n-1)*p,cum))
    by_hit.append((a**(h+1),1+R(k,h+1)))
    assert sum(w*x for w,x in by_hit)==1
    median=by_hit[h][1]
    assert sum(w*abs(x-median) for w,x in by_hit)==bound(k)
    assert len({t+j*k for t in range(k) for j in range(h+2)})==(h+2)*k

for k in (1,2,3,4,5):check(k)
assert bound(4)>F(288,1000) and bound(5)<F(232,1000)
slope=3*F(16,21)*F(6,7)/(16-F(3,2)*F(16,21))
assert slope==F(12,91)
assert (F(253,1000)*2/slope-1)**2>8 and (F(248,1000)*2/F(13,100)-1)**2<8

def locus(v):
    u=sum(v)/8
    q=sum(t*t for t in v)/8
    d=F(6,7)+F(4,147)*u
    U=F(4,147)*(1-q)
    t=d*d+U
    return d,t,64*U-3*t*t

# A nearby rational crossing and its non-crossing single-coordinate control.
z=F(8,9)-F(1,10**7)
d=z/(1+3*z*z/64)
t=z*d
u=(d-F(6,7))*147/4
q=1-3*t*t*147/256
r=[F(i,179199998560000081) for i in (0,148494905,219353767,236086779553855)]
assert sum(x*x for x in r)==4*(q-u*u)
v=[u+s*y for y in r for s in (-1,1)]
assert locus(v)==(d,t,0)
assert locus([v[0]]+[F()]*7)[2]!=0
assert locus([F()]*8)==(F(6,7),F(16,21),0)
assert max(map(abs,v))<bound(100)
bounds=[]
for k in [*range(1,21),100]:
    M=bound(k)
    scaled=M*10**12
    lo=scaled.numerator//scaled.denominator
    assert F(lo,10**12)<=M<F(lo+1,10**12)
    bounds.append(dict(k=k,Mlo=lo,Mhi=lo+1))
    if k in (1,4,5,100):print('M',k,'in [',lo,',',lo+1,') x 10^-12')
print('Rational crossing, k=100',d,t)
output=dict(bounds=bounds,v=list(map(str,v)),d=str(d),t=str(t),p=str(p),h=h,
            scale=10**12,clockActive=str(sum(moveclock[286:])))
dest=here/'trajectories.json'
text=json.dumps(output,indent=2)+'\n'
if '--build' in sys.argv:dest.write_text(text)
assert dest.read_text()==text
print('PASS')
