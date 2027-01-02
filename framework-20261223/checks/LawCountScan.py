"""Which laws for lengths are possible at all? (CHAIN step 366.) Needs BendNewsScan.py and NewtonScan.py beside it. Agent-written, Jan 1, 2027.
A net in d directions: the grid of whole numbers, each cell cut along its long diagonal. At each link a small change of the square of its length. A law gives at each link a number, a sum of the changes at other links with fixed weights. Asked of it: (1) it reads only links that lie in one cell with the link; (2) it is the same at each place; (3) a counts for b as b for a; (4) it does not notice a move of points. To move the point x by w changes the square of the link b from x by - 2 b.w and the one to x by 2 b.w. So all conditions are in whole numbers, and no metric is used anywhere, only which points are next to which.
1. How many laws are left? Exactly: the rank of the conditions over the whole numbers below a large prime. That can not be more than the true rank, so there are at most so many laws. For five directions in decimals.
2. At least so many: the one law of three directions, in whole numbers, laid into the ten families of flat slices of the net in four directions. Each is a law, exactly, and the ten are independent.
3. What the ten are. For long waves a law has the energy e^{acmp} e^{bdnq} S_pq k_a k_b h_cd h_mn with a symmetric S: ten numbers, as a metric has. Is the map from laws to S one to one? Which S has Regge's law (area times gap, step 358) on the square and on skewed nets?
4. Laws that are also the same under all swaps of the four directions: how many? (Washburn and Allahyarov, arXiv 2612.04409, find for laws of areas just one beside Regge's.)
5. S with all four directions alike, and with the sign of one turned: waves, and a mass at rest.
6. Irregular closed nets in three directions, (2) not asked: how many laws are left? In decimals, points moved by lot."""
import os, sys, itertools, math, numpy as np
from multiprocessing import Pool
sys.dont_write_bytecode=True; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
import BendNewsScan as BN, NewtonScan as NS
def conditions(d):
    V=[v for v in itertools.product((0,1),repeat=d) if any(v)]; E={v:i for i,v in enumerate(V)}; pairs=set()
    for p in itertools.permutations(range(d)):
        v=[(0,)*d]
        for k in p: w=list(v[-1]); w[k]+=1; v.append(tuple(w))
        e=[(E[tuple(y-x for x,y in zip(v[i],v[j]))],v[i]) for i,j in itertools.combinations(range(d+1),2)]; pairs.update((a,b,tuple(z-t for t,z in zip(x,y))) for (a,x),(b,y) in itertools.product(e,e))
    no={}
    for q in sorted(pairs): no.setdefault(key(*q),len(no))
    rows={}
    for a,b,o in pairs:
        j=no[key(a,b,o)]; far=tuple(x+y for x,y in zip(o,V[b]))
        for i in range(d):
            if V[b][i]: r=rows.setdefault((a,far,i),{}); r[j]=r.get(j,0)+1; r=rows.setdefault((a,o,i),{}); r[j]=r.get(j,0)-1
    return V,pairs,no,list(rows.values())
def key(a,b,o): return min((a,b,o),(b,a,tuple(-x for x in o)))
def dense(rows,n):
    R=np.zeros((len(rows),n),np.int64)
    for r,q in enumerate(rows):
        for j,x in q.items(): R[r,j]=x
    return np.unique(R,axis=0)
def rank(A,p=2147483629):
    A=A%p; r=0
    for c in range(A.shape[1]):
        n=np.nonzero(A[r:,c])[0]
        if len(n)==0: continue
        k=r+n[0]; A[[r,k]]=A[[k,r]]; A[r]=A[r]*pow(int(A[r,c]),-1,p)%p; o=np.nonzero(A[:,c])[0]; o=o[o!=r]; A[o]=(A[o]-A[o,c][:,None]*A[r]%p)%p; r+=1
        if r==len(A): break
    return r
def zeros(rows,n):
    Q=np.zeros((n,n))
    for r in rows: j=np.fromiter(r,int); x=np.fromiter(r.values(),float); Q[np.ix_(j,j)]+=np.outer(x,x)
    e=np.linalg.eigvalsh(Q); k=int((e<1e-9*e[-1]).sum()); return k,float('%.1g'%e[k])
