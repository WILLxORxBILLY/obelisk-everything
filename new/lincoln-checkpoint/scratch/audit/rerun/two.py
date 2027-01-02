# Two pairs, every ordered pair of different meanings (silent ones too). Right angles as linear conditions on the weights.
import numpy as np, itertools
def pc(v): return bin(v).count('1')&1
def eps(u,v): return -1 if pc(u[1]&v[0]) else 1       # sign of the product u*v
def B(u,v): return pc(u[0]&v[1])^pc(u[1]&v[0])
for r in (1,2):
    G=[(x,z) for x in range(2**r) for z in range(2**r) if x or z]; P=[(u,v) for u in G for v in G if u!=v]; ix={p:i for i,p in enumerate(P)}
    add=lambda u,v:(u[0]^v[0],u[1]^v[1]); sq=lambda u:eps(u,u); R=[]
    for u,v in P:
        s=add(u,v)
        e=np.zeros(len(P)); e[ix[(u,v)]]+=eps(u,v)*sq(s); e[ix[(s,v)]]+=eps(s,v)*sq(u); R.append(e)
        e=np.zeros(len(P)); e[ix[(u,v)]]+=eps(u,v)*sq(s); e[ix[(u,s)]]+=eps(u,s)*sq(v); R.append(e)
    # weights are never negative, so any row with two + entries forces both to 0
    zero={i for e in R for i in np.nonzero(e)[0] if np.all(e[np.nonzero(e)]>0) or np.all(e[np.nonzero(e)]<0)}
    keep=[i for i in range(len(P)) if i not in zero]; A=np.array(R)[:,keep]
    print(f'{r} pair(s): ordered pairs {len(P)}, forced to zero {len(zero)}, all silent ones: {zero=={ix[p] for p in P if not B(*p)}}, free weights left {len(keep)-np.linalg.matrix_rank(A)}')
