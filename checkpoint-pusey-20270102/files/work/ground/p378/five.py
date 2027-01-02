"""scratch for Ellis: second order in five directions, with moves of one single point only. Fewer demands can only leave more laws, so if just one of the first order laws is left here, just one is left in all (Regge's is always left)."""
import itertools, sys, time, numpy as np; t0=time.time()
sub=lambda x,y:tuple(a-b for a,b in zip(x,y)); add=lambda x,y:tuple(a+b for a,b in zip(x,y))
def key(*q): return min(tuple(sorted((k,sub(o,r)) for k,o in q)) for _,r in q)
def run(d,G):
    V=[v for v in itertools.product((0,1),repeat=d) if any(v)]; E={v:i for i,v in enumerate(V)}; o=(0,)*d; cells=[]
    for p in itertools.permutations(range(d)):
        v=[o]
        for k in p: w=list(v[-1]); w[k]+=1; v.append(tuple(w))
        cells.append([(E[sub(v[j],v[i])],v[i]) for i,j in itertools.combinations(range(d+1),2)])
    L={}; near=[{tuple((k,sub(q,r)) for k,q in c) for c in cells for b,r in c if b==a} for a in range(len(V))]
    one={}; two={}; Q={}; row={}; IK=[(i,k) for i in range(d) for k in range(i,d)]; gg=np.array([G[i][k]*(1 if i==k else 2) for i,k in IK],float)
    LX=[];QX=[]
    for a in range(len(V)):
        B={x for c in near[a] for x in c}; seen=set()
        for b,ob in B:
            j=L.setdefault(key((a,o),(b,ob)),len(L))
            for p,s in ((add(ob,V[b]),1.),(ob,-1.)):
                for i in range(d):
                    if V[b][i]: q=one.setdefault((a,p,i),{}); q[j]=q.get(j,0.)+s
                LX.append((row.setdefault((a,p),len(row)),j))
        for c in near[a]:
            for x in c:
                for y in c:
                    if (x,y) in seen: continue
                    seen.add((x,y)); (b,ob),(e,oe)=x,y; eb={add(ob,V[b]):1.,ob:-1.}
                    for p,s in ((add(oe,V[e]),1.),(oe,-1.)):
                        if p in eb: QX.append((row.setdefault((a,p),len(row)),Q.setdefault(key((a,o),x,y),len(Q)),b,e,2*s*eb[p]))
    n=len(L); M=np.zeros((n,n))
    for r in one.values(): j=np.fromiter(r,int); x=np.fromiter(r.values(),float); M[np.ix_(j,j)]+=np.outer(x,x)
    ev,U=np.linalg.eigh(M); z=int((ev<1e-9*ev[-1]).sum()); N=U[:,:z]; m=len(IK); R=len(row)*m; print('directions',d,'first order laws',z,'; triples used',len(Q),'demands',R,round(time.time()-t0,1),flush=True)
    AL=np.zeros((R,z))
    for r,j in LX: AL[r*m:r*m+m]+=np.outer(gg,N[j])
    V_=np.array(V,float); bc=np.array([[[V_[b][i]*V_[e][k]+(V_[b][k]*V_[e][i] if i!=k else 0.) for i,k in IK] for e in range(len(V))] for b in range(len(V))])
    r=np.array([q[0] for q in QX]); j=np.array([q[1] for q in QX]); w=(np.array([q[4] for q in QX])[:,None]*bc[[q[2] for q in QX],[q[3] for q in QX]]); nz=int((w!=0).sum()); print('numbers in the demands',nz,round(time.time()-t0,1),flush=True)
    if R>20000: return
    # the demands times their turned table, triple by triple
    C=np.zeros((R,R)); o_=np.argsort(j,kind='stable'); r,j,w=r[o_],j[o_],w[o_]; cut=np.flatnonzero(np.diff(j))+1
    for rr,ww in zip(np.split(r,cut),np.split(w,cut)):
        u,inv=np.unique(rr,return_inverse=True); x=np.zeros((len(u),m)); np.add.at(x,inv,ww); ii=(u[:,None]*m+np.arange(m)).ravel(); y=x.ravel(); k=y!=0; C[np.ix_(ii[k],ii[k])]+=np.outer(y[k],y[k])
    print('gram',C.shape,round(time.time()-t0,1),flush=True)
    e,W=np.linalg.eigh(C); k=int((e<1e-9*e[-1]).sum()); P=W[:,:k].T@AL; s=np.linalg.svd(P,compute_uv=False); s=np.concatenate([s,np.zeros(max(0,z-len(s)))]); print('   first order laws that go on:',int((s<1e-8*np.linalg.norm(AL,2)).sum()),'; next singular values',[float('%.1e'%x) for x in np.sort(s)[:12]],'; gap in the demands %.0e'%(e[k]/e[-1]),round(time.time()-t0,1),flush=True)
if __name__=='__main__':
    SK3=[[3,1,0],[1,2,1],[0,1,4]]; SK4=[[3,1,0,1],[1,2,1,0],[0,1,4,1],[1,0,1,-5]]; SK5=[[3,1,0,1,0],[1,2,1,0,0],[0,1,4,1,1],[1,0,1,5,0],[0,0,1,0,-3]]
    for d,g in ((3,SK3),(4,SK4),(5,SK5))[:int(sys.argv[1])]: run(d,g)
