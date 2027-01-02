import numpy as np, time
from base import *
def setup(r):
    N,b=tab(r); b=np.array(b,bool); idx=np.array([[y^z for y in range(N)] for z in range(N)]); return N,b,idx
def step(D,z,b,idx): # doubled balances: D -> 2D' = 2D + s(D(y)-D(y+z))
    s=np.where(b[z],-1,1); return 2*D+s*(D-D[:,idx[z]])
for r,L in ((2,5),(3,3)):
    N,b,idx=setup(r); D=np.zeros((1,N),np.int64); D[0,0]=1
    Bm=b.astype(np.int64); plain=[b[a] for a in range(1,N)]
    for l in range(1,L+1):
        D=np.concatenate([step(D,z,b,idx) for z in range(1,N)])
        S=D<0
        # closed under making: for y,z in S with B=1, y+z in S
        bad=0
        for i in range(0,len(S),20000):
            s=S[i:i+20000]; viol=np.zeros(len(s),bool)
            for z in range(1,N): viol|= (s[:,[z]] & s & b[z] & ~s[:,idx[z]]).any(1)
            bad+=int(viol.sum())
        pl=sum(int((S==p).all(1).sum()) for p in plain)
        print(r,'pairs,',l,'visits:',len(S),'histories; not closed',bad,'; equal to a plain reading',pl,flush=True)
# one act more than the start for each yes, with another view: "is there a second thing that nothing present tells apart from y?"
import random; rnd=random.Random(4)
for r in (1,2,3):
    N,b,idx=setup(r); f=0
    for _ in range(30):
        Y=[y for y in range(1,N) if rnd.random()<.5]; R=list(range(N))
        for y in Y:
            u=next(u for u in range(N) if b[u][y]); R.append(u^(u^y)); assert b[u][u^y]
        got=[y for y in range(N) if sum(all(b[s][t]==b[s][y] for s in R) for t in R)>1]; f+=got!=Y
    print(r,'pairs: other view, one act per yes: failures',f)
