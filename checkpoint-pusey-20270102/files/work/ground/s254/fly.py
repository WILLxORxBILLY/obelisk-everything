import numpy as np, itertools, collections
rng=np.random.default_rng(254); W=[(1,0),(1,1),(0,1),(-1,0),(-1,-1),(0,-1)]          # six ways; length squared of (a,b): a^2-a*b+b^2
sq=lambda a,b:a*a-a*b+b*b
cl=collections.defaultdict(list)
for s in range(64): w=[W[i] for i in range(6) if s>>i&1]; cl[(len(w),sum(a for a,b in w),sum(b for a,b in w))].append(s)
def own(s):
    odd=[i for i in range(3) if (s>>i&1)+(s>>i+3&1)==1]
    if len(odd)!=1: return s
    i=odd[0]; j,k=[x for x in range(3) if x!=i]; t=s&((1<<i)|(1<<i+3))
    a,b=(s>>j&1),(s>>k&1)
    x,y=(j,k); full=[z for z in (j,k) if s>>z&1]
    if len(full)==1: z=k if full[0]==j else j; return t|(1<<z)|(1<<z+3)
    return s
def anyact():
    p=list(range(64))
    for g in cl.values():
        q=list(rng.permutation(g))
        for a,b in zip(g,q): p[a]=int(b)
    return p
bad=list(range(64)); q=list(range(64)); 
for g in {k:[s for s in range(64) if bin(s).count('1')==k] for k in range(7)}.values():
    for a,b in zip(g,rng.permutation(g)): bad[a]=int(b)
def beat(st,act):
    at=collections.defaultdict(int)
    for (x,y,i) in st: at[(x,y)]|=1<<i
    return {(x+W[i][0],y+W[i][1],i) for (x,y),s in at.items() for i in range(6) if act(x,y,s)>>i&1}
def Q(st): L=list(st); return sum(sq(a[0]-b[0],a[1]-b[1]) for a in L for b in L)//2
def K(st): L=list(st); return sum(sq(W[a[2]][0]-W[b[2]][0],W[a[2]][1]-W[b[2]][1]) for a in L for b in L)//2
def start(n,r=2):
    s=set()
    while len(s)<n: s.add((int(rng.integers(-r,r+1)),int(rng.integers(-r,r+1)),int(rng.integers(6))))
    return s
acts={'own turn':lambda x,y,s:own(s)}
P=anyact(); acts['an act taken at random that keeps number and sum']=lambda x,y,s:P[s]
PP={}
def differ(x,y,s):
    if (x,y) not in PP: PP[(x,y)]=anyact()
    return PP[(x,y)][s]
acts['another such act at each place']=differ
acts['an act that keeps the number only']=lambda x,y,s:bad[s]
for nm,act in acts.items():
    ok=0; met=0; far=[]; hold=0
    for run in range(60):
        n=int(rng.integers(2,13)); s=start(n); q=[Q(s)]; k=K(s)
        for t in range(40): 
            s2=beat(s,act); met+=len({(a[0],a[1]) for a in s})<len(s); s=s2; q.append(Q(s))
        d=np.diff(q,2); ok+=bool((d==2*k).all()); L=list(s); hold+=max(sq(a[0]-b[0],a[1]-b[1]) for a in L for b in L)<100
    print('%s: spread grows by the law in %d of 60 runs of 40 beats; beats with a meeting %d; still within 10 links after 40 beats: %d'%(nm,ok,met,hold))
