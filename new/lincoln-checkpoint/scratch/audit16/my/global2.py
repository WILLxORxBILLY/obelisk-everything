# Independent check of result 7. NOT per-thing search: one breadth-first search over ALL hands of at most 2 allowed things up to N parts.
# A hand is a frozenset. Moves: pick x or y; let two others act, keep the result and any of the rest; drop anything.
import sys
from collections import Counter
N=int(sys.argv[1])
mean={}; size={}; 
def mk(a,b):
    t=(a,b); mean[t]=mean[a]^mean[b]; size[t]=size[a]+size[b]; return t
X,Y='x','y'; mean[X],mean[Y]=1,2; size[X]=size[Y]=1
by={1:[X,Y]}
for n in range(2,N+1): by[n]=[mk(a,b) for i in range(1,n) for a in by[i] for b in by[n-i] if mean[a]!=mean[b]]
assert all(mean[t]!=0 for t in mean)
def close(k):
    seen={frozenset()}; todo=[frozenset()]; got=set()
    while todo:
        H=todo.pop(); got|=H; out=[]
        for s in (X,Y):
            if len(H)<k and s not in H: out.append(H|{s})
        L=list(H)
        for a in L:
            out.append(H-{a})
            for b in L:
                if mean[a]!=mean[b] and size[a]+size[b]<=N:
                    w=mk(a,b)
                    # keep any part of H of at most k-1 things: by dropping afterwards it is enough to take the maximal ones
                    if len(H)<k: out.append(H|{w})
                    else:
                        for d in L: out.append((H-{d})|{w})
        for G in out:
            if G not in seen: seen.add(G); todo.append(G)
    return got,len(seen)
got,ns=close(2)
print('hands of 2 seen',ns)
for n in by:
    miss=[t for t in by[n] if t not in got]
    print('parts',n,'allowed',len(by[n]),'made with 2:',len(by[n])-len(miss),'not made with 2:',len(miss), miss[:1])
