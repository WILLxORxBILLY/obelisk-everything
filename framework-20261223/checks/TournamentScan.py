"""Shared worlds and shares (CHAIN step 410). Agent-written, Jan 2, 2027. Proofs: Tournament.lean.
1. n things of weight one at a place. All ways to meet in pairs or stay alone, each once: which part of u does v act on, and is it alike both ways? Next to it the n worlds of a tournament.
2. A world whose meetings are mutual, run on: x meets p, x goes on as [x, p] and p as [p, x], both mean x + p. Partners by lot. Does it stop, that is, is no thing other to any? Starts: two linked pairs; rings of places; closed nets of places in three directions, each place other to its next ones."""
import random, itertools
from fractions import Fraction as Q
from multiprocessing import Pool
def ways(L):
    if not L: yield {}; return
    a,R=L[0],L[1:]
    for w in ways(R): yield {a:a,**w}
    for b in R:
        for w in ways([x for x in R if x!=b]): yield {a:b,b:a,**w}
def net(name):
    if name=='two linked pairs': return 4,[2,1,8,4]
    k,m=name.split(); m=int(m)
    if k=='ring': return m,[(1<<((i+1)%m))|(1<<((i-1)%m)) for i in range(m)]
    idx=lambda x:x[0]%m+m*(x[1]%m)+m*m*(x[2]%m); A=[0]*m**3
    for x in itertools.product(range(m),repeat=3):
        for v in ((1,0,0),(0,1,0),(0,0,1)):
            for s in (1,-1): A[idx(x)]|=1<<idx([a+s*b for a,b in zip(x,v)])
    return m**3,A
def run(a):
    name,seed,acts=a; n,A=net(name); r=random.Random(seed); L=[1<<i for i in range(n)]; I=A[:]; t=0
    while t<acts:
        for _ in range(200):
            i,j=r.sample(range(n),2)
            if bin(I[i]&L[j]).count('1')&1: break
        else:
            P=[(i,j) for i in range(n) for j in range(i) if bin(I[i]&L[j]).count('1')&1]
            if not P: return name,t,True,0
            i,j=r.choice(P)
        L[i]=L[j]=L[i]^L[j]; I[i]=I[j]=I[i]^I[j]; t+=1
    return name,t,False,sum(bin(x).count('1') for x in L)/n
if __name__=='__main__':
    print('1. things : ways to meet, part of u that v acts on, part that stays alone, alike both ways ; in the tournament')
    for n in range(2,8):
        W=list(ways(list(range(n)))); t=[[Q(sum(w[u]==v for w in W),len(W)) for v in range(n)] for u in range(n)]; T=[[Q(sum((k-u)%n==v for k in range(n)),n) for v in range(n)] for u in range(n)]
        print('  ',n,':',len(W),',',t[0][1],',',t[0][0],',',all(t[u][v]==t[v][u] for u in range(n) for v in range(n)),';',{str(x) for y in T for x in y})
    J=[('two linked pairs',s,2000) for s in range(4)]+[(f'ring {n}',s,2000) for n in (4,6,8,10) for s in range(4)]+[(f'net {m}',s,200*m**3) for m in (3,4) for s in range(2)]
    with Pool(4) as p: R=p.map(run,J)
    print('2. start : meetings before it stops, run by run ; or still going, and then how many places a meaning holds')
    for name in dict.fromkeys(x[0] for x in R): print('  ',name,':',' ; '.join('%d'%t if stop else 'still going at %d, %.0f'%(t,p) for m,t,stop,p in R if m==name))
