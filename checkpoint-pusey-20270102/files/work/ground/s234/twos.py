from three import *
def mutual2(G,V):
    """w turns its others if each meaning other to it is there twice or not at all; only each other, as in `mutual`"""
    F,perm,m=rules(G,V); N=len(V); P=1<<np.arange(N); s=np.arange(1<<N); on=((s[:,None]>>np.arange(N))&1).astype(np.int16); T=np.full((len(s),m),-1); often=on[:,:m]+on[:,m:]
    for w in range(m):
        oth=[i for i in range(m) if i!=w and F[i,w]]; bal=(often[:,oth]!=1).all(1); t=(on*P[perm[w]]).sum(1); c=(often[:,w]>0)&bal&(t!=s); T[c,w]=t[c]
    M=T.max(1); lone=(M>=0)&((T==-1)|(T==M[:,None])).all(1); out=s.copy(); a=np.flatnonzero(lone); b=M[a]; ok=lone[b]&(M[b]==a); out[a[ok]]=b[ok]
    return on,s,out,(T>=0).sum(1),lone,often
for nm,n,e in (('pair',2,[(0,1)]),('row of 3',3,[(0,1),(1,2)])):
    G,V=start(n,e); on,s,out,k,lone,often=mutual2(G,V); N=len(V); m=N//2; ex=lambda x:((x[:,None]>>np.arange(N))&1); fl=lambda x,q:(x&~((1<<q)|(1<<(q+m))))|(((x>>q)&1)<<(q+m))|(((x>>(q+m))&1)<<q)
    print(nm,'| some turn possible',(k>0).sum(),'| one end',lone.sum(),'| act',(out!=s).sum(),'| own way back',(out[out]==s).all(),'| kept',(on.sum(1)==ex(out).sum(1)).all() and (on@V==ex(out)@V).all(),'| no sign read',all((out[fl(s,q)]==fl(out[s],q)).all() for q in range(m)))
    dirs=[(1,0),(.5,3**.5/2),(1,.3)] if n==2 else [(1,0,0),(0,1,0),(0,0,1),(1,1,1),(1,2,3),(3,-1,2)]
    for d in (.5,.25): r,sl,J=waves(G,V,out,on,d,dirs); print('  seats',d,'speed, damping:',r,'| kept at a place',sl)
    # forced? by meanings: number and joint meaning stay, no names
    F=V@G@V.T; K=[tuple(int(x)%2 for x in V[i]) for i in range(m)]; ix={v:i for i,v in enumerate(K)}; O=(F[:m,:m]%2).astype(int)
    ren=[p for p in itertools.permutations(range(m)) if all(O[p[i],p[j]]==O[i,j] for i in range(m) for j in range(i)) and all(p[ix[tuple((a+b)%2 for a,b in zip(K[i],K[j]))]]==ix[tuple((a+b)%2 for a,b in zip(K[p[i]],K[p[j]]))] for i in range(m) for j in range(i) if O[i,j])]
    st=list(itertools.product(range(3),repeat=m)); by={}
    for t in st: by.setdefault((sum(t),tuple(sum(t[i]*K[i][q] for i in range(m))%2 for q in range(n))),[]).append(t)
    act={tuple(int(x) for x in often[x]):tuple(int(y) for y in often[out[x]]) for x in s}
    c=[0,0,0]; agree=0; un=0
    for t in st:
        stab=[p for p in ren if all(t[p[i]]==t[i] for i in range(m))]; o=[u for u in by[(sum(t),tuple(sum(t[i]*K[i][q] for i in range(m))%2 for q in range(n)))] if u!=t and all(all(u[p[i]]==u[i] for i in range(m)) for p in stab)]
        c[min(len(o),2)]+=1
        if len(o)==1: un+=1; agree+=act[t]==o[0]
    print('  renamings',len(ren),'| of',len(st),'states by meanings: no other end / one / more:',c,'| the act takes the one end in',agree,'of',un)
