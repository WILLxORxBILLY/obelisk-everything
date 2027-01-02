"""Arb enclosures on fixed real binary64 matrices, independent of trajectory simulation."""
from flint import arb as R, acb as C, arb_mat, acb_mat, ctx
import json, itertools
from pathlib import Path
ctx.prec=160

def freeze():
    import numpy as np
    from engine.coherent_bridge import conditional_relationship_protocol as cp
    s=cp.make_system(2)
    U=np.stack([s.port_vector(i) for i in range(6)],axis=1)
    H=cp._hamiltonian(s)
    assert np.all(U.imag==0) and np.all(H.imag==0) and np.all(H==H.T)
    return dict(U=U.real.tolist(),H=H.real.tolist(),probe=s.dual_probe(0,1).real.tolist())

def certify():
    data=json.loads(Path('matrices.json').read_text())
    B=arb_mat(data['U'])
    H=arb_mat(data['H'])
    n=H.nrows()
    I=arb_mat([[int(i==j) for j in range(n)] for i in range(n)])
    assert H==H.transpose()
    A=acb_mat(I)*(-6)-acb_mat(H)*C(0,1)
    G=B.transpose()*B
    assert all(sum(abs(G[i,j]) for j in range(6))<R('1.8') for i in range(6))
    assert all(G[i,i]<R('1.000001') for i in range(6))
    W=B*G.inv()
    U=acb_mat(B.transpose())
    def norm(v):return (v.transpose()*v)[0,0].sqrt()
    h=R(1)/200
    E=(A*h).exp()
    for x,y in itertools.product([-1,1],repeat=2):
        v=W*arb_mat([[0],[0],[1],[x],[1],[y]])*R(8).sqrt()
        assert norm(v)<R('12.4')
        a=(U*E*acb_mat(v)).entries()
        delta=h*R('1.8')*R('12.4')*R('1.000001')
        assert all(abs(t)+delta<R('.22') for t in a[:2])
        for j,sign in ((2,x),(4,y)):
            t,u=a[j:j+2]
            q=(t.conjugate()*u).real*sign
            err=(abs(t)+abs(u)+delta)*delta
            assert q-err>5 and q+err<10
    v=arb_mat([[t] for t in data['probe']])
    assert norm(v)<R('1.64')
    h=R(3)/100
    for a,d in (((B.transpose()*v).entries(),0),
                ((U*(A*h).exp()*acb_mat(v)).entries(),R('.089'))):
        for j in [0,2,4]:
            assert (abs(a[j])+d)*(abs(a[j+1])+d)<R('.5')
    # Block exponential gives the exact first variation in the upper-right block.
    ds=[]
    for j in range(0,6,2):
        e,f=[arb_mat([[B[k,l]] for k in range(n)]) for l in [j,j+1]]
        T=e*f.transpose()+f*e.transpose()
        M=acb_mat(2*n,2*n)
        for i,k in itertools.product(range(n),repeat=2):
            M[i,k]=M[i+n,k+n]=A[i,k]
            M[i,k+n]=T[i,k]
        X=(M*h).exp()
        D=acb_mat([[X[i,k+n] for k in range(n)] for i in range(n)])
        ds.append((U*D*acb_mat(v))[1,0])
    assert abs(ds[0])>R('.0143') and abs(ds[1])+abs(ds[2])<R('.00006')
    margin=R('.8').tanh()*abs(ds[0])-abs(ds[1])-abs(ds[2])-R('1.000001')*R('1.64')*(R('1.8')*h)**2/2
    assert margin>R('.007')
    # Lower comparison for every Heun step. Round downward to prevent radius growth.
    def down(x):
        r=R(float(x)-1e-12)
        assert r<x
        return r
    def lower(x,d):
        return down(x+(x-x**3+d/x.cosh()**2)/200)
    def stage(a,b):
        pair=b.tanh()**2 if b>0 else R(-1)
        return lower(a,2*pair-R('.1')),lower(b,R(4)-2)
    a=b=R(-2)
    curve=[]
    for i in range(1001):
        if i%10==0:curve.append([i,round(float(a),7),round(float(b),7)])
        if a>R('.8') and b>R('.8'):break
        u,t=stage(*stage(a,b))
        a,b=down((a+u)/2),down((b+t)/2)
    assert i<1000
    # Bracket the critical point by the derivative divided by cosh squared.
    def deriv(x):return 1-3*x*x+2*x.tanh()*(x-x**3)
    lo,hi=R('.6909'),R('.6911')
    assert deriv(lo)>0 and deriv(hi)<0
    for _ in range(64):
        m=(lo+hi)/2
        if deriv(m)>0:lo=m
        else:
            assert deriv(m)<0
            hi=m
    x=lo.union(hi)
    critical=(x-x**3)*x.cosh()**2
    assert R('.56270714')<critical<R('.56270716')
    return dict(peak=float(x),critical=float(critical),steps=i,lower=curve,
                read_floor=.007,sensitivity=[[float(z.real),float(z.imag)] for z in ds])

if __name__=='__main__':
    print(json.dumps(certify(),indent=2))
