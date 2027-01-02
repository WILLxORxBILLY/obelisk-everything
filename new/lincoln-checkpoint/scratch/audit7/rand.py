# random starts and random sets of probes Y: is my rule exact? complete search where the state space is small.
from small import *; import random
R=random.Random(11); tot=mis=skip=0; kinds={}
import time; t0=time.time()
while time.time()-t0<50:
    n=R.randint(1,4); prs=list(itertools.combinations(range(n),2)); E=[e for e in prs if R.random()<.5]
    Y=R.sample(range(1,2**n),R.randint(1,min(4,2**n-1))); s=Sys(n,E,Y); m,full=s.bfs(200_000)
    if not full and m<2**len(Y): skip+=1; continue
    p=predict(n,E,Y); tot+=1; mis+=p!=(m==2**len(Y)); kinds[(p,m==2**len(Y))]=kinds.get((p,m==2**len(Y)),0)+1
print('random starts of 1-4 items, 1-4 probes:',tot,'decided,',skip,'undecided at cap | mismatches',mis,kinds)
