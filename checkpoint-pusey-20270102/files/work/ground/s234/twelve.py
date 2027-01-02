import numpy as np, itertools, collections
src=open('/home/user/obelisk-everything/framework-20261223/checks/ThreeWaysScan.py',encoding='utf8').read(); exec(src[:src.index("print('1. and 2.')")])
G,V=start(4,[(0,1),(1,2),(2,3)]); m=len(V)//2; K=[tuple(int(x)%2 for x in V[i]) for i in range(m)]; ix={v:i for i,v in enumerate(K)}; F=(V@G@V.T)[:m,:m]%2; T=np.array(K); nm=[''.join('abcd'[j] for j in range(4) if k[j]) for k in K]; n=0
for t in itertools.product(range(3),repeat=m):
    odd=[w for w in range(m) if t[w]==1]
    if not any(F[a,b] for a in odd for b in odd): continue
    to=[]; ok=True
    for v in range(m):
        u=tuple((T[v]+sum((F[v,w]*T[w] for w in odd),np.zeros(4,int)))%2) if t[v] else None
        if t[v] and u not in ix: ok=False; break
        to.append(ix[u] if t[v] else None)
    if not ok: continue
    new=[0]*m
    for v in range(m):
        if t[v]: new[to[v]]+=t[v]
    if ((np.array(new)-np.array(t))@T%2).any() or max(new)>2 or tuple(new)==t: continue
    n+=1; deg={nm[w]:sum(int(F[w,x]) for x in odd) for w in odd}
    if n<=4 or n==12: print(n,'once:',[nm[w] for w in odd],'twice:',[nm[w] for w in range(m) if t[w]==2],'| each once-one has so many others among them:',deg,'| moves:',{nm[v]:nm[to[v]] for v in range(m) if t[v] and to[v]!=v},'| once after:',[nm[w] for w in range(m) if new[w]==1])
    back=[0]*m; o2=[w for w in range(m) if new[w]==1]
    for v in range(m):
        if new[v]: back[ix.get(tuple((T[v]+sum((F[v,w]*T[w] for w in o2),np.zeros(4,int)))%2),0)]+=new[v]
    if n==1 or n==12: print('   own way back',tuple(back)==t)
print(n)
