"""The net of three ties is a flat net of squares and its moments (CHAIN step 614). Agent-written, Jan 2, 2027. Proof: Weave.lean.
The net of step 490 in d directions. Its links act in 2 d sets, one set at each moment: forth in direction 1 to d, then back in direction 1 to d, and again. A knot is a place at one of its moments, tied to the same place a moment before and after, and over the link that acts.
1. How many knots are 1, 2, 3, ... ties away, and how long are the shortest rings? For d = 2 beside the numbers of the Ellis session's run 109 (3, 6, 12, 24, 35, 48, 69, 86 and ten), and for d = 1, 3 and 4.
2. How does the number within r ties grow: as which power of r? And how many directions has the net: independent rings of its pattern.
3. Does each moment use links that do not touch, and does each link act once in each turn?"""
import itertools, math
import numpy as np
def near(d,u):
    *p,t=u; i=t%(2*d); q=list(p)
    if i<d: q[i]+=1; s=t+d
    else: q[i-d]-=1; s=t-d
    return (tuple(p)+(t-1,),tuple(p)+(t+1,),tuple(q)+(s,))
def shells(d,r,start=0):
    u=(0,)*d+(start,); seen={u}; Z=[u]; out=[]
    for _ in range(r):
        N=[]
        for x in Z:
            for y in near(d,x):
                if y not in seen: seen.add(y); N.append(y)
        Z=N; out.append(len(Z))
    return out
def ring(d,start=0): # shortest ring through a knot: two ways out that meet again
    u=(0,)*d+(start,); best=99
    for first in near(d,u):
        D={first:1}; Z=[first]
        while Z and best>2*D[Z[0]]:
            N=[]
            for x in Z:
                for y in near(d,x):
                    if x==first and y==u: continue
                    if y==u: best=min(best,D[x]+1)
                    elif y not in D: D[y]=D[x]+1; N.append(y)
            Z=N
    return best
if __name__=='__main__':
    for d in (1,2,3,4): print('1.',d,'direction(s) : knots 1, 2, 3, ... ties away',shells(d,8),'; shortest ring',ring(d),'; alike from each moment of a turn',all(shells(d,8,t)==shells(d,8) for t in range(2*d)))
    for d,r in ((1,80),(2,40),(3,26)): s=np.cumsum([1]+shells(d,r)); print('2.',d,'direction(s) : between',r//2,'and',r,'ties the number grows as the power',round(math.log(s[r]/s[r//2])/math.log(2),2),'; kinds',2*d,', ties of the pattern',3*d,', independent rings',3*d-2*d+1)
    for d in (2,3):
        ok=True; used={}
        for p in itertools.product(range(4),repeat=d):
            for t in range(2*d):
                T=(t-d*sum(p))%(2*d); *q,s=near(d,p+(t,))[2]; l=frozenset([p,tuple(x%4 for x in q)]); used.setdefault(T,[]).append(l)
        for T,l in used.items(): c=[x for y in set(l) for x in y]; ok&=len(c)==len(set(c)) and all(l.count(x)==2 for x in set(l))
        print('3.',d,'directions, closed net of 4 : links that act at one moment do not touch',ok,'; each link acts once in a turn',len({x for l in used.values() for x in l})==d*4**d and sum(len(set(l)) for l in used.values())==d*4**d)
