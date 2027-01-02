"""Exact first-horizon apparatus, returning a residual of four binary slots."""
from chart import *
import sympy as sp
from math import gcd
from functools import reduce
from sympy.polys.matrices import DomainMatrix as DM
from fractions import Fraction as F
S=[1,3,5,17]
def dm(A):return DM.from_list(A.tolist(),sp.ZZ)
def clear(H):
    den=reduce(sp.ilcm,[x.q for x in H],1)
    return np.array([[int(x) for x in row]for row in (den*H).tolist()],dtype=object),int(den)
def projection():
    T=sp.Matrix(np.stack([t]+[t[v]for v in per.values()]).T.tolist())
    U=sp.Matrix(np.stack([u]+[u[v]for v in per.values()]).T.tolist())
    G=T.T*T+15*U.T*U
    J=T.T*U-U.T*T
    Z=G.row_join(-15*J).col_join(J.row_join(G))
    Y=Z.inv()
    left=T.row_join(-15*U)
    A=sp.Matrix(R.tolist())/108-left*Y*T.T.col_join(-U.T)
    B0=U.row_join(T)
    D=-B0*Y*T.T.col_join(-U.T)
    assert A.trace()==41 and D.T==-D and A.T==A
    X,f=clear(A);Y,g=clear(D);h=int(sp.ilcm(f,g))
    X*=h//f;Y*=h//g
    assert (X@X-15*Y@Y==h*X).all() and (X@Y+Y@X==h*Y).all()
    assert (R.astype(object)@X==108*X).all() and (R.astype(object)@Y==108*Y).all()
    return X,Y,h
def solve():
    X,Y,h=projection()
    H=(X**2+15*Y**2)*135
    f=h**2*49
    # Target is the table in units 1/450^2. The extra detector result uses q q^T.
    q0=np.array([2,223,225],dtype=np.int64)
    b=np.where(signs[:,None,:]==1,np.array([1,119,105])[None,:,None],np.array([1,104,120])[None,:,None])
    baseline=np.outer(q0,q0)
    aim=4*b[1,:,None,:]*b[S,None,:,:]
    assert aim.shape==(4,3,3,135)
    gap=aim-baseline[None,:,:,None]
    assert (49*h*H.sum(1)==f*np.diag(X)*135).all()
    import sys
    path=Path('data/solution.txt')
    fields=S+[x^1 for x in S]
    RHS=signs[fields].T.copy()
    if '--solve' in sys.argv:
        # Optional design step. Default replay checks the stored integers from scratch.
        num,den=dm(H).solve_den(dm(RHS),method="rref")
        V=np.array([[int(x) for x in row] for row in num.to_Matrix().tolist()],dtype=object)*f
        den=int(den)
        if den<0:V=-V;den=-den
        g=reduce(gcd,V.ravel(),den)
        V=V//g;den//=g
        path.write_text(str(den)+'\n'+'\n'.join(' '.join(map(str,row)) for row in V)+'\n')
    items=list(map(int,path.read_text().split()))
    den=items[0];V=np.array(items[1:],dtype=object).reshape(135,8)
    assert den>0 and (H@V==den*f*RHS.astype(object)).all()
    k=np.array([0,15,-15])
    C=den*baseline.astype(object)[None,None,:,:]+V[:,0,None,None,None]*np.outer(k,q0)+V[:,:4,None,None]*np.outer(q0,k)+V[:,4:,None,None]*np.outer(k,k)
    assert (H@(C-den*baseline.astype(object)).reshape(135,-1)==den*f*gap.reshape(36,135).T.astype(object)).all()
    T=den*450**2
    assert C.min()>0 and (C.sum((2,3))==T).all()
    assert (C.sum(3)==C[:,0:1].sum(3)).all()
    assert (225*C[:,:,:,0]==C.sum(3)).all()
    assert 50625*int(C.min())==T
    assert (np.diag(X)*135*10>=h*49*7).all()
    assert (C[:,0].sum(2)*225!=T*b[1].T.astype(object)).any()
    data=dict(denominator=str(T),minimum=str(C.min()),profile=(np.diag(X).astype(float)*135/(49*h)).tolist(),
              calibrated=np.array(C/T,dtype=float).round(12).tolist())
    Path('data/calibration.json').write_text(json.dumps(data,separators=(',',':'))+'\n')
    print('41 retained measurement directions, 4860 positive internal cells, minimum',F(int(C.min()),T))
if __name__=='__main__':solve()
