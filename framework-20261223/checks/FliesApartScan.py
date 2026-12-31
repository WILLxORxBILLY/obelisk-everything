"""Do things of a crowd hold together? (CHAIN step 254). Agent-written, Dec 31, 2026.
2 to 12 things on the net of triangles, six ways, the net without end, whole numbers throughout. At the start all are within a few links of each other. A beat: an act at each place, then each goes one link.
The spread: over all pairs, the squares of how far apart they are. The law of the spread (FliesApart.lean): its second difference is always twice the spread of the ways, which stays.
1. Is that so at each of 40 beats? For the register's own turn, "all of it" (steps 230, 234); for acts taken at random that keep the number and the sum of the ways, one for all places or another at each; and, for comparison, for an act that keeps the number only. 2. 400 beats: how wide is what is left?
3. The same with things that can stand still, on one seat or two, and with ways twice as long; acts taken at random that keep number and sum. Does the growth of the spread ever get smaller (one_beat: no)? Do heaps hold together?
4. The way out that the Ellis session found: two things at neighbouring places change ways. Then number and sum are kept over the two places, but not at each. Do two things stay together?"""
import numpy as np, collections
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
    print('1. %s: spread grows by the law in %d of 60 runs of 40 beats; beats with a meeting %d; runs with all still within 10 links after 40 beats: %d'%(nm,ok,met,hold))
rng=np.random.default_rng(1)
P=anyact()
for nm,act in (('own turn',lambda x,y,s:own(s)),('random, number and sum kept',lambda x,y,s:P[s])):
    par=0; near=[]
    for run in range(300):
        n=int(rng.integers(2,13)); s=start(n); one=len({a[2] for a in s})==1; par+=one
        for t in range(400): s=beat(s,act)
        L=list(s); d=max(sq(a[0]-b[0],a[1]-b[1]) for a in L for b in L)**.5; near.append((d,one))
    print('2. '+nm+': 300 runs of 400 beats; all one way at the start:',par,'; in links, least width at the end of the others: %.0f'%min(d for d,o in near if not o),'; greatest of those all one way: %.1f'%max([d for d,o in near if o] or [0]))
def anyways(W):          # an act taken at random that keeps number and sum, on any list of ways
    cl=collections.defaultdict(list)
    for s in range(1<<len(W)): w=[W[i] for i in range(len(W)) if s>>i&1]; cl[(len(w),sum(a for a,b in w),sum(b for a,b in w))].append(s)
    p=list(range(1<<len(W)))
    for g in cl.values():
        for a,b in zip(g,rng.permutation(g)): p[a]=int(b)
    return p
six=W[:]
def beat(st,act):
    at=collections.defaultdict(int)
    for (x,y,i) in st: at[(x,y)]|=1<<i
    return {(x+W[i][0],y+W[i][1],i) for (x,y),s in at.items() for i in range(len(W)) if act(x,y,s)>>i&1}
for nm,W in (('six ways and one seat to stand still',six+[(0,0)]),('six ways and two seats to stand still',six+[(0,0)]*2),('six ways, two seats to stand still, six ways twice as long',six+[(0,0)]*2+[(2*a,2*b) for a,b in six])):
    P=anyways(W); hold=one=grow=turned=0; least=[]
    for run in range(300):
        s=set(); n=int(rng.integers(2,13))
        while len(s)<n: s.add((int(rng.integers(-2,3)),int(rng.integers(-2,3)),int(rng.integers(len(W)))))
        J=[]; q=[Q(s)]
        for t in range(400):
            s=beat(s,lambda x,y,z:P[z])
            if t<40: q.append(Q(s))
        grow+=bool((np.diff(q,2)>=0).all()); ways={W[a[2]] for a in s}
        d=max(sq(a[0]-b[0],a[1]-b[1]) for a in s for b in s)**.5
        if len(ways)==1: one+=1
        else: least.append(d)
    print('3. %s, act at random, 300 runs of 400 beats: the growth of the spread never got smaller in %d; at the end all one way in %d, least width of the others %.0f links'%(nm,grow,one,min(least)))
def near(st,act):        # two things at neighbouring places change ways, if the link between them is the way of one of the two (the Ellis session's act); then each goes one link
    if act:
        (p,a),(q,b)=sorted(st)[0],sorted(st)[1]; l=(q[0]-p[0],q[1]-p[1]); m=(-l[0],-l[1])
        if l in (a,b) or m in (a,b): st={(p,b),(q,a)}
    return {((p[0]+a[0],p[1]+a[1]),a) for p,a in st}
W=six[:]; hold=back=0; wide=[]; free=[]
for u in W:
    for v in W:
        if u==v: continue
        s=s0={(u,u),((0,0),v)}; f=set(s); w=0
        for t in range(400):
            s=near(s,1); f=near(f,0); (p,a),(q,b)=sorted(s); w=max(w,sq(p[0]-q[0],p[1]-q[1]))
        wide.append(w); (p,a),(q,b)=sorted(f); free.append(sq(p[0]-q[0],p[1]-q[1])**.5)
        hold+=s=={((x+200*(u[0]+v[0]),y+200*(u[1]+v[1])),a) for (x,y),a in s0}
print('4. two things, one a step of its own way ahead of the other, all %d choices of two ways; at each beat neighbours change ways: at most %d link apart at each of 400 beats, and at the end the same pair moved by 200 (u + v) in %d; without the act %.0f to %.0f links apart'%(len(wide),max(wide),hold,min(free),max(free)))
one=0
for u in W:
    for v in W:
        if u!=v: one+=near({(u,u),((0,0),v)},1)==near({(u,u),((0,0),v)},0)
print('4. after one beat, by places and ways only, without names: the act and no act give the same state in %d of 30'%one)
