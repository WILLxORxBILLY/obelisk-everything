"""Two nets, one small cube (CHAIN step 598). Agent-written, Jan 2, 2027. Proof for the cube: SameCube.lean.
The Ellis session's net (run 109): four kinds, each tied with each, unrolled in three directions, three ties at each knot, shortest rings of ten. My net (step 490): six links at each place, shortest rings of four.
1. Is the cell of eight knots, by kind and colour, the small cube? Shortest ring, and colour of ties.
2. Which signs on the ties give the most ways (step 478)? All choices that are the same in each cell of four knots, all 64, with a closed net of 24 cells each way; and beside it signs drawn by lot on a closed net of 4 cells each way.
3. How do things go there (the round of all ways)? What share of all waves turns slower than w, for smaller and smaller w? If waves of no turn are single points, as in my net, where things go as light does, the share falls 8 times for each half of w. If they are lines it falls 4 times, and if they are whole surfaces 2 times."""
import itertools, math
import numpy as np
TIES=[(0,1,(0,0,0)),(0,2,(0,0,0)),(0,3,(0,0,0)),(1,2,(1,0,0)),(2,3,(0,1,0)),(3,1,(0,0,1))] # kind, kind, cells on
def closed(n,signs): # the whole table of a closed net of n cells each way, n even; a tie counts + from the even colour to the odd
    at=lambda k,c: 4*((c[0]%n)*n*n+(c[1]%n)*n+c[2]%n)+k; A=np.zeros((4*n**3,)*2); t=0
    for c in itertools.product(range(n),repeat=3):
        for a,b,d in TIES: i,j=at(a,c),at(b,tuple(x+y for x,y in zip(c,d))); e=1 if ((a!=0)+sum(c))%2==0 else -1; A[i,j]+=e*signs[t%len(signs)]; A[j,i]-=e*signs[t%len(signs)]; t+=1
    return A
def waves(n,signs,half=0): # E of all waves: the ties as seen from the even colour. Going from the even to the odd colour and back is the same for knots of one kind, but for a minus: waves of the plain table, turned by half a round in each direction
    k=2*np.pi*(np.arange(n)+half)/n; K=np.array(np.meshgrid(k,k,k,indexing='ij')).reshape(3,-1); H=np.zeros((K.shape[1],4,4),complex)
    for (a,b,d),s in zip(TIES,signs): p=s*np.exp(1j*(np.array(d)@K)); H[:,a,b]+=p; H[:,b,a]+=p.conj()
    return np.linalg.eigvalsh(H)
def ring(n):
    A=abs(closed(n,[1])); N=[list(np.nonzero(r)[0]) for r in A]; best=99
    d={0:0}; up={0:-1}; Q=[0]
    for u in Q:
        for v in N[u]:
            if v not in d: d[v]=d[u]+1; up[v]=u; Q.append(v)
            elif up[u]!=v: best=min(best,d[u]+d[v]+1)
    return best
if __name__=='__main__':
    n=6; A=closed(n,[1]); kind=np.arange(4*n**3)%4; cell=np.arange(4*n**3)//4; s=(cell//36+cell//6%6+cell%6)%2; corner=np.array([[c^(k==i) for i in (1,2,3)] for k,c in zip(kind,s)]).astype(int); i,j=np.nonzero(A); print('1. ties at each knot',set((A!=0).sum(1).tolist()),', shortest ring',ring(n),'; each tie goes along one edge of the cube',bool((abs(corner[i]-corner[j]).sum(1)==1).all()),', the three ties of a knot along three',bool(all(len({tuple(corner[b]) for b in np.nonzero(r)[0]})==3 for r in A)))
    lg=lambda E: float(np.log1p(E**2).mean()/2); sg=list(itertools.product((1,-1),repeat=6)); v=[round(lg(waves(24,x)),6) for x in sg]; L=sorted(set(v),reverse=True); t=np.linalg.slogdet(np.eye(256)+closed(4,[1]))[1]/256; rng=np.random.default_rng(16); lots=[np.linalg.slogdet(np.eye(256)+closed(4,rng.choice([1,-1],384)))[1]/256 for _ in range(300)]
    print('2. logarithm of the number of ways for each knot, by signs alike in each cell',L[:4],'and how many choices give each',[v.count(x) for x in L[:4]],'; on a closed net of 4 cells: all alike',round(t,4),', the best and the mean of 300 drawn by lot',round(max(lots),4),round(float(np.mean(lots)),4),'; the table and the waves agree',bool(abs(t-lg(waves(4,[1]*6)))<1e-9))
    best=sg[v.index(L[0])]; ws=(.4,.2,.1,.05); out=[]
    for h in (.13,.37,.71): out.append(abs(waves(72,best,h)).ravel())
    E=np.concatenate(out); f=[float((E<w).mean()) for w in ws]; k=2*np.pi*(np.arange(144)+.31)/144; c=4*np.sin(k)**2; M=np.sqrt(c[:,None,None]+c[None,:,None]+c[None,None,:]).ravel(); g=[float((M<w).mean()) for w in ws]
    print('3. share of waves with E below',ws,': the net with three ties',[round(x,5) for x in f],'falls by',[round(a/b,1) for a,b in zip(f,f[1:])],'; my net',[round(x,6) for x in g],'falls by',[round(a/b,1) for a,b in zip(g,g[1:])])
