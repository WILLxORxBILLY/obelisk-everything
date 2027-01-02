"""An open direction has fewer ways than a rolled-up one (CHAIN step 634). Agent-written, Jan 2, 2027. Proof: RolledUp.lean.
Plain links that count 1, n at each point. d directions are open, with two links each, and the other n - 2 d links go to partners: directions that are rolled up, one link each. Steps in different directions are other, so E^2 is n - 2 d and 4 sin^2 for each open direction.
1. The logarithm of the ways for each point, for n = 6, 8, 10 and 12 and d = 0, 1, 2, ... What does each open direction more cost?
2. Is a net of places that is the same everywhere the best near by? The closed net of six links with 6 places each way. Take two links and join their four ends the other way, all pairs of a kind by lot, with the best signs. Or turn the sign of one link. Is there ever more?
3. And if one may roll up: join places that are two apart in one direction, so that the direction closes after two places. More or fewer ways for each point?"""
import itertools, math
import numpy as np
def log_ways(m,d): # m partners, d open directions
    if d==0: return math.log(1+m)/2
    k={1:4096,2:512,3:80,4:28,5:14,6:8}[d]; x=4*np.sin(2*np.pi*(np.arange(k)+.5)/k)**2; e=x
    for _ in range(d-1): e=np.add.outer(e,x).ravel()
    return float(np.log1p(m+e).mean()/2)
def places(sizes):
    d=len(sizes); X=np.array(list(itertools.product(*[range(n) for n in sizes]))); w=np.array([int(np.prod(sizes[i+1:])) for i in range(d)]); N=len(X); A=np.zeros((N,N))
    for i,n in enumerate(sizes):
        Y=X.copy(); Y[:,i]=(Y[:,i]+1)%n; s=(-1.)**X[:,:i].sum(1)*np.where((X[:,i]==n-1)&(n%4==0),-1,1); b=Y@w # a minus once round where the ring has a number of links that four divides: the winning ring sign of step 478
        A[np.arange(N),b]+=s; A[b,np.arange(N)]-=s
    return A
if __name__=='__main__':
    for n in (6,8,10,12): v=[log_ways(n-2*d,d) for d in range(0,min(6,n//2)+1)]; print('1.',n,'links : logarithm of the ways with 0, 1, 2, ... open directions',[round(x,4) for x in v],'; each open direction more costs',[round(a-b,4) for a,b in zip(v,v[1:])])
    A=places((6,6,6)); N=len(A); I=np.linalg.inv(np.eye(N)+A); rng=np.random.default_rng(17); L=np.argwhere(np.triu(A)!=0); best=[]; turn=[]
    def change(pairs): # log of det(1 + A + D) / det(1 + A) for few entries
        p=sorted({x for a,b,_ in pairs for x in (a,b)}); ix={x:i for i,x in enumerate(p)}; D=np.zeros((len(p),)*2)
        for a,b,v in pairs: D[ix[a],ix[b]]+=v; D[ix[b],ix[a]]-=v
        q=np.linalg.det(np.eye(len(p))+I[np.ix_(p,p)]@D); return math.log(q) if q>0 else -math.inf
    for _ in range(20000):
        x,y=rng.choice(len(L),2,replace=False); (a,b),(c,d)=L[x],L[y]
        if rng.random()<.5: c,d=d,c
        if len({a,b,c,d})<4 or A[a,c] or A[b,d]: continue
        best.append(max(change([(a,b,-A[a,b]),(c,d,-A[c,d]),(a,c,s),(b,d,r)]) for s in (1,-1) for r in (1,-1)))
    near=[]
    for a,b in L[rng.choice(len(L),40,replace=False)]: # links close by: all those whose ends are at most two links from a
        Z={a}|set(np.nonzero(A[a])[0]); Z|={j for i in list(Z) for j in np.nonzero(A[i])[0]}
        for c,d in L:
            if c in Z and d in Z:
                for c1,d1 in ((c,d),(d,c)):
                    if len({a,b,c1,d1})==4 and not A[a,c1] and not A[b,d1]: near.append(max(change([(a,b,-A[a,b]),(c1,d1,-A[c1,d1]),(a,c1,s),(b,d1,r)]) for s in (1,-1) for r in (1,-1)))
    for a,b in L: turn.append(change([(a,b,-2*A[a,b])]))
    print('2. two links joined the other way : tried',len(best),'by lot and',len(near),'close by; greatest change of the logarithm of all ways',round(max(best),3),'and',round(max(near),3),'; one sign turned, greatest change',round(max(turn),3))
    w=lambda s: np.linalg.slogdet(np.eye(int(np.prod(s)))+places(s))[1]/np.prod(s); print('3. closed nets, logarithm of the ways for each point : 6 by 6 by 6',round(float(w((6,6,6))),4),'; without end',round(log_ways(0,3),4),'; one, two and three directions rolled up, each to two partners',[round(log_ways(2*r,3-r),4) for r in (1,2,3)])
