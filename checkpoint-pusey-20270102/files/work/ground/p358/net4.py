"""scratch: the same in any number of directions d. Gaps stand on the pieces with d - 1 corners (links for d = 3, triangles for d = 4). G: gaps by lengths; A: sizes of these pieces by lengths; H = A^T G"""
import numpy as np, itertools, math, time
def run(d,s,jit,seed=1):
    rng=np.random.default_rng(seed); T=[]
    for o in itertools.product(range(s),repeat=d):
        for P in itertools.permutations(range(d)):
            p=np.array(o); t=[tuple(p)]
            for k in P: p=p+np.eye(d,dtype=int)[k]; t.append(tuple(p))
            T.append(t)
    w=lambda p:tuple(int(x)%s for x in p); V={}; pos={}
    for t in T:
        for p in t:
            if w(p) not in V: V[w(p)]=len(V); pos[w(p)]=rng.normal(size=d)*jit
    xyz=lambda p:np.array(p,float)+pos[w(p)]; n=d+1; pr=list(itertools.combinations(range(n),2)); hi=[tuple(x for x in range(n) if x not in q) for q in pr]
    def name(ps):
        ps=sorted(ps); b=np.min(np.array(ps),0); c=[tuple(np.array(p)) for p in ps]; r=min((tuple(int(x) for x in np.array(p)-np.floor_divide(np.array(q),s)*s) for p in c) for q in c for _ in (0,)) if False else None
        q=ps[0]; sh=np.floor_divide(np.array(q),s)*s; return tuple(tuple(int(x) for x in np.array(p)-sh) for p in ps)
    E={};F={};R=[];er=[];fr=[]
    for t in T:
        e=[]
        for i,j in pr:
            a=name([t[i],t[j]])
            if a not in E: E[a]=len(E); R.append((V[w(a[0])],V[w(a[1])],xyz(a[1])-xyz(a[0])))
            e.append(E[a])
        er.append(e); f=[]
        for h in hi: a=name([t[i] for i in h]); F.setdefault(a,len(F)); f.append(F[a])
        fr.append(f)
    ell=np.array([np.linalg.norm(r[2]) for r in R])
    def parts(L):
        D=np.zeros((n,n))
        for (i,j),x in zip(pr,L): D[i,j]=D[j,i]=x*x
        g=np.array([[(D[0,i]+D[0,j]-D[i,j])/2 for j in range(1,n)] for i in range(1,n)]); h=np.linalg.inv(g); B=np.zeros((n,n)); B[1:,1:]=h; B[0,1:]=-h.sum(0); B[1:,0]=-h.sum(1); B[0,0]=h.sum()
        th=[math.acos(-B[k,l]/math.sqrt(B[k,k]*B[l,l])) for k,l in pr]; ar=[]
        for h_ in hi:
            m=np.array([[(D[h_[0],i]+D[h_[0],j]-D[i,j])/2 for j in h_[1:]] for i in h_[1:]]); ar.append(math.sqrt(max(np.linalg.det(m),0))/math.factorial(d-2))
        return np.array(th),np.array(ar)
    nE,nF=len(E),len(F); Gm=np.zeros((nF,nE)); Am=np.zeros((nF,nE)); gap=np.full(nF,2*math.pi); seen=set(); cache={}
    for e,f in zip(er,fr):
        L=ell[e]; key=tuple(np.round(L,9))
        if key not in cache:
            th,_=parts(L); J=np.zeros((len(pr),len(pr))); Q=J.copy()
            for k in range(len(pr)): u=L.copy(); u[k]+=1e-5; v=L.copy(); v[k]-=1e-5; a,b=parts(u),parts(v); J[:,k]=(a[0]-b[0])/2e-5; Q[:,k]=(a[1]-b[1])/2e-5
            cache[key]=(th,J,Q)
        th,J,Q=cache[key]
        for a,x in zip(f,th): gap[a]-=x
        Gm[np.ix_(f,e)]-=J
        for a,x in enumerate(f):
            if x not in seen: seen.add(x); Am[x,e]=Q[a]
    D=np.zeros((nE,d*len(V)+d*(d+1)//2))
    for q,(a,b,v) in enumerate(R):
        u=v/ell[q]; D[q,d*a:d*a+d]-=u; D[q,d*b:d*b+d]+=u; c=d*len(V)
        for i in range(d):
            for j in range(i,d): D[q,c]=u[i]*v[j]+(u[j]*v[i] if i!=j else 0); c+=1
    H=Am.T@Gm; rk=lambda X:np.linalg.matrix_rank(X,tol=1e-6*np.linalg.norm(X,2)); return V,R,E,F,ell,gap,Gm,Am,H,D,rk
if __name__=='__main__':
    for d,s,j in ((3,3,0),(3,3,.06),(4,3,0),(4,3,.04)):
        t0=time.time(); V,R,E,F,ell,gap,Gm,Am,H,D,rk=run(d,s,j); u,sv,_=np.linalg.svd(Gm,full_matrices=False); L=u[:,sv>1e-6*sv[0]]; qd,_=np.linalg.qr(D); 
        rng=np.random.default_rng(2); tau=rng.normal(size=len(E)); uu,ss,_=np.linalg.svd(D,full_matrices=False); uu=uu[:,ss>1e-9*ss[0]]; tau-=uu@(uu.T@tau)          # balanced news
        free=Am@np.linalg.lstsq(Am.T@Am,tau,rcond=1e-9)[0]; out=np.linalg.norm(free-L@(L.T@free))/np.linalg.norm(free); geo=np.linalg.lstsq(H,tau,rcond=1e-9)[0]
        print('directions',d,'moved' if j else 'even net',': points',len(V),'links',len(E),'places for gaps',len(F),'; largest gap %.0e'%abs(gap).max(),'; H against H turned %.0e'%(abs(H-H.T).max()/abs(H).max()),'; rank G',rk(Gm),'rank H',rk(H),'; moves and stretches',rk(D),'; H on them %.0e'%(abs(H@D).max()/abs(H).max()),'; rank H + these = links:',rk(H)+rk(D)==len(E),'\n     balanced news: part of the free mean that comes from no lengths %.3f'%out,'; lengths that answer the news are there, error %.0e'%(np.linalg.norm(H@geo-tau)/np.linalg.norm(tau)),round(time.time()-t0,1),flush=True)
