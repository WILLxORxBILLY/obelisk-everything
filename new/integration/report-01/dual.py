"""Exact polynomial lower certificate. Floating point only chooses the congruence."""
from fractions import Fraction as F
from math import lcm,prod
from flint import fmpz_mat as Z
from pathlib import Path
import numpy as np
import json
def zm(a):
    return Z(a.tolist())
def array(m):
    return np.array([[int(v) for v in row] for row in m.tolist()],dtype=object)
def certify_psd(t):
    assert (t==t.T).all()
    e,u=np.linalg.eigh(t.astype(float))
    # W^t t W strictly diagonally dominant with positive diagonal proves both
    # invertibility of W and strict positivity of t, irrespective of eigensolver.
    W=zm(np.rint(u/np.sqrt(e/e.max())*1e8).astype('int64'))
    G=W.transpose()*zm(t)*W
    margin=min(2*row[i]-sum(abs(x) for x in row) for i,row in enumerate(G.tolist()))
    assert margin>0
    return str(margin)
D=10**13
def verify(count,n,name="dual",degree=None):
    path=Path(f"certificates/{name}{count}.txt")
    values=iter(map(int,path.read_text().split()))
    def read(*shape):
        return np.array([next(values) for _ in range(prod(shape))],dtype=object).reshape(shape)
    rows=2 if count==4 else 5
    x=read(n,4,4,68)
    if degree is not None:x[degree+1:]=0
    a=read(rows,4,4)
    l=read(rows,count,16,16)
    r=read(rows,count,4,64)
    assert not list(values)
    assert (a==a.swapaxes(-1,-2)).all() and (l==l.swapaxes(-1,-2)).all()
    # Expand all four sign translates. Columns index generator, then output.
    if count==4:
        for z in range(4):
            flipidx=np.arange(4)^z
            assert (x[:,z,:,:4]==x[:,0,:,:4][:,flipidx][:,:,flipidx]).all()
        def translate(t):
            return x[:,np.arange(4)^t,:,4:][:,:,np.arange(4)^t].reshape(n,4,4,16,4)[:,:,:,:,np.arange(4)^t].reshape(n,4,4,64)
        x=np.concatenate([x[:,:,:,:4]]+[translate(t) for t in range(4)],axis=-1)
    h=4+64*count
    y=x.copy()
    y[:,:,:,:4]=x[:,:,:,:4].swapaxes(2,3)
    y[:,:,:,4:]=x[:,:,:,4:].reshape(n,4,4,count,4,4,4).transpose(0,1,6,3,5,4,2).reshape(n,4,4,-1)
    mass=[F(1,2*(i+1)) for i in range(n)]
    U=[[F(0) for _ in range(n)] for _ in range(n)]
    for i in range(n):
        U[i][i]=mass[i]*(1-F(1,(2*i+1)*(2*i+3)))/2
        if i+1<n:U[i+1][i]=U[i][i+1]=mass[i+1]*F(i+2,4*i+6)
    V=[[mass[i]*(i==j)-U[i][j] for j in range(n)] for i in range(n)]
    # Independently integrate the binomial form of each basis product.
    from math import comb
    def coeff(i,t):
        return (-1)**(i-t)*sum(comb(i+1,k)*comb(i,k)*comb(i-k,t-k) for k in range(t+1))
    for i,j in np.ndindex(n,n):
        for off,wanted in [(0,mass[i] if i==j else 0),(1,U[i][j])]:
            assert wanted==sum(F(coeff(i,t)*coeff(j,s),(1+off+t+s)*(2+off+t+s)) for t in range(i+1) for s in range(j+1))
    den=lcm(*(q.denominator for row in U+V for q in row))
    def quad(arr,mat):
        mat=np.array([[int(q*den) for q in row] for row in mat],dtype=object)
        B=zm(arr.reshape(4*n,h))
        return array(B.transpose()*zm(np.kron(mat,np.eye(4,dtype=object)))*B)
    # Common denominator F0 for the integrated quadratic and linear terms
    F0=4*D*D*den
    avg=sum(quad(y[:,z],V) for z in range(4))
    fac=F0//(10000*D)
    assert fac*10000*D==F0
    fixture=np.array([[5,1],[1,5]],dtype=object)
    diff=np.diag(np.array([4,-4],dtype=object))
    base=np.kron(fixture,fixture)
    left=np.kron(diff,fixture)
    right=np.kron(fixture,diff)
    m=[base+left,base+right]+[2*base+b*left+c*right for b,c in [(1,-1),(-1,1),(-1,-1)]]
    # Denominator of each reduced density here is 200, including the two half states.
    def flip(t):
        return t.reshape(4,4,4,4).transpose(3,2,1,0).reshape(4,64)
    P=np.zeros((4,h-4),dtype=object)
    for i,j in np.ndindex(4,4):P[i,16*i+5*j]=1
    shifts=[]
    margins=[]
    total=0
    for row in range(rows):
        z=max(0,row-1)
        b=-4*quad(x[:,z],U)-avg
        c=(4*x[0,z]-x[0].sum(axis=0))*(den*D//2)
        assert den%2==0
        b[:4]+=c
        b[:,:4]+=c.T
        t=b.copy()
        total+=int(((b[:4,:4]-fac*a[row])*m[row]).sum())
        t[:4,:4]=fac*a[row]
        for j in range(count):
            s=slice(4+64*j,4+64*(j+1))
            v=b[:4,s]
            w=r[row,j]
            assert ((v+flip(v))%2==0).all()
            cross=(v+flip(v)+fac*(w-flip(w)))//2
            t[:4,s]=cross
            t[s,:4]=cross.T
            t[s,s]+=fac*np.kron(np.eye(4,dtype=object),l[row,j])
            total-=int(fac*(l[row,j]*np.kron(np.eye(4,dtype=object),m[row])).sum())
        if row<2:
            p=P*(1-2*row)
            t=t[4:,4:]+p.T@t[:4,:4]@p+p.T@t[:4,4:]+t[4:,:4]@p
        if degree is not None:
            # Pay for the truncated trial by a scalar multiplier on each slab.
            # N N^t is not identity. Normalize N^t N to compute a candidate shift.
            A=np.eye(len(t)) if row>=2 else np.eye(len(t))+np.array(P.T@P,float)
            from scipy.linalg import eigvalsh
            d=eigvalsh(t.astype(float)/float(F0),A)[0]
            units=max(0,int(np.ceil(-d*1e12))+2)
            shifts.append(units)
            assert F0%10**12==0
            shift=units*(F0//10**12)
            t+=shift*A.astype(int).astype(object)
            total-=int(shift*(1+4*count)*m[row].trace())
        margins.append(certify_psd(t))
    v=F(total,200*F0*(4 if count==1 else 1))
    ln2=sum(F(2,(2*j+1)*3**(2*j+1)) for j in range(32))+F(9,4*65*3**65)
    lo=1+v/ln2
    if degree is not None:
        assert v>0
        return dict(degree=degree,shifts=shifts,floor12=int(lo*10**12),margins=margins)
    assert lo>F(1270426537008,10**12)
    print('signs',count,'degree',n-1,'lower trillionths',int(lo*10**12),'positive slacks',len(margins),flush=True)
    return dict(count=count,degree=n-1,margin=margins,nats=str(v),floor12=int(lo*10**12))
if __name__=='__main__':
    if not __debug__:raise RuntimeError("assertions required")
    results=[verify(1,10),verify(4,11),verify(1,10,"free")]
    Path('certificates/dual.json').write_text(json.dumps(results,indent=1)+'\n')
    series=[verify(1,10,"free",j) for j in range(2,10)]
    Path("certificates/degrees.json").write_text(json.dumps(series,indent=1)+"\n")
    print("degree sequence",[v["floor12"] for v in series])