def count(d):
    V,pairs,no,rows=conditions(d); n=len(no)
    if d<5: r=rank(dense(rows,n)); return d,n,n-r
    return d,n,zeros(rows,n)[0]
def irregular(a):
    name,f,s=a; T=getattr(BN,f)(s); rng=np.random.default_rng(7); wr=lambda p:tuple(int(x)%k for x,k in zip(p,s)); P={}; pos={}
    for t in T:
        for p in t:
            if wr(p) not in P: P[wr(p)]=len(P); pos[wr(p)]=rng.normal(size=3)*.08
    X=lambda p:np.array(p,float)+pos[wr(p)]; E={}; vec=[]; no={}; R={}
    for t in T:
        e=[]
        for i,j in itertools.combinations(range(4),2):
            a,b=t[i],t[j]; d=tuple(np.subtract(b,a)); k=min((P[wr(a)],P[wr(b)],d),(P[wr(b)],P[wr(a)],tuple(-x for x in d)))
            if k not in E: E[k]=len(E); A,B=(a,b) if k[0]==P[wr(a)] and k[2]==d else (b,a); vec.append((k[0],k[1],X(B)-X(A)))
            e.append(E[k])
        for a,b in itertools.product(e,e): no.setdefault((min(a,b),max(a,b)),len(no))
    for (a,b),j in no.items():
        for x,y in {(a,b),(b,a)}:
            f,g,v=vec[y]
            for i in range(3): r=R.setdefault((x,g,i),{}); r[j]=r.get(j,0)+v[i]; r=R.setdefault((x,f,i),{}); r[j]=r.get(j,0)-v[i]
    return name,'points',len(P),'links',len(E),'numbers to choose',len(no),'laws left',*zeros(list(R.values()),len(no))
