import itertools, time, numpy as np; t0=time.time()
def left(d):
    V=[v for v in itertools.product((0,1),repeat=d) if any(v)]; E={v:i for i,v in enumerate(V)}; pairs=set()
    for p in itertools.permutations(range(d)):
        v=[(0,)*d]
        for k in p: w=list(v[-1]); w[k]+=1; v.append(tuple(w))
        e=[(E[tuple(y-x for x,y in zip(v[i],v[j]))],v[i]) for i,j in itertools.combinations(range(d+1),2)]
        pairs.update((a,b,tuple(z-t for t,z in zip(x,y))) for (a,x),(b,y) in itertools.product(e,e))
    key=lambda a,b,o:min((a,b,o),(b,a,tuple(-x for x in o))); no={}
    for q in sorted(pairs): no.setdefault(key(*q),len(no))
    rows={}
    for a,b,o in pairs:
        j=no[key(a,b,o)]; far=tuple(x+y for x,y in zip(o,V[b]))
        for i in range(d):
            if V[b][i]: r=rows.setdefault((a,far,i),{}); r[j]=r.get(j,0)+1; r=rows.setdefault((a,o,i),{}); r[j]=r.get(j,0)-1
    Q=np.zeros((len(no),)*2)
    for r in rows.values():
        j=np.fromiter(r,int); x=np.fromiter(r.values(),float); Q[np.ix_(j,j)]+=np.outer(x,x)
    ev=np.linalg.eigvalsh(Q); k=int((ev<1e-9*ev[-1]).sum()); return d,len(no),k,float(ev[k])
for d in (2,3,4,5): print('directions, numbers to choose, laws left, next eigenvalue',left(d),round(time.time()-t0,1),flush=True)
