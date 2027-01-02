import sys, itertools
src=open('/home/user/obelisk-everything/algorithm-20261223/checks/forced_replays.py').read()
a=src.index('from math import comb'); b=src.index('path5=[(0,1)')
import numpy as np
exec("import itertools\n"+src[a-30 if False else a:b].replace("rng=np.random.default_rng(7)","rng=np.random.default_rng(7)"))
n=7; r=1; S=[(i,i+1) for i in range(r)]; E=[(i,i+1) for i in range(n-1)]
X,mv,view=descent_model(n,E,{e:e for e in E},S)
for seed in (1,2,3):
    print(seed, exact_blocks(X,mv,view,seed=seed))
for n in (5,6,7):
    Ek=list(itertools.combinations(range(n),2)); X,mv,view=descent_model(n,Ek,{e:e for e in Ek},[])
    print('K',n,exact_blocks(X,mv,view))
    Et=[(i,i+1) for i in range(n-1)]; X,mv,view=descent_model(n,Et,{e:e for e in Et},[])
    print('tree',n,exact_blocks(X,mv,view))
