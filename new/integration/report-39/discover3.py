"""Optional floating discovery of short comparison lists. Final arithmetic in thin.py."""
import three
from three import *
import sys,json
import sympy as sy
from pathlib import Path
three.width=int(sys.argv[1])
q=2*three.width
if three.width==8:q=8;three.other=8
r=8
mode='cut'
dest=Path('certificates/slice-%s.json'%three.width)
R=A=equations()
B=sy.Matrix.hstack(*sy.Matrix(A).nullspace())
B=np.array(B*sy.ilcm(*[x.q for x in B]),dtype=np.int64)
B=B//np.gcd.reduce(B);G=np.linalg.norm(B,axis=0)
i=np.flatnonzero(B[unit])
assert len(i)==1
B[:,[i[0],-1]]=B[:,[-1,i[0]]]
G=np.linalg.norm(B,axis=0)
F=[dict(blocks(q,r,z)) for z in B.T]
def keep(name):
    h='pmsc'
    return h.index(name[1])<=h.index(name[2])
D={k:np.stack([t[k]for t in F],axis=-1)for k in F[0]if  any(t[k].any()for t in F)}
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
            print(full.shape);print(full.T.gauss_jordan_solve(-sy.eye(187)[:,unit])[0][:3])
            dest.write_text(json.dumps(cert))
            print('Exact negative certificate reproduced');break
        z=np.r_[res.x[:-1],1]
        for k,L in N.items():
            y,U0=np.linalg.eigh(L@z)
            for t0,v in zip(y,U0.T):
                if t0>=-1e-10:break
                if t0 < -1e-9*np.linalg.norm(np.einsum('abi,a,b->i',L,v,v)):add(k,np.rint(v*100))
    else:raise ArithmeticError('No certificate found')
