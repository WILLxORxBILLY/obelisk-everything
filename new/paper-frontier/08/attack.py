"""Deterministic batch coordinate ascent. Floating probes, never an upper certificate."""
import numpy as np, itertools as it, json
from math import comb
from functools import lru_cache
@lru_cache(None)
def tables(n):
    sets=np.arange(1,2**n)
    bits=((sets[:,None]>>np.arange(n))&1).astype(float)
    coeff=bits/np.array([n*comb(n-1,int(r)-1) for r in bits.sum(1)])[:,None]
    step=[]
    for k in range(1,n+1):
        prev=[s for s in range(2**n) if s.bit_count()==k-1]
        nxt=[s for s in range(2**n) if s.bit_count()==k]
        j=np.array([[i for i in range(n) if (s>>i)&1] for s in nxt])
        ind=np.array([[prev.index(s^(1<<int(i))) for i in row] for s,row in zip(nxt,j)])
        step.append((ind,j,len(prev)))
    return bits,coeff,step
def unit(p):
    n=p.shape[-1]
    bits,c,_=tables(n)
    x=p.reshape(-1,n)
    return (x*np.exp(-np.log(np.maximum(x@bits.T,1e-290))@c)).reshape(p.shape)
def permgrad(a):
    N,n,_=a.shape
    step=tables(n)[2]
    f=[np.ones((N,1))]
    for i,(ind,j,size) in enumerate(step):
        f.append((f[-1][:,ind]*a[:,i,j]).sum(2))
    g=np.ones_like(f[-1])
    grad=np.empty_like(a)
    for i in range(n-1,-1,-1):
        ind,j,size=step[i]
        def scatter(v,index,t):
            out=np.zeros((t,N))
            np.add.at(out,index.ravel(),v.reshape(N,-1).T)
            return out.T
        grad[:,i]=scatter(g[:,:,None]*f[i][:,ind],j,n)
        g=scatter(g[:,:,None]*a[:,i,j],ind,size)
    return f[-1][:,0],grad
def solve(rows,p,steps):
    k=rows.shape[1]
    old=0
    for s in range(steps+1):
        a=np.concatenate((rows,unit(p)),axis=1)
        per,grad=permgrad(a)
        assert np.all(per+1e-9*np.maximum(old,1)>=old)
        old=per
        p=a[:,k:]*grad[:,k:]/np.maximum(per[:,None,None],1e-280)
    return per**(1/k)
def attack():
    rng=np.random.default_rng(87008)
    report={}
    ncases=0
    for x in [[3,3,1],[11,2,1],[2,1,1],[3,2,1],[50,4,1],[7,6,5],[9,6,4],[4,2,1]]:
        table={}
        for n in range(3,8):
            for k in range(1,n):
                # A first marked row, all other marked rows in all relative
                # placements at sizes 3 and 4. Larger sizes use seeded samples.
                idx=list(it.permutations(range(n),3))
                rest=list(it.product(idx,repeat=k-1)) if n<=4 else [tuple(idx[t] for t in rng.integers(len(idx),size=k-1)) for _ in range(40)]
                rows=np.zeros((len(rest),k,n))
                for i,y in enumerate(rest):
                    for j,u in enumerate(((0,1,2),)+y):rows[i,j,list(u)]=x
                # Filter by feasible injection and exclude pre-reducible components
                keep=np.ones(len(rows),dtype=bool)
                if n>=4:
                    for h in range(2,k+1):
                        for subset in it.combinations(range(k),h):
                            keep &= (rows[:,subset].sum(1)>0).sum(1)>=min(n,h+2)
                rows=rows[keep]
                if not len(rows):continue
                rows=np.repeat(rows,16 if n==3 else 3,axis=0)
                p=rng.gamma(.55,1.,size=(len(rows),n-k,n))
                p[::(16 if n==3 else 3)]=1
                p/=p.sum(-1,keepdims=True)
                value=solve(rows,p,160 if n<=4 else 50)
                table[str(n)+','+str(k)]=[len(p),round(float(value.max()),10)]
                ncases+=len(rows)
        B=np.asarray(list(it.permutations(x)))
        A=np.asarray([[x,u,v] for u in B for v in B])
        T=max(np.linalg.norm(x),permgrad(A)[0].max()**(1/3),*[table['3,'+str(i)][1] for i in [1,2]])
        top=max((z[1],k)for k,z in table.items() if not k.startswith('3'))
        report[str(x)]={'local_lower':round(float(T),10),'best_larger':top,'trials':table}
    print(json.dumps(dict(starts=ncases,tests=report),indent=2))
if __name__=='__main__':attack()
