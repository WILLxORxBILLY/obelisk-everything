import random,sys,time
from math import sqrt,cos,pi
from itertools import product
sys.setrecursionlimit(200000)
def start_chance(k,L):
    c=[2-2*cos(2*pi*(i+.5)/L) for i in range(L//2)]; t=n=0
    for x in product(c,repeat=k): t+=sqrt(sum(x)); n+=1
    return k/(t/n)**2
class Big(Exception): pass
def draw(k,q,cap):
    if random.random()<q: return [(random.randrange(k),random.choice((1,-1)))]
    while True:
        a=draw(k,q,cap); b=draw(k,q,cap)
        if len(a)+len(b)>cap: raise Big
        t=[0]*k
        for i,s in a: t[i]+=s
        for i,s in b: t[i]+=s
        if any(t): a.extend(b); return a
def thing(k,q,lo,hi):
    while True:
        try: w=draw(k,q,hi)
        except Big: continue
        if len(w)>=lo: return w
def items(w,at):
    p=list(at); E=set()
    for i,s in w:
        a=tuple(p); p[i]+=s; E.add((min(a,tuple(p)),i))
    return E,p
k=int(sys.argv[1]); random.seed(166+k); q=start_chance(k,{1:4000,2:200,3:48,4:24,5:14}[k]); out=[]
for M,N in ((60,300),(240,200),(960,int(sys.argv[2]))):
    t=time.time(); T=[items(thing(k,q,M,2*M),(0,)*k) for _ in range(N)]; r2=sum(sum(x*x for x in p) for _,p in T)/N; hit=num=tot=0
    for _ in range(3000):
        a,b=random.sample(T,2); s=sqrt(r2/k); at=[round(random.gauss(0,s)) for _ in range(k)]
        c=sum(1 for (x,i) in b[0] if (tuple(u+v for u,v in zip(x,at)),i) in a[0]); hit+=c>0; num+=c; tot+=1
    out.append((M,round(hit/tot,3),round(num/tot,2),round(r2/(1.45*M),2),'%.0fs'%(time.time()-t)))
print(k,'dims | start chance %.4f |'%q,'(from M start items, share something, how many, reach^2/m):',out,flush=True)
