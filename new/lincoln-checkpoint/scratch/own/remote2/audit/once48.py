# The rule OnceInStep by program, bare frame: each two meet once, nothing goes deeper while two that are there and less deep have not met. Which of the two goes first is drawn.
import random
K={'x':1,'y':2}
def run(seed,D):
    r=random.Random(seed); T=[('x',1,0),('y',2,0)]; met=set(); name=['x','y']; acts=0
    while True:
        P=[(max(T[i][2],T[j][2]),i,j) for i in range(len(T)) for j in range(i) if T[i][1]!=T[j][1] and (i,j) not in met]
        d=min(P)[0]
        if d>D: break
        L=[p for p in P if p[0]==d]; r.shuffle(L)
        for _,i,j in L:
            met.add((i,j)); a,b=(i,j) if r.random()<.5 else (j,i); T.append(((a,b),T[a][1]^T[b][1],d+1)); acts+=1
    def one(u,v,ix): return ix.get((ix.get((ix.get((u,v)),u)),ix.get((u,v))))
    def two(u,v,ix):
        w=ix.get((u,v)); return ix.get((ix.get((ix.get((u,w)),u)),v))
    ix={t[0]:i for i,t in enumerate(T)}
    both=sum(1 for (u,v) in [t[0] for t in T if isinstance(t[0],tuple)] if one(u,v,ix) is not None and two(u,v,ix) is not None)
    return acts,both
print('acts, pairs (u,v) with both ways there:',[run(s,3) for s in range(5)])
