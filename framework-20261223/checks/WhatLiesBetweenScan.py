"""Step 186, second road. 1. A row of 6 items: every straight thing over all of it (each way to make it, either maker first), and every part of it. For each spread u: how many different spreads stand between
u and the whole, against (left gap + 1) x (right gap + 1), and the number of things between, for comparison. 2. Each spread weighed by all things with its ends at the edge weight (step 158: 1/(4(4d^2-1))
for d links): the content between, against 1/16 x the logarithm of the cross ratio of the four ends, and the same at larger scales. Python standard library only. Agent-written, Dec 30, 2026."""
from functools import lru_cache
from math import log
N=6
@lru_cache(None)
def make(a,b):
    if b-a==1: return [(a,b)]
    return [t for r in range(a+1,b) for x in make(a,r) for y in make(r,b) for t in ((a,b,x,y),(a,b,y,x))]
W=make(0,N); between={}; things=0
def walk(t,up):
    s=t[:2]; between.setdefault(s,set()).update(up|{s})
    if len(t)>2:
        for x in t[2:]: walk(x,up|{s})
for t in W: walk(t,frozenset())
print('row of',N,'items:',len(W),'straight things over all of it')
for (a,b),S in sorted(between.items()): assert len(S)==(a+1)*(N-b+1) and all(p<=a and q>=b for p,q in S)
print('spreads between, both ends counted, for each of the',len(between),'spreads: always (left gap + 1) x (right gap + 1). For one item, by its place:',[len(between[a,a+1]) for a in range(N)])
P=lambda d:1/(4*(4*d*d-1))
def content(l,m,r): return sum(P(m+x+y) for x in range(l) for y in range(r))
def cross(l,m,r): return log((l+m)*(m+r)/(m*(l+m+r)))/16
for l,m,r in ((1,1,1),(1,2,1),(2,1,3)):
    print('left, middle, right =',(l,m,r),': content by weight at scale 1, 10, 100, 400:',['%.6f'%content(k*l,k*m,k*r) for k in (1,10,100,400)],'| 1/16 log of the cross ratio: %.6f'%cross(l,m,r))
# 3. what crosses the ends of a stretch: all things with one end in it and one outside, on an endless row. A stretch is counted in places; two places m links apart have m - 1 places between. C(d) = 2 x sum over k of min(k, d) P(k); the far part is summed in closed form.
def C(d):      # sum over k > d of P(k) = 1/(8(2d + 1)), as 1/(4k^2-1) = (1/(2k-1) - 1/(2k+1))/2
    return 2*(sum(k*P(k) for k in range(1,d+1))+d/(8*(2*d+1)))
for l,m,r in ((1,1,1),(3,2,5),(40,7,20)): assert abs(content(l,m,r)-(C(l+m-1)+C(m-1+r)-C(m-1)-C(l+m-1+r))/2)<1e-12
print('content between = half of C(left + middle) + C(middle + right) - C(middle) - C(all), to 12 digits, stretches counted in places. C at length 10, 100, 1000, 10000:',['%.5f'%C(d) for d in (10,100,1000,10000)],'| more for each factor 10: %.5f, and 1/8 x log 10 = %.5f'%(C(10000)-C(1000),log(10)/8))
