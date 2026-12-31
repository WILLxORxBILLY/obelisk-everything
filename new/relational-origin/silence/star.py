"""Ordered anchor star. Check small exact minima and larger attaining constructions."""
from itertools import product
from collections import Counter

def audit(n):
    # At a fixed anchor each neighbor has one of two complementary meanings.
    # The graph of predecessors must admit this coloring, even for general B
    # (evaluate every neighbor at a fixed positive neighbor).
    best=0
    acyclic=0
    obs=Counter()
    for par in product(*[[-1]+[k for k in range(n) if k!=j] for j in range(n)]):
        cycle=False
        ok=True
        for x in range(n):
            orbit=[]
            while x!=-1 and x not in orbit:
                orbit.append(x)
                x=par[x]
            if x!=-1:
                cycle=True
                if (len(orbit)-orbit.index(x))%2:
                    ok=False
        if not ok:
            continue
        m=sum(min(2,par.count(k)) for k in range(n))
        obs[m]+=1
        best=max(best,m)
        if not cycle:
            acyclic=max(acyclic,m)
    assert best==(0 if n==1 else n)
    assert acyclic==n-1
    return sum(obs.values()),2*n-best,2*n-acyclic

def shell(h,loop):
    # anchor has meaning 1 and root 2 in the alternating plane.
    # records store actual parent addresses; only for checking witnesses.
    labels=[2]
    past={}
    targets={}
    def append(i,side):
        z=len(labels)
        labels.append(1^labels[i])
        targets[i,side]=z
        past[z]=(i,side)
        return z
    if loop and h:
        b=append(0,0)
        targets[b,0]=0
        past[0]=(b,0)
    level={0}
    for k in range(h):
        new=set()
        for i in level:
            for s in range(2):
                if (i,s) not in targets:
                    append(i,s)
                z=targets[i,s]
                assert past[z]==(i,s) and labels[z]==1^labels[i] and labels[i] in (2,3)
                new.add(z)
        assert len(new)==2**(k+1) and not level&new
        level=new
    assert len(labels)==(3*2**(h-1) if loop and h else 2**(h+1)-1)
    return len(labels)

if __name__=='__main__':
    for n in range(1,7):
        print(n,'neighbors, colorable predecessor maps, minimum deficits with and without cycles',audit(n))
    for h in [0,1,2,3,4,5,8,12]:
        print(h,'rounds, cyclic and fresh sizes excluding anchor',shell(h,True),shell(h,False))
