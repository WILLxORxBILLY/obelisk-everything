"""A reversible local selector. Neither its position nor its tick is an input.
The only numeric parameters used by choose are the visible index and an 8-bit read.
"""
from collections import Counter
from fractions import Fraction as Q
import sys
if not __debug__:
    raise RuntimeError("Use assertions")
F,V,U,K=286,8,512,256
N=F+V
# 277 flat names allocated in seven parts of 40,40,40,40,39,39,39.
sizes=[40]*4+[39]*3+[9]
starts=[sum(sizes[:j]) for j in range(8)]
def group(f):
    return max(j for j in range(8) if starts[j]<=f)

def route(j,t):
    return starts[j]+(t%sizes[j] if j<7 else ((t+1)&-(t+1)).bit_length()-1)
def incoming(f):
    return (f,F+group(f),0)
def outgoing(f):
    j=group(f)
    return f,F+(j+1)%8,(0 if j!=7 else (1<<(f-starts[j]+1))-1)
def prev(j,t):
    a=(t-1)%K
    while route(j,a)!=route(j,t): a=(a-1)%K
    return a

def choose(i,t,packed=False):
    if i>=F:
        j=i-F
        f=route(j,t)
        return incoming(f), t if packed else (prev(j,t)+1)%K
    j=group(i)
    if route(j,t)==i:
        return outgoing(i),(t+(j==7))%K
    assert not packed
    return incoming((i+1)%F),(t+1)%K

def press(i,u,actor):
    # F18 in the legal span. Write the record vector as one-hot.
    f,v,d=actor
    assert 0<=f<F<=v<N and 0<=d<U
    if (i!=f)^(i!=v):
        record=(1<<i)^(1<<f)^(1<<v)
        assert record.bit_count()==1
        return record.bit_length()-1,u^d
    return i,u
def word(i,u):
    return (u&63)|(((i-F)^(u&7)^((u>>3)&7))<<6)|((u>>6)<<9)

def verify(packed):
    names={(i,t) for i in range(N) for t in range(K)
           if not packed or i>=F or route(group(i),t)==i}
    start=(F,0)
    z=start
    u=0
    tour=[]
    while names:
        i,t=z
        cmd,c=choose(i,t,packed)
        names.remove(z)
        tour.append((i,t,u,cmd))
        a,u=press(i,u,cmd)
        z=a,c
    assert z==start and u==256
    assert len(tour)==(4096 if packed else 75264)
    acts=Counter(a for i,t,r,a in tour if i in a[:2])
    menu={a for i in range(F) for a in (incoming(i),outgoing(i))}
    assert len(menu)==572 and set(acts)==menu and set(a for _,_,_,a in tour)==menu
    assert all(acts[incoming(i)]==acts[outgoing(i)] for i in range(F))
    flat=Counter()
    signs=Counter()
    active=[]
    for k in (0,256):
        for i,t,r,cmd in tour:
            if i<F:flat[i]+=1
            else:
                assert t==r
                signs[word(i,r^k)]+=1
            if i in cmd[:2]: active.append((i,r^k,cmd))
    assert set(signs)==set(range(4096)) and set(signs.values())=={1}
    assert set(flat)==set(range(F))
    if not packed:assert set(flat.values())=={512}
    print("Compressed" if packed else "Live","projected states",len(tour),
          "actors",len(menu),"ticks",2*len(tour),"moving",len(active))
    print("Flat visits and number of flats",sorted(Counter(flat.values()).items()))
    print("Each signed word once. Early fraction",Q(4096,2*len(tour)))
    # The uniquely routed flat of index 285 occurs once as an entry per lap.
    assert acts[incoming(F-1)]==1
    return active,tour

def feedback():
    # A single extra read is supplied: does u equal zero?
    # Two cycles trade one flat block each, without changing either endpoint.
    swap={0:40,40:0}
    changed=set()
    def step(z):
        i,t,u=z
        cmd,b=choose(i,t)
        j,a=press(i,u,cmd)
        if i==F and u==0 and t in swap:
            changed.add(z)
            b=choose(i,swap[t])[1]
        if i==0 and u==0 and t in swap:
            changed.add(z)
            b=swap[t]
        return j,b,a
    both=set()
    for r in (0,40):
        start=(F,0,r)
        z=start
        flat=Counter()
        signs=Counter()
        while True:
            assert z not in both
            both.add(z)
            i,t,u=z
            if i<F:flat[i]+=1
            else: signs[word(i,u)]+=1
            z=step(z)
            if z==start:break
        assert len(signs)==4096 and set(signs.values())=={1}
        assert len(flat)==286 and all(flat[i]==512 for i in range(1,F))
        assert flat[0]==(536 if r==0 else 488)
        print("Feedback, initial rank",r,"flat zero visits",flat[0],"other flats 512, signs 1")
    assert len(changed)==4 and len(both)==301056

def miss():
    z=(F,0)
    seen=Counter()
    u=0
    for _ in range(2*N*K):
        i,t=z
        if i>=F:seen[i,u]+=1
        (f,v,d),b=choose(i,t)
        # Enter and leave v1 at t=1 with one extra low-bit shift at both boundaries.
        if v==F+1 and t==1 and (i==v or i==f): d^=1
        j,u=press(i,u,(f,v,d))
        z=j,b
    assert (z,u)==((F,0),0)
    bad=[(i,u,seen[i,u]) for i in range(F,N) for u in range(U) if seen[i,u]!=1]
    assert bad==[(F+1,0,2),(F+1,1,0),(F+1,256,2),(F+1,257,0)]
    print("Omit one target, exceptional (profile,rank,count)",bad)

if __name__=='__main__':
    print("Python",sys.version.split()[0])
    full,tour=verify(False)
    small,_=verify(True)
    assert full==small
    print("Same complete ordered moving events in both selectors")
    # Occupied flat states in packed mode fail closure under a manual exchange.
    assert route(0,1)==1 and press(F,1,incoming(0))==(0,1)
    feedback()
    miss()
    print("PASS")
