from random_long import *
import random_long as R
for seed in range(1,7):
    R.rng=np.random.default_rng(seed)
    S,B,cnt,P=setup(6,[(i,i+1) for i in range(5)]); N=len(S)
    x=np.array([cnt.get(s,0) for s in S],float); a=np.argmax(x>0); x[a]=60; x0=x.copy()
    for top in (100,200,1000,1e4,1e6,1e9,1e12):
        x,o=run(x,P,N,top); print(seed,top,'zero counts',int((x==0).sum()),'counts below 10:',int((x<10).sum()),'min',x.min())
