"""Multiprecision numerical diagnostics, including both stationary modes."""
from arena import H, exact, root
import json
import mpmath as mp
import numpy as np
from scipy.integrate import quad

def overlap():
    for a,b,c in [(1,1,1),(2,2,.25),(1,1.01,1),(.25,4,.8)]:
        for T in (.01,.2,5,np.inf):
            h=lambda s: -np.expm1(-T*s)/s
            rho=c*h(a+b)/np.sqrt(h(2*a)*h(2*b))
            integ=lambda s:quad(lambda t:np.exp(-s*t),0,T,epsabs=1e-13)[0]
            assert abs(rho-c*integ(a+b)/np.sqrt(integ(2*a)*integ(2*b)))<1e-11
            if np.isinf(T):
                assert abs(1-rho*rho-(1-c*c+c*c*((a-b)/(a+b))**2))<1e-13

def calc(n,prec):
    mp.mp.dps=prec
    h=H.Cone3D(n);L,R=exact(h)
    def convert(x):return mp.mpf(int(x.p))/int(x.q)
    L,R=[mp.matrix([[convert(v) for v in row] for row in m.tolist()]) for m in [L,R]]
    D=mp.diag([mp.sqrt(mp.mpf(h.vol[t].numerator)/h.vol[t].denominator) for t in h.sites])
    a,Q=mp.eigsy(-(D**-1)*L*D)
    assert abs(a[0])+abs(a[1])<mp.mpf(10)**(5-prec) and a[2]>0
    a[0]=a[1]=0
    B=R*D*Q
    res=[]
    for T in (1,5):
        G=B.T*B
        for i in range(len(a)):
            for j in range(len(a)):
                v=a[i]+a[j]
                G[i,j]*=T if v==0 else -mp.expm1(-v*T)/v
        vals=mp.eigsy(G,eigvals_only=True)
        assert vals[0]>0
        res.append(float(1/mp.sqrt(vals[0])))
    return res

if __name__=='__main__':
    overlap()
    out={}
    for n in range(2,9):
        a=calc(n,65);b=calc(n,90)
        print(n,a,b,flush=True)
        assert np.allclose(a,b,rtol=1e-10,atol=0)
        out[n]=b
    (root/'gain.json').write_text(json.dumps(out,indent=1)+'\n')
