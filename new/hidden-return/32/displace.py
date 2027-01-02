"""Two-turn proof, using reduction of Z[sqrt(-15)] at 1009."""
from pencil import *
r=127
assert (r*r+15)%p==0
def mat(c):
    return (Q[0]+c*Q[1])%p*pow(2160,-1,p)%p
def pivots(M):
    # Block Gaussian elimination. Each unreduced working row subtracts at most
    # 64 multiples of residue rows, with integer multipliers below p.
    assert M.shape[1]<=2402
    z=np.ascontiguousarray(M%p,dtype=np.float64)
    selected=[]
    for a in range(0,len(z),64):
        t=min(a+64,len(z));lead=[];rows=[]
        for k in range(a,t):
            z[k]%=p
            h=np.flatnonzero(z[k])
            if not len(h):continue
            i=int(h[0]);selected.append(k)
            z[k]=z[k]*pow(int(z[k,i]),-1,p)%p
            z[k+1:t]-=(z[k+1:t,i,None]%p)*z[k]
            lead.append(i);rows.append(k)
        if t<len(z) and lead:
            W=z[rows]
            for j in range(len(rows)-1,0,-1):
                W[j]%=p
                W[:j]-=(W[:j,lead[j],None]%p)*W[j]
            W[0]%=p
            assert (W[:,lead]==np.eye(len(rows))).all()
            cut=z[t:]
            cut-=cut[:,lead]@W
            cut-=np.floor(cut/p)*p
    return selected
def rep(c):
    m=mat(c);assert (m@m%p==m).all()
    ix=piv(m)
    assert len(ix)==49
    F=m[ix];C=F[:,piv(F)];D=m[:,piv(F)]@inv(C)%p
    assert (D@F%p==m).all()
    gates={}
    for a,v in per.items():
        x=(5*(t[v]+c*u[v])-2*(t+c*u))%p
        y=(5*(t[v]-c*u[v])-2*(t-c*u))%p
        # QGQ is -2/5 on a. Replace this eigenvalue by +1.
        g=(F@D[v]+7*pow(5*45360,-1,p)*np.outer(F@x%p,y@D%p))%p
        assert (g@g%p==np.eye(49)).all()
        gates[a]=g
    return F,gates
def run():
    l,U=rep(r);h,V=rep(-r)
    writes=l.T[:,:,None]*h.T[:,None,:]%p
    def act(a,X):
        return ((U[a]@X%p)@V[a].T)%p
    raw=np.concatenate([(act(a,writes)-writes[per[a]])%p for a in L])
    keep=pivots(raw.reshape(-1,2401));assert len(keep)==459
    delta=raw[keep]
    full=np.concatenate([delta]+[act(a,delta)for a in L]).reshape(-1,2401)
    # The unscaled writes differ by a common nonzero factor from normalized densities.
    M=np.zeros((len(full)+135,2402),dtype=np.int64)
    M[:len(full),:-1]=full;M[len(full):,:-1]=writes.reshape(135,-1)
    M[len(full):,-1]=signs[1]
    rows=pivots(M)
    cnt=sum(i<len(full) for i in rows)
    assert cnt==2399 and len(rows)==2402
    tail=[E[i-len(full)] for i in rows[cnt:]]
    v=t+r*u
    Y=np.stack([v]+[v[b]for b in per.values()]+[v[b][a]for a in per.values()for b in per.values()])
    ranks=[len(piv(Y[:k])) for k in [1,9,73]]
    assert ranks==[1,9,49]
    from sympy.polys.matrices import DomainMatrix
    # Verify upper rank 49 by a nonzero orthogonal vector over the quadratic field.
    f=lambda v:np.stack([v]+[v[b]for b in per.values()]+[v[b][a]for a in per.values()for b in per.values()])
    T=f(t);J=f(u)
    H=np.block([[T,-15*J],[J,T]])
    assert DomainMatrix.from_list(H.tolist(),sp.ZZ).rank()==98
    progress=[sum(i<459*k for i in rows)for k in range(1,10)]
    print('Lifted orbit',ranks,'error ranks',progress,'augmented',len(rows),'labels',tail)
    Path('data/escape.json').write_text(json.dumps(dict(orbit=ranks,progress=progress,tail=tail,selected=rows))+'\n')
if __name__=='__main__':run()
