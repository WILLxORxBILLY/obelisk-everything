import numpy as np
from collections import Counter,defaultdict
# signed process on one pair: word=(x,z,s) = (-1)^s X^x Z^z ; every positive comparison of every round is performed, actor and target kept apart
def mul(p,q): return (p[0]^q[0],p[1]^q[1],(p[2]+q[2]+p[1]*q[0])%2)
def B(p,q): return (p[0]*q[1]+p[1]*q[0])%2
items=[(1,0,0),(0,1,0),(1,1,0)]; start=list(items); born=[0,0,0]
for n in range(4):
    d=defaultdict(Counter); r=defaultdict(set)
    for w,b in zip(items,born): d[w[:2]][w[2]]+=1; r[w[:2]].add(b)
    print('round',n,'| copies of each meaning, by sign (+,-):',{''.join(map(str,k)):(v[0],v[1]) for k,v in d.items()},'| birth rounds seen:',[len(v) for v in r.values()])
    if n==3: break
    # the deep pass rule: the start plus one trace for each ordered positive pair of the current items
    new=list(start); nb=[0]*3; old=dict()
    for i,p in enumerate(items):
        for j,q in enumerate(items):
            if i!=j and B(p,q): new.append(mul(p,q)); nb.append(1+max(born[i],born[j]))
    items,born=new,nb
rng=np.random.default_rng(0); eq=kept=0; N=2000
for _ in range(N):
    a,b,c,d=rng.normal(size=4)
    e=np.sort(np.linalg.eigvalsh(np.full((3,3),b)+np.eye(3)*(a-b))); eq+=min(np.diff(e))<1e-9
    e=np.sort(np.linalg.eigvalsh(np.array([[a,c,c],[c,d,b],[c,b,d]]))); kept+=min(np.diff(e))>1e-9
print(f'nothing kept on the hidden pair: two equal masses in {eq}/{N}; one hidden meaning kept: three different masses in {kept}/{N}')
