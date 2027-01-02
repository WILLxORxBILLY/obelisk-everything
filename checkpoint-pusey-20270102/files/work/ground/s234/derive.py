import numpy as np, itertools, collections
src=open('/home/user/obelisk-everything/framework-20261223/checks/ThreeWaysScan.py',encoding='utf8').read(); exec(src[:src.index("print('1. and 2.')")])
def added(nm,n,e):
    """all of it, added up at one beat, by meanings: v becomes v + the sum of all that are other to it there. Done only where the number and the whole stay (nothing is no thing) and no meaning is there more than twice. The same as `whole`?"""
    G,V=start(n,e); m=len(V)//2; K=[tuple(int(x)%2 for x in V[i]) for i in range(m)]; ix={v:i for i,v in enumerate(K)}; F=(V@G@V.T)[:m,:m]%2; T=np.array(K); c=collections.Counter(); bad=0
    for t in itertools.product(range(3),repeat=m):
        odd=[w for w in range(m) if t[w]==1]; new=[0]*m; ok=True; why=''
        for v in range(m):
            if t[v]:
                u=tuple((T[v]+sum((F[v,w]*T[w] for w in odd),np.zeros(n,int)))%2)
                if not any(u): ok=False; why='a thing would become nothing'; break
                if u not in ix: ok=False; why='a thing would become one that is not there'; break
                new[ix[u]]+=t[v]
        if ok and ((np.array(new)-np.array(t))@T%2).any(): ok=False; why='the whole would not stay'
        if ok and max(new)>2: ok=False; why='more than twice'
        calm=not any(F[a,b] for a in odd for b in odd); r=tuple(new) if ok else t
        # what `whole` does by meanings
        q=t
        if calm:
            z=[0]*m
            for v in range(m): z[ix[tuple((T[v]+sum((F[v,w]*T[w] for w in odd),np.zeros(n,int)))%2)]]+=t[v]
            q=tuple(z)
        bad+=r!=q; c[('fires' if ok else 'stop: '+why,'odd ones silent' if calm else 'two odd ones other')]+=1
    print(nm,3**m,'states | differs from the act in',bad,'|',dict(c))
added('pair',2,[(0,1)]); added('row of 3',3,[(0,1),(1,2)]); added('row of 4',4,[(0,1),(1,2),(2,3)])
