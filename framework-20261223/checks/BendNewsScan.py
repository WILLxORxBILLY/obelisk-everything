"""The bend is the news (CHAIN step 358). Alone. Agent-written, Jan 1, 2027.
1. Closed flat nets in three directions. M: what the gap at each link does when the length of each link changes, a little. Is M the same when turned (symmetric)? Which changes of lengths does no gap notice? Compared with the moves of single points and the even stretches of the whole. Nets: Ellis's net of cut cubes with 64 and 96 places, cubes cut in six, and both with all points moved by lot.
2. Free ring signs on Ellis's net: a sign for each link and each of 200 pieces, each way once. The gap at a link is the count of the signs of its ring; links with the same ring share it. Told is a news: the sum of a pattern times the counts. The mean of the counts for one unit of news (from the mean products, 30,000 draws), against the pattern, and the part of it that comes from no lengths. Once for a balanced pattern, once for news of one link alone.
3. The same question in four directions. Gaps stand on triangles there. G: gaps by lengths, A: areas by lengths, H = A turned times G. News is told as the work that it does when lengths change. Balanced news: does the free mean come from lengths, and are there lengths that answer it? Fixed seeds."""
import sys, math, itertools, numpy as np
from multiprocessing import Pool
def cubes5(s):
    """each cube cut in five cells, the colours of the cubes alternate (s even)"""
    T=[]
    for o in itertools.product(*map(range,s)):
        c=[tuple(np.add(o,d)) for d in itertools.product((0,1),repeat=3)]; ev=[p for p in c if sum(p)%2==0]; od=[p for p in c if sum(p)%2]; T.append(ev)
        for p in od: T.append([p]+[q for q in ev if sum(abs(np.subtract(p,q)))==1])
    return T
def cubes6(s):
    """each cube cut in six cells along its long diagonal"""
    T=[]
    for o in itertools.product(*map(range,s)):
        for P in itertools.permutations(range(3)):
            p=np.array(o); t=[tuple(p)]
            for d in P: p=p+np.eye(3,dtype=int)[d]; t.append(tuple(p))
            T.append(t)
    return T
def angles(L):
    """six dihedral angles of a cell from its six lengths, order 01 02 03 12 13 23"""
    pr=[(0,1),(0,2),(0,3),(1,2),(1,3),(2,3)]; D=np.zeros((4,4))
    for (i,j),l in zip(pr,L): D[i,j]=D[j,i]=l*l
    G=np.array([[(D[0,i]+D[0,j]-D[i,j])/2 for j in (1,2,3)] for i in (1,2,3)]); H=np.linalg.inv(G); B=np.zeros((4,4)); B[1:,1:]=H; B[0,1:]=-H.sum(0); B[1:,0]=-H.sum(1); B[0,0]=H.sum()
    o=[]
    for (i,j) in pr: k,l=[x for x in range(4) if x not in (i,j)]; o.append(math.acos(-B[k,l]/math.sqrt(B[k,k]*B[l,l])))
    return np.array(o)
def net(T,s,jit=0.,seed=0):
    rng=np.random.default_rng(seed); w=lambda p:tuple(int(x)%k for x,k in zip(p,s)); pos={}; E={}; R=[]; V={}
    for t in T:
        for p in t:
            if w(p) not in V: V[w(p)]=len(V); pos[w(p)]=rng.normal(size=3)*jit
    xyz=lambda p:np.array(p,float)+pos[w(p)]; rows=[]
    for t in T:
        for i,j in itertools.combinations(range(4),2):
            a,b=V[w(t[i])],V[w(t[j])]; v=xyz(t[j])-xyz(t[i]); d=tuple(np.subtract(t[j],t[i])); key=(a,b,d) if (a,d)<(b,tuple(-x for x in d)) else (b,a,tuple(-x for x in d)); vv=v if key[0]==a and key[2]==d else -v
            if key not in E: E[key]=len(E); R.append((key[0],key[1],vv))
            rows.append(E[key])
    rows=np.array(rows).reshape(len(T),6); ell=np.array([np.linalg.norm(r[2]) for r in R]); M=np.zeros((len(E),len(E))); gap=np.full(len(E),2*math.pi)
    for r in rows:
        L=ell[r]; gap[r]-=0; th=angles(L)
        for a,x in zip(r,th): gap[a]-=x
        J=np.zeros((6,6)); h=1e-5
        for k in range(6): u=L.copy(); u[k]+=h; v=L.copy(); v[k]-=h; J[:,k]=(angles(u)-angles(v))/(2*h)
        M[np.ix_(r,r)]-=J
    # moves of the points and even stretches of the whole
    D=np.zeros((len(E),3*len(V)+6)); q=0
    for e,(a,b,v) in enumerate(R):
        n=v/ell[e]; D[e,3*a:3*a+3]-=n; D[e,3*b:3*b+3]+=n; D[e,3*len(V):]=[n[0]*v[0],n[1]*v[1],n[2]*v[2],n[0]*v[1]+n[1]*v[0],n[0]*v[2]+n[2]*v[0],n[1]*v[2]+n[2]*v[1]]
    return V,R,ell,gap,M,D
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
        ps=sorted(ps)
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
def nets(a):
    name,f,s,j=a; V,R,ell,gap,M,D=net(globals()[f](s),s,j,5); rk=lambda A:np.linalg.matrix_rank(A,tol=1e-6*np.linalg.norm(A,2)); return name,'places',len(V),'links',len(R),'; largest gap below 1e-13:',bool(abs(gap).max()<1e-13),'; M turned is M, to 1e-8:',bool(abs(M-M.T).max()<1e-8*abs(M).max()),'; rank of M',int(rk(M)),'; moves and stretches',int(rk(D)),'; no gap notices them, to 1e-8:',bool(abs(M@D).max()<1e-8*abs(M).max()),'; the two make up all links:',bool(rk(M)+rk(D)==len(R))
