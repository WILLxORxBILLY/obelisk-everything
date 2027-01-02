import random, collections, sys, itertools
from multiprocessing import Pool
W=[(1,0),(1,1),(0,1),(-1,0),(-1,-1),(0,-1)]; sq=lambda a,b:a*a-a*b+b*b
class Net:
    """strings as beads: place, next bead, bead before, and which of the two sets it is in"""
    def __init__(s): s.q=[]; s.n=[]; s.p=[]; s.h=[]; s.t=0
    def add(s,A,B,at):          # A, B: the ways of the two halves, sum nothing together
        k=len(s.q); d=[z for w in zip(A,B) for z in w]; x,y=at; m=len(d)
        for i in range(m): s.q.append((x,y)); x+=d[i][0]; y+=d[i][1]; s.n.append(k+(i+1)%m); s.p.append(k+(i-1)%m); s.h.append(i%2)
        assert (x,y)==at
    def relink(s,both=True):
        at=collections.defaultdict(list); c=0
        for i,q in enumerate(s.q): at[(q,s.h[i])].append(i)
        for (q,h),l in at.items():
            if len(l)==2 and (both or h==s.t%2):
                i,j=l; a,b=s.n[i],s.n[j]; s.n[i],s.n[j]=b,a; s.p[b]=i; s.p[a]=j; c+=1
        return c
    def beat(s):
        new=s.q[:]
        for i in range(len(s.q)):
            if s.h[i]==s.t%2: a,b=s.q[s.p[i]],s.q[s.n[i]]; new[i]=(a[0]+b[0]-s.q[i][0],a[1]+b[1]-s.q[i][1])
        s.q=new; s.t+=1
    def loops(s):
        left=set(range(len(s.q))); R=[]
        while left:
            i=min(left); l=[]
            while i in left: left.remove(i); l.append(i); i=s.n[i]
            P=[0,0]
            for i in l:
                if s.h[i]==s.t%2:
                    for c in (0,1): P[c]+=s.q[s.p[i]][c]+s.q[s.n[i]][c]-2*s.q[i][c]
            R.append((len(l),tuple(P)))
        return sorted(R)
def half(m,K,rng):
    while True:
        d=[W[rng.randrange(6)] for _ in range(m)]
        if (sum(a for a,b in d),sum(b for a,b in d))==K: return d
def one(a):
    seed,(m1,K1),(m2,K2),mode=a; rng=random.Random(seed); s=Net(); s.add(half(m1,(-K1[0],-K1[1]),rng),half(m1,K1,rng),(0,0)); far=12
    s.add(half(m2,(-K2[0],-K2[1]),rng),half(m2,K2,rng),(2*K2[0]*far//m2//2*-1*1+rng.randrange(-3,4),2*K2[1]*far//m2//2*-1+rng.randrange(-3,4)))
    first=s.loops(); acts=0
    for t in range(60): s.beat(); acts+=s.relink(mode=='both')
    return first,s.loops(),acts,seed
if __name__=='__main__':
    # check: without relinking each comes back, moved by P
    rng=random.Random(1); s=Net(); s.add(half(5,(-4,0),rng),half(5,(4,0),rng),(0,0)); q=s.q[:]; L=s.loops()
    for t in range(10): s.beat()
    print('one string of 10, P as read:',L,'moved by',(s.q[0][0]-q[0][0],s.q[0][1]-q[0][1]))
    for mode in ('both','active'):
        with Pool() as pool: R=pool.map(one,[(k,(3,(0,0)),(5,(4,0)),mode) for k in range(40000)],500)
        c=collections.Counter(); ex={}
        for f,l,a,k in R:
            key=tuple((n,sq(*P)) for n,P in l); key=tuple(sorted(key)); c[key if len(key)<=3 else ('%d loops'%len(key),)]+=1; ex.setdefault(key,k)
            assert sum(n for n,P in l)==16 and tuple(map(sum,zip(*[P for n,P in l])))==tuple(map(sum,zip(*[P for n,P in f])))
        print(mode,'first',R[0][0],'| acts at all in',sum(a>0 for _,_,a,_ in R)); print([ (k,v) for k,v in c.most_common(16)]); w=tuple(sorted([(8,28),(8,28)])); print('wanted (8 links, P^2 = 28) twice:',c.get(w,0),ex.get(w))
