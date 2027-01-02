"""Physical nodes without solving the formal ladder. High-precision numerics, not interval certificates."""
import mpmath as mp
import numpy as np
from scipy.linalg import eigh_tridiagonal
from pathlib import Path
import csv
mp.mp.dps=65

def physical(n,x0,parity):
    # Half length shooting with reflection parity, then the literal first row of P.
    assert n%2==0
    a=[mp.mpf(j*(n-j))/n for j in range(n//2+1)]
    def vec(t):
        v=[mp.mpf(1)]
        for j in range(1,len(a)):
            v.append((t*v[-1]-a[j-1]*v[j-2])/a[j])
        return v
    def eq(t):
        v=vec(t)
        return v[-1]-parity*v[-2]
    x=mp.findroot(eq,(mp.mpf(float(x0)),mp.mpf(float(x0))+mp.mpf('1e-8')),tol=mp.mpf('1e-56'))
    assert abs(x-x0)<1e-9
    v=vec(x)[:-1]
    v.extend([parity*y for y in reversed(v)])
    c=mp.mpf('.5')+mp.fsum((-1)**(j//2)*v[j]/j for j in range(1,n,2))/mp.pi
    return x,c

def sample(n,nb):
    m=n//2
    k=np.arange(1,n,dtype=float)
    xs=eigh_tridiagonal(np.zeros(n),k*(n-k)/n,eigvals_only=True,select='i',select_range=(m,m+nb-1))
    return [physical(n,x,(-1)**(m-1-i)) for i,x in enumerate(xs)]

def residual(n,t,c):
    y=mp.log(c/(1-c))/mp.pi
    u=(t**3-t)/4
    v=t*(21*t**4-50*t**2+17)/64
    w=t*(165*t**6-735*t**4+819*t**2-169)/256
    return y-t,y-t-u/n**2,y-t-u/n**2-v/n**4,y-t-u/n**2-v/n**4-w/n**6

def grouped_tv(cp):
    # Symmetric pair (p,1-p) turned by complement into two p's. Exact three outcomes.
    a=b=np.ones(1,dtype=np.longdouble)
    for c,q in cp:
        def pair(x):
            x=np.longdouble(str(x))
            return np.array([(1-x)**2,2*x*(1-x),x*x])
        a=np.kron(a,pair(c))
        b=np.kron(b,pair(q))
    return float(np.abs(a-b).sum()/2)

def results(n):
    rows=sample(n,min(n//2,28))
    central=[(t,c)for t,c in rows if t<=2]
    assert central
    e=[max(abs(residual(n,t,c)[j])for t,c in central) for j in range(4)]
    cp=[]
    D=mp.mpf(0)
    S=mp.mpf(0)
    for t,c in rows:
        assert 0<c<1
        q=1/(1+mp.exp(-mp.pi*t))
        cp.append((c,q))
        D+=2*(c*mp.log(c/q)+(1-c)*mp.log((1-c)/(1-q)))
        S+=-2*mp.pi*t*(c-q)
    tv=grouped_tv(cp[:10])
    return [n,len(central),*[float(z) for z in e],float(D*n**4/mp.log(n)),
            float((S-D)*n**2/mp.log(n)),tv*n*n/np.sqrt(np.log(n)),float(rows[-1][0])]
if __name__=='__main__':
    import sys
    with Path(sys.argv[1] if len(sys.argv)>1 else 'nodes.csv').open('w') as f:
        w=csv.writer(f,lineterminator='\n')
        w.writerow('n,positive_modes_to_2,linear_error,cubic_error,quintic_error,septic_error,scaled_D28,scaled_entropy28,scaled_TV10,tmax'.split(','))
        for n in [8,12,16,24,32,48,64,96,128,192,256,384,512,768,1024,1536,2048]:
            row=results(n)
            w.writerow(row)
            f.flush()
            print(n,*[f'{v:.6g}' for v in row[2:]],flush=True)
