"""Step 178, second road. A row of items; all that is ready goes at each beat; things are kept one by one, each with its makers. A way goes to a maker or to something made, and costs the beats between.
1. The least number of beats from the first item to each other one, over all ways, against 2 x (the least s with d <= 2^s), d the links the two span. 2. Places within b beats of a place. 3. Everything that
can be made at the edge (step 158, row: 1/(4(4d^2-1))) beside the beats. Python standard library only. Agent-written, Dec 30, 2026."""
import heapq
from fractions import Fraction
from math import log2
clog=lambda d: (d-1).bit_length()
def rounds(n,B):
    T=[(i,i+1) for i in range(n)]; dep=[0]*n; kin=[[] for _ in range(n)]; done=set()
    for b in range(1,B+1):
        by={}
        for i,(p,q) in enumerate(T):
            by.setdefault(p,[]).append(i); by.setdefault(q,[]).append(i)
        new=[(i,j) for l in by.values() for i in l for j in l if len(set(T[i])&set(T[j]))==1 and (i,j) not in done]
        for i,j in new:
            done.add((i,j)); k=len(T); T.append(tuple(sorted(set(T[i])^set(T[j])))); dep.append(b); kin.append([i,j]); kin[i].append(k); kin[j].append(k)
    return T,dep,kin
def least(n,B):
    T,dep,kin=rounds(n,B); best={0:0}; h=[(0,0)]
    while h:
        c,i=heapq.heappop(h)
        if c>best[i]: continue
        for j in kin[i]:
            x=c+abs(dep[i]-dep[j])
            if x<best.get(j,1e9): best[j]=x; heapq.heappush(h,(x,j))
    return len(T),[best.get(i) for i in range(n)]
for n,B in ((3,3),(4,3),(5,3),(8,3)):
    N,l=least(n,B); want=[2*clog(i+1) for i in range(n)]
    print('row of',n,'items,',B,'beats:',N,'things. Least beats from the first item to each:',l); assert l==want
assert all(clog(a+b)<=max(clog(a),clog(b))+1 for a in range(1,300) for b in range(1,300))
print('places within b beats of a place, b = 2, 4, .. 12: on a row',[sum(1 for x in range(-99,100) if x and 2*clog(abs(x))<=b)+1 for b in range(2,13,2)],'| on a square net',[1+sum(1 for x in range(-70,71) for y in range(-70,71) if (x,y)!=(0,0) and 2*clog(abs(x)+abs(y))<=b) for b in range(2,13,2)])
P=lambda d: Fraction(1,4*(4*d*d-1))
print('row, all that can be made, at the edge: weight for d links, times 2^(2 log2 d):',['%d: %.5f'%(d,float(P(d))*2**(2*log2(d))) for d in (1,2,4,8,16,64,256)],'| 1/16 = 0.0625')
