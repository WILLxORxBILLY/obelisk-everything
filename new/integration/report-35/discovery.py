"""Optional search only. Proposals never replace certificates. Verify using exact checks.
python discovery.py 19 14 cut /tmp/tests.json
python discovery.py 32 8 table /tmp/witness.json
"""
from diagrams import *
import sympy as sy
import sys,json
from pathlib import Path
q,r=int(sys.argv[1]),int(sys.argv[2])
mode=sys.argv[3];dest=Path(sys.argv[4])
assert mode in ('cut','table','flat','stress') and not dest.exists()
A=R if mode=='cut' else equations(r)
if mode!='cut'and (q*r==256 or q==r or mode=='flat'):
    extra=set()
    for a,b,e,t in whole:
        if mode=='flat':
            for i,j in a:
                if j<3 or i>=3 or (i,j)not in b or (i,j)not in e:continue
                u,y=con(t,i,j)
                v=np.zeros(112,int)
                v[idx[a,b,e,t]]+=q**(1-u);v[idx[a,b,e,y]]-=1
                if v.any():extra.add(tuple(v))
        if q==r:
            v=np.zeros(112,int)
            v[idx[a,b,e,t]]+=1;v[idx[a,b,t,e]]-=1
            if v.any():extra.add(tuple(v))
        if q*r==256:
            for i,j in a:
                if j<3 or i>=3 or (i,j)not in b:continue
                s,x=con(e,i,j);h,y=con(t,i,j)
                v=np.zeros(112,int)
                v[idx[a,b,e,t]]+=r**(1-s)*q**(1-h);v[idx[a,b,x,y]]-=1
                if v.any():extra.add(tuple(v))
    A=np.vstack((A,list(extra)))
B=sy.Matrix.hstack(*sy.Matrix(A).nullspace())
B=np.array(B*sy.ilcm(*[x.q for x in B]),dtype=np.int64)
B=B//np.gcd.reduce(B);G=np.linalg.norm(B,axis=0)
assert not B[unit,:-1].any()
F=[dict(blocks(q,r,z)) for z in B.T]
def keep(name):
    h='pmsc'
    return h.index(name[1])<=h.index(name[2])
D={k:np.stack([t[k]for t in F],axis=-1)for k in F[0]if keep(k)and any(t[k].any()for t in F)}
N={k:v.astype(float)/G for k,v in D.items()}
if mode=='cut':
    from scipy.optimize import linprog
    rows=[];records=[];n=B.shape[1]
    def add(k,v):
        w=v.astype(int).astype(object)
        y=(w@D[k].reshape(len(w),-1)).reshape(len(w),-1).T@w
        y=y.astype(float)/G
        if np.linalg.norm(y)>1e-8:
            rows.append(y/np.linalg.norm(y))
            records.append((k,v.astype(int).tolist()))
    for k,L in N.items():
        for v in np.eye(len(L)):add(k,v)
    for t in range(100):
        res=linprog(np.r_[np.zeros(n-1),-1],np.c_[-np.array(rows)[:,:-1],np.ones(len(rows))],np.array(rows)[:,-1],
            bounds=[(-10,10)]*(n-1)+[(None,None)],options={'dual_feasibility_tolerance':1e-9,'primal_feasibility_tolerance':1e-9})
        print('round',t,'rows',len(rows))
        if res.fun>1e-9:
            cert=[records[i]for i in np.flatnonzero(-res.ineqlin.marginals>1e-11)]
            C=sy.Matrix([cut(q,r,k,v).tolist()for k,v in cert])
            full=C.col_join(sy.Matrix(R[list(sy.Matrix(R.T).rref()[1])]))
            assert full.is_square and min((-full.T.inv(method='DM')[:,unit])[:len(cert)])>0
            dest.write_text(json.dumps(cert))
            print('Exact negative certificate reproduced');break
        z=np.r_[res.x[:-1],1]
        for k,L in N.items():
            y,U0=np.linalg.eigh(L@z)
            for t0,v in zip(y,U0.T):
                if t0>=-1e-10:break
                if t0 < -1e-9*np.linalg.norm(np.einsum('abi,a,b->i',L,v,v)):add(k,np.rint(v*100))
    else:raise ArithmeticError('No certificate found')
else:
    import cvxpy as cp
    v=cp.Variable(len(G));slack=cp.Variable();cond=[v[-1]==1]
    for L in N.values():
        X,w,_=np.linalg.svd(L.reshape(len(L),-1),full_matrices=False)
        h=w>1e-10*w[0]
        Y=X[:,h]/np.sqrt(w[h])
        C=np.einsum('ia,jb,ijk->abk',Y,Y,L)
        d=len(C)
        if d==1:cond.append(100*C[0,0]@v>=slack)
        else:cond.append(cp.reshape(C.reshape(d*d,-1)@v,(d,d),order='C')*100-slack*np.eye(d)>>0)
    if mode=='stress':
        obj=((256*B[idx[I,I,I,U[3]]]-(r+512/q)*B[idx[I,I,I,U[1]]])/G)@v
        prob=cp.Problem(cp.Maximize(obj),cond+[slack>=0.00005])
    else:prob=cp.Problem(cp.Maximize(slack),cond)
    prob.solve(solver='CLARABEL',tol_gap_abs=5.e-7,tol_feas=5.e-7)
    y=v.value/G
    for t in (5,7,9,11,13):
        z=B@np.array([round(x*10**t/y[-1])for x in y],dtype=object)
        if z[unit]>0 and not (A@z).any()and all(psd(L)>=0 for _,L in blocks(q,r,z)):
            dest.write_text(json.dumps(z.tolist()))
            print('Exact positive table reproduced');break
    else:raise ArithmeticError('No table found')
