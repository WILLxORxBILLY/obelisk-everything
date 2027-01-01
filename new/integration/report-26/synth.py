from bench import *
import random
g=random.Random(2027)
p=load('data/trace')['plans'][-1];sched=[]
for j,(f,r) in enumerate(p['routes']):
 a=[w for w,t in zip(F,p['labels'])if t==j]; q=Counter(I[w]for w in a)
 y=sorted(q);z=len(q); l={I[w]:len(w)for w in a}
 # assignment of forward slots. sort inverse earliest deadline, fallback singleton as last.
 r=y.copy(); e=[i for i in y if q[i]==1]
 def cost(r):
    d={v:33-2*l[v]-min(z-1,j+1) for j,v in enumerate(r)}
    b=max(e,key=lambda i:d[i])
    rev=sorted((v for v in r if v!=b),key=d.get)+[b]
    return 50*(q[r[-1]]==2)+sum(max(0,min(z-1,j+1)-d[v])**2 for j,v in enumerate(rev)),rev
 for trial in range(50):
    g.shuffle(r);c,rev=cost(r)
    for t in range(1500):
        if not c:break
        u,v=g.sample(range(z),2);r[u],r[v]=r[v],r[u]
        d,b=cost(r)
        if d<=c:c,rev=d,b
        else:r[u],r[v]=r[v],r[u]
    if not c:break
 print(j,trial,c,flush=True);assert not c
 sched.append([r[:],rev])
emit('routes',sched)
