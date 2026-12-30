"""Step 166. Things on a net with no end, in 1 to 5 dimensions. Of all things with m start items that go from a place each is equally likely (built at random: a start item, or two things one after the
other whose ends do not meet, else both are drawn again; for any chance of a start item things of one size come out equally likely). For m from M to 2M:
1. how often a thing holds each start item that it holds: m / (how many different ones). 2. Two such things are put down at random as far apart as they reach: how many start items they have in common.
A start item is a link of the net. Fixed seeds. Python standard library only. Agent-written, Dec 30, 2026."""
import random,sys
from math import sqrt,cos,pi
from itertools import product
sys.setrecursionlimit(400000)
def start_chance(k,L):                 # 4 x edge weight x number of steps, step 158
    c=[2-2*cos(2*pi*(i+.5)/L) for i in range(L//2)]; t=n=0
    for x in product(c,repeat=k): t+=sqrt(sum(x)); n+=1
    return k/(t/n)**2
class Big(Exception): pass
B=1<<13                                # a place is one number: its coordinates in base B
def draw(st,q,cap):                    # a walk: list of (step as a number, which axis)
    if random.random()<q: return [random.choice(st)]
    while True:
        a=draw(st,q,cap); b=draw(st,q,cap)
        if len(a)+len(b)>cap: raise Big
        if sum(x for x,_ in a)+sum(x for x,_ in b): a.extend(b); return a
def thing(st,q,lo,hi):
    while True:
        try: w=draw(st,q,hi)
        except Big: continue
        if len(w)>=lo: return w
def held(w,k):                         # the links it holds, and where it ends
    p=0; E=set()
    for x,i in w: E.add((p if x>0 else p+x)*k+i); p+=x
    return E,p
def coords(p,k):
    o=[]
    for _ in range(k): r=(p+B//2)%B-B//2; o.append(r); p=(p-r)//B
    return o
for k in (1,2,3,4,5):
    random.seed(166+k); st=[(s*B**i,i) for i in range(k) for s in (1,-1)]; q=start_chance(k,{1:4000,2:200,3:48,4:22,5:12}[k]); use=[]; com=[]; any_=[]
    for M,N,pairs in ((60,300,20000),(240,200,12000),(960,100,6000)):
        W=[thing(st,q,M,2*M) for _ in range(N)]; T=[held(w,k) for w in W]; use.append(round(sum(len(w)/len(t[0]) for w,t in zip(W,T))/N,2))
        s=sqrt(sum(sum(x*x for x in coords(p,k)) for _,p in T)/N/k); num=hit=0
        for _ in range(pairs):
            a,b=random.sample(T,2); at=sum(round(random.gauss(0,s))*B**i for i in range(k))*k; c=sum(1 for e in b[0] if e+at in a[0]); num+=c; hit+=c>0
        com.append(round(num/pairs,4)); any_.append(round(hit/pairs,3))
    print('%d dimensions | M = 60, 240, 960 | how often each held item is held:'%k,use,'| in common with one nearby:',com,'| some in common, part of pairs:',any_,flush=True)
