"""Exact counts, no limit: all triples of vectors of length^2 at most 4 in E8+E8 and in D16+, sorted by their table of
lengths and inner products.  One vector is fixed per orbit of the symmetries; each orbit is checked by comparing the profiles of
several random members.  Coordinates are doubled, so all entries are whole numbers; inner product = (2v.2w)/4."""
import numpy as np, itertools, sys
from concurrent.futures import ProcessPoolExecutor
def e8(): 
    R=[2*np.array(v) for v in itertools.product((-1,0,1),repeat=8) if sum(map(abs,v))==2]
    R+=[np.array(s) for s in itertools.product((-1,1),repeat=8) if s.count(-1)%2==0]
    N=[2*np.array(v) for v in itertools.product((-2,-1,0,1,2),repeat=8) if sum(x*x for x in v)==4 and True]
    N+=[np.array(v) for v in itertools.product((-3,-1,1,3),repeat=8) if sum(x*x for x in v)==16 and (sum(v)//2)%2==0]
    return np.array(R),np.array(N)
def build():
    r,n=e8(); assert len(r)==240 and len(n)==2160, (len(r),len(n))
    Z=lambda a:np.zeros((len(a),8),int)
    EE={'roots':np.vstack([np.hstack([r,Z(r)]),np.hstack([Z(r),r])]),
        'n4 one side':np.vstack([np.hstack([n,Z(n)]),np.hstack([Z(n),n])]),
        'n4 both sides':np.array([np.concatenate([a,b]) for a in r for b in r])}
    D={}
    D['roots']=np.array([v for i,j in itertools.combinations(range(16),2) for a in (-2,2) for b in (-2,2) for v in [np.eye(16,dtype=int)[i]*a+np.eye(16,dtype=int)[j]*b]])
    D['2e_i']=np.array([s*4*np.eye(16,dtype=int)[i] for i in range(16) for s in (-1,1)])
    D['four ones']=np.array([v for c in itertools.combinations(range(16),4) for s in itertools.product((-2,2),repeat=4) for v in [np.bincount(c,weights=s,minlength=16).astype(int)]])
    D['halves']=np.array([np.array(s) for s in itertools.product((-1,1),repeat=16) if s.count(-1)%2==0])
    return {'E8+E8':EE,'D16+':D}
L=build()
for nm,cl in L.items():
    for k,v in cl.items(): assert set(((v*v).sum(1)//4).tolist())<= {2,4}, (nm,k)
    print(nm,{k:len(v) for k,v in cl.items()},'total',sum(len(v) for v in cl.values()))
def job(a):
    nm,cls,start,stop=a; V=np.vstack(list(L[nm].values())); n=(V*V).sum(1)//4; v1=L[nm][cls][0]; a1=(V@v1)//4
    rowk=((n-2)//2*9+a1+4).astype(np.int64)                     # 0..17
    H=np.zeros(18*18*9,np.int64); Vf=V.astype(np.float32)
    for s in range(start,stop,500):
        C=np.rint(Vf[s:s+500]@Vf.T).astype(np.int64)//4+4
        H+=np.bincount(((rowk[s:s+500,None]*18+rowk[None])*9+C).ravel(),minlength=len(H))
    return H
def profile(V,v): return tuple(np.bincount((V@v)//4+4,minlength=9))
if __name__=='__main__':
    rng=np.random.default_rng(0)
    for nm,cl in L.items():
        V=np.vstack(list(cl.values()))
        for k,v in cl.items():
            ps={profile(V,v[i]) for i in rng.choice(len(v),6,replace=False)}; assert len(ps)==1,(nm,k)
    print('orbit check: in every class, six random members have the same profile')
    tasks=[]
    for nm,cl in L.items():
        N=sum(len(v) for v in cl.values())
        for k in cl:
            for s in range(0,N,8000): tasks.append((nm,k,s,min(N,s+8000)))
    with ProcessPoolExecutor(4) as ex: res=list(ex.map(job,tasks))
    tot={nm:{} for nm in L}
    for t,h in zip(tasks,res): tot[t[0]][t[1]]=tot[t[0]].get(t[1],0)+h
    F={}
    for nm,cl in L.items():
        n1={k:(cl[k][0]@cl[k][0])//4 for k in cl}
        F[nm]=np.zeros(2*18*18*9,np.int64)
        for k in cl: F[nm][(n1[k]-2)//2*len(tot[nm][k]):(n1[k]-2)//2*len(tot[nm][k])+len(tot[nm][k])]+=len(cl[k])*tot[nm][k]
    d=(F['E8+E8']!=F['D16+']).sum(); print('triples of vectors with length^2 <= 4: total %d and %d'%(F['E8+E8'].sum(),F['D16+'].sum()))
    print('kinds of triple (table of lengths and inner products): %d;  kinds where the counts differ: %d'%((F['E8+E8']+F['D16+']>0).sum(),d))
