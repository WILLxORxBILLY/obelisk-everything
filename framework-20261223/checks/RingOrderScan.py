"""Around a ring the order of acting has one fact (CHAIN step 470). Agent-written, Jan 2, 2027. Proofs: RingOrder.lean, OneMotion.lean.
1. Rings of 3 to 7 things, all orders. Orders are put together when silent neighbours change places and when the first acts last. How many classes, and which numbers does the way round have in each? And how many motions that no change of names makes equal (the program OneMotionScan)?
2. Every linked start of 2 to 5 things, up to names, and all its orders: is the class told by the numbers of all its rings, no more and no less?
3. No beats at all. Each time any thing may act that has not acted since a thing other to it began to wait: two that are other take turns. Runs by lot in starts without a round and in rings, until each thing has acted 12 times. Is the whole motion that of 12 beats?"""
import itertools, os, random, sys
sys.dont_write_bytecode=True; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
import OneMotionScan as O, AskingSides as S
def classes(adj):
    n=len(adj); par={}
    def find(x):
        while par[x]!=x: par[x]=par[par[x]]; x=par[x]
        return x
    L=list(itertools.permutations(range(n)))
    for l in L: par[l]=l
    for l in L:
        m=l[1:]+l[:1]; par[find(l)]=find(m)
        for i in range(n-1):
            if l[i+1] not in adj[l[i]]: m=l[:i]+(l[i+1],l[i])+l[i+2:]; par[find(l)]=find(m)
    C={}
    for l in L: C.setdefault(find(l),[]).append(l)
    return list(C.values())
def rings(adj): # all ways round that come to no thing twice, each once
    n=len(adj); out=[]
    def go(p):
        for u in adj[p[-1]]:
            if u==p[0] and len(p)>2 and p[1]<p[-1]: out.append(tuple(p))
            elif u>p[0] and u not in p: go(p+[u])
    for v in range(n): go([v])
    return out
def number(l,r): at={v:i for i,v in enumerate(l)}; return sum(1 if at[r[i]]<at[r[(i+1)%len(r)]] else -1 for i in range(len(r)))
def run(adj,R,times,first):
    n=len(adj); c=[0]*n; out=[]; at={v:i for i,v in enumerate(first)}          # on each link the one that stands first in the order begins
    while min(c)<times:
        may=[v for v in range(n) if c[v]<times and all(c[u]==c[v] if at[v]<at[u] else c[u]==c[v]+1 for u in adj[v])]; v=R.choice(may); c[v]+=1; out.append(v)
    return out
if __name__=='__main__':
    for n in range(3,8):
        C=classes(O.ring(n)); r=tuple(range(n)); num=[sorted({number(l,r) for l in c}) for c in C]; mot=len({O.told(O.ring(n),c[0]) for c in C})
        print('ring of',n,': classes of orders',len(C),'; the number of the way round in each',sorted(num),'; motions told apart without names',mot)
    k=bad=0
    for n in range(2,6):
        for adj in S.linked(n):
            C=classes(adj); G=rings(adj); num=[{tuple(number(l,r) for r in G) for l in c} for c in C]; k+=1; bad+=not(all(len(x)==1 for x in num) and len({min(x) for x in num})==len(C))
    print('linked starts of 2 to 5 things',k,'; starts where the class is not just the numbers of the rings',bad)
    R=random.Random(5); t=w=0
    for adj in (O.arm(1,2,2),O.arm(1,2,3),O.arm(1,2,4),O.ring(5),O.ring(6)):
        for _ in range(40): first=R.sample(range(len(adj)),len(adj)); t+=1; w+=O.motion(adj,run(adj,R,12,first))!=O.motion(adj,first*12)
    print('runs without beats, two that are other take turns',t,'; not the motion of 12 beats in',w)
