from attack_log import edges
import numpy as np
rng=np.random.default_rng(2)
S,B=edges(5); ix={s:i for i,s in enumerate(S)}; N=len(S); J=np.array([[ix[w^u] for u in S if B(u,w)] for w in S]); I=np.array([[ix[u] for u in S if B(u,w)] for w in S])
def step(l):
    a=l[I]+l[J]; m=a.max(1); r=m+np.log(np.exp(a-m[:,None]).sum(1)); return r-r.max()
slow=0
for sp in (3e3,3e4,1e5):
  for rep in range(6):
    l=(rng.random(N) if rep%2 else rng.integers(0,3,N)*1.0)*sp; l-=l.max(); t=0; tr=[]
    while l.max()-l.min()>1e-9 and t<250000:
        if t%25000==0: tr.append(round(float(np.max(l[I]-l[J])),1))
        l=step(l); t+=1
    print('spread',sp,'settled at round',t if l.max()-l.min()<=1e-9 else 'not yet','| largest ln ratio every 25,000 rounds',tr)