def signs():
    s=(4,4,4); T=cubes5(s); V,R,ell,gap,M,D=net(T,s); E=len(R); w=lambda p:tuple(int(x)%k for x,k in zip(p,s)); key={}
    for e,(a,b,v) in enumerate(R): d=tuple(int(round(x)) for x in v); key[a,b,d]=e; key[b,a,tuple(-x for x in d)]=e
    ring=[set() for _ in range(E)]
    for t in T:
        L=lambda i,j:key[V[w(t[i])],V[w(t[j])],tuple(int(x) for x in np.subtract(t[j],t[i]))]
        for i in range(4):
            for j in range(i+1,4): k,l=[x for x in range(4) if x not in (i,j)]; ring[L(i,j)]^={L(k,l)}
    kinds=sorted({frozenset(r) for r in ring},key=sorted); no={r:i for i,r in enumerate(kinds)}; of=np.array([no[frozenset(r)] for r in ring]); 
    Q=np.zeros((E,len(kinds))); Q[np.arange(E),of]=1                       # gap at a link = count of its ring
    mult=Q.sum(0); u,sv,_=np.linalg.svd(M); L=u[:,sv>1e-6*sv[0]]; away=lambda g:float(np.linalg.norm(g-L@(L.T@g))/np.linalg.norm(g))
    rng=np.random.default_rng(358); N=200; idx=np.array([sorted(r)+[E]*(6-len(r)) for r in kinds])
    h=np.zeros(E); near=[e for e,(a,b,_) in enumerate(R) if a==0 or b==0]; h[near]=rng.normal(size=len(near)); c=M@h          # balanced: the gaps that some change of lengths near one place would make
    assert np.allclose(Q@((Q.T@c)/mult),c); cr=(Q.T@c)/mult; one=np.zeros(len(kinds)); one[of[near[0]]]=1.
    acc={'balanced':[0.,np.zeros(len(kinds)),cr],'one link':[0.,np.zeros(len(kinds)),one]}; draws=0
    for _ in range(60):
        y=np.zeros((500,len(kinds)),np.int32)
        for k in range(N): x=np.ones((500,E+1),np.int8); x[:,:E]=rng.integers(0,2,(500,E),dtype=np.int8)*2-1; y+=np.prod(x[:,idx],2)
        draws+=500
        for a in acc.values(): t=y@a[2]; a[0]+=float((t*t).sum()); a[1]+=(y*t[:,None]).sum(0)
    for name,(tt,yt,p) in acc.items():
        m=Q@(yt/tt*np.dot(p,p)); q=Q@p; print('  ',name,'news: mean gaps for one unit of news, against the pattern of the news: error',round(float(np.linalg.norm(m-q)/np.linalg.norm(q)),3),'; chance alone gives',round(math.sqrt(len(kinds)/draws),3),'; part of the mean that comes from no lengths',round(away(m),3),'; of the pattern itself',round(away(q),3),'; largest mean gap where no news speaks, over the largest',round(float(abs(m[abs(q)<1e-9]).max()/abs(m).max()),3))
    print('  ',draws,'draws,',N,'pieces at each of',len(kinds),'rings')
def directions(a):
    d,s,j=a; V,R,E,F,ell,gap,Gm,Am,H,D,rk=run(d,s,j); u,sv,_=np.linalg.svd(Gm,full_matrices=False); L=u[:,sv>1e-6*sv[0]]; rng=np.random.default_rng(2); tau=rng.normal(size=len(E)); uu,ss,_=np.linalg.svd(D,full_matrices=False); uu=uu[:,ss>1e-9*ss[0]]; tau-=uu@(uu.T@tau)
    free=Am@np.linalg.lstsq(Am.T@Am,tau,rcond=1e-9)[0]; out=np.linalg.norm(free-L@(L.T@free))/np.linalg.norm(free); geo=np.linalg.lstsq(H,tau,rcond=1e-9)[0]; err=np.linalg.norm(H@geo-tau)/np.linalg.norm(tau)
    return d,'directions,','points moved' if j else 'even net','; points',len(V),'links',len(E),'places for gaps',len(F),'; H turned is H, to 1e-8:',bool(abs(H-H.T).max()<1e-8*abs(H).max()),'; rank of H',int(rk(H)),'moves and stretches',int(rk(D)),'; part of the free mean that comes from no lengths',abs(round(float(out),3)),'; lengths answer the news:',bool(err<1e-6)
if __name__=='__main__':
    with Pool(4) as P:
        a=P.map_async(nets,[('five cells a cube','cubes5',(4,4,4),0),('five cells a cube','cubes5',(4,4,6),0),('five cells a cube, points moved','cubes5',(4,4,4),.06),('six cells a cube','cubes6',(3,3,3),0),('six cells a cube, points moved','cubes6',(4,4,4),.06)],1); b=P.map_async(directions,[(3,3,0),(3,3,.06),(4,3,0),(4,3,.04)],1); a,b=a.get(),b.get()
    print('1. gaps by lengths')
    for x in a: print('  ',*x)
    print('2. free ring signs'); signs(); print('3. three and four directions')
    for x in b: print('  ',*x)