SP=[(i,j) for i in range(4) for j in range(i,4)]
def four():
    out=[]; V3,p3,no3,rows3=conditions(3); R3=dense(rows3,len(no3)); v=np.linalg.svd(R3.astype(float))[2][-1]; v/=abs(v[abs(v)>1e-9]).min(); w=np.round(v).astype(np.int64); V,pairs,no,rows=conditions(4); n=len(no); R=dense(rows,n); L=[]; ok=not (R3@w).any()
    for kind in [(i,None) for i in range(4)]+[(i,j) for i in range(4) for j in range(i+1,4)]:
        def up(x): x=list(x); i,j=kind; return tuple(x[:i]+[0]+x[i:]) if j is None else tuple(x[:j]+[x[i]]+x[j:])
        q=np.zeros(n,np.int64)
        for a,b,o in p3: t=(V.index(up(V3[a])),V.index(up(V3[b])),up(o)); ok&=t in pairs; q[no[key(*t)]]=w[no3[key(a,b,o)]]
        ok&=not (R@q).any(); L.append(q)
    L=np.array(L); out.append(('2. the law of three directions has the whole numbers',sorted(set(w.tolist())),'; all ten slices are laws, exactly:',bool(ok),'; independent: rank',rank(L.copy())))
    eps=np.zeros((4,)*4); rng=np.random.default_rng(1)
    for p in itertools.permutations(range(4)): eps[p]=round(np.linalg.det(np.eye(4)[list(p)]))
    F=[];W=[]
    for _ in range(60):
        k=rng.normal(size=4); k*=1e-3/np.linalg.norm(k); h=rng.normal(size=(4,4)); h=h+h.T; z=np.array([np.array(v)@h@np.array(v)*np.exp(.5j*np.dot(k,v)) for v in V]); q=np.zeros(n)
        for a,b,o in pairs: q[no[key(a,b,o)]]+=(np.conj(z[a])*z[b]*np.exp(1j*np.dot(k,o))).real
        W.append(q/1e-6); T=np.einsum('acmp,bdnq,a,b,cd,mn->pq',eps,eps,k,k,h,h,optimize=True)/1e-6; F.append([T[i,j]+(T[j,i] if i!=j else 0) for i,j in SP])
    W,F=np.array(W)@L.T,np.array(F); X=np.linalg.lstsq(F,W,rcond=None)[0]; out.append(('3. laws to S: rank of the map',int(np.linalg.matrix_rank(X,tol=1e-6*abs(X).max())),'; misfit below 1e-6:',bool(abs(F@X-W).max()<1e-6*abs(W).max())))
    mat=lambda s:np.array([[s[SP.index((min(i,j),max(i,j)))] for j in range(4)] for i in range(4)])
    for name,net in (('square',NS.Net(np.eye(4))),)+tuple(('skewed',NS.Net(np.eye(4)+rng.uniform(-.15,.15,(4,4)))) for _ in range(3)):
        A={};Gm={};seen={};c=np.zeros(n); ln=[np.linalg.norm(np.array(v)@net.M) for v in V]
        for (t,e,o),x in net.a.items(): A.setdefault(t,[]).append((e,o,x))
        for t,e,o,x in net.g: q=Gm.setdefault(t,{}); q[e,o]=q.get((e,o),0.)+x
        for t in A:
            for a,oa,x in A[t]:
                for (b,ob),y in Gm[t].items(): q=(a,b,tuple(int(z) for z in np.subtract(ob,oa))); seen[q]=seen.get(q,0.)+x*y/(4*ln[a]*ln[b])
        for q,x in seen.items():
            if q in pairs: c[no[key(*q)]]=x
        y=np.linalg.lstsq(L.T.astype(float),c,rcond=None)[0]; S=mat(X@y); g=net.M@net.M.T; r=(S*g).sum()/(g*g).sum(); out.append(('   Regge on a',name,'net: it is one of the ten, to 1e-8:',bool(np.linalg.norm(L.T@y-c)<1e-8*np.linalg.norm(c)),'; its S is the metric of the net times a number, to 1e-5:',bool(abs(S-r*g).max()<1e-5*abs(S).max())))
    G=[]
    for p in itertools.permutations(range(4)): s=lambda x:tuple(x[i] for i in p); m=np.zeros(n,int); [m.__setitem__(no[key(a,b,o)],no[key(V.index(s(V[a])),V.index(s(V[b])),s(o))]) for a,b,o in pairs]; G.append(L[:,m])
    out.append(('4. laws that are the same under all swaps of directions:',int(np.linalg.matrix_rank(sum(G).astype(float)))))
    inv=np.linalg.inv(X)
    def H(S,k):
        c=L.T@(inv@np.array([S[i,j] for i,j in SP])); M=np.zeros((15,15),complex)
        for a,b,o in pairs: M[a,b]+=c[no[key(a,b,o)]]*np.exp(1j*np.dot(k,o))
        return M
    for name,S in (('all four alike',np.eye(4)),('one sign turned',np.diag([1,1,1,-1.]))):
        d=np.array([1,2,2])/3; w=[]
        for s in (0.,.5,.9,1.,1.1,2.): v=np.sort(np.linalg.svd(H(S,np.append(.02*d,s*.02)),compute_uv=False))/4e-4; w.append((s,int((v<1e-3).sum())))
        k=np.append(.02*d,0.); M=H(S,k); u,s,vt=np.linalg.svd(M); q=s>1e-7*s[0]; l=vt.conj().T[:,q]@((u.conj().T[q]@np.eye(15)[V.index((0,0,0,1))])/s[q]); rows=[v for v in V if sum(v)<4]; x=np.linalg.lstsq(np.array([[(1 if i==j else 2)*v[i]*v[j] for i,j in SP] for v in rows]),np.array([l[V.index(v)]*np.exp(-.5j*np.dot(k,v)) for v in rows]),rcond=None)[0]; h=mat(x); a=h[:3,:3]; psi=-(k@k*np.trace(a)-k[:3]@a@k[:3])/(4*k@k); out.append(('5.',name,': (speed of a wave, patterns that the law does not answer)',w,'; mass at rest: change of the square of space over that of time',round(float((-2*psi/h[3,3]).real),3)))
    return out
if __name__=='__main__':
    with Pool(4) as P:
        c=P.map_async(count,(2,3,4,5),1); f=P.apply_async(four); i=P.map_async(irregular,[('three directions, cells in six','cubes6',(3,3,3)),('three directions, cells in five','cubes5',(4,4,4))],1)
        print('1. (directions, numbers to choose, laws left)',c.get())
        for x in f.get(): print(*x)
        for x in i.get(): print('6.',*x)
