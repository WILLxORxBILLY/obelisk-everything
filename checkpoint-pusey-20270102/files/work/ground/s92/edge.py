import numpy as np
from math import pi
def net(k,L,off=0.):
    ax=2*pi*(np.arange(L)+off)/L; g=np.meshgrid(*[2*np.cos(ax)]*k,indexing='ij'); s=sum(g); w=1/(8*np.sqrt(2*k-s).mean()**2); return s,w
for k,L in ((1,1<<16),(2,1024),(3,128)):
    s,w=net(k,L); p=w*s; o=[]          # things at most n deep, by waves; the mean over waves of p is P(0) = 0
    for n in range(1,401):
        q=2*p*p; p=w*s+q-q.mean()
        if n in (10,50,100,200,400): U=.25-p[(0,)*k]; o.append((n,round(float(U*2*n),4)))
    print(k,'dims: weight deeper than n, times 2n:',o,'| total at a place at the edge:',round(float((1-0)/4),3),'reached',round(float(p[(0,)*k]),4))
