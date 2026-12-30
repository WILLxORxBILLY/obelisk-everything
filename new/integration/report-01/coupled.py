"""Final signed three-copy frame. Rational construction with an integer spectral enclosure."""
from primal import *
from flint import fmpz_mat
from math import floor
def assemble():
    it=read('certificates/frame48.txt',10**14)
    def get():
        a=Mat(24,24)
        for i in range(24):
            for j in range(i,24):
                a[i,j]=a[j,i]=next(it)
        return a
    a,y=get(),get()
    assert not list(it)
    L=build(48,24,lambda i,j:int(i==j+4*(j//4)))
    T3=tensor(eye(3),T)
    V=L+T3*L*a
    assert V.transpose()*T3*V==Mat(24,24)
    def ptr(h):
        return build(4,4,lambda i,j:sum(h[i+t,j+t] for t in range(0,48,4)))
    def sig3(a,c):
        return tensor(Mat([[1,0,0],[0,a*c,0],[0,0,1]]),sign(a,c))
    def fn(R):
        return V*(y+tensor(eye(6),R))*V.transpose()
    h=fn(Mat(4,4))
    cols=Mat([ptr(fn(Mat(4,4,col))-h).entries() for col in eye(16).tolist()])
    R=Mat(4,4,cols.transpose().solve(Mat(16,1,(target(0)/2-ptr(h)).entries())).entries())
    H=fn(R)
    G=T3*H*T3.transpose()
    assert H==H.transpose() and H*G==Mat(48,48)
    assert tr(H)==tr(G)==Q(1,2)
    M=H+G
    K=Mat(48,48)
    for a,c in product((1,-1),repeat=2):
        u=sig3(a,c)
        assert u*u==eye(48) and T3*u==sig3(c,a)*T3
        for i,t in enumerate([H,G]):
            assert 2*ptr(u*t*u)==target(i,a,c)
        K+=u*M*u/4
    assert M*T3==T3*M and K*T3==T3*K
    assert any(M[i,j] for i in range(16) for j in range(16,32))
    return H,G,M,K
def isolate(a,bits):
    # Shift the integer charpoly at dyadic-grid endpoints in integer units.
    d=a.nrows()
    scale=2**bits
    q=[int((x*scale).floor()) for x in a.entries()]
    p=fmpz_mat(d,d,q).charpoly()
    co=[int(p[i]) for i in range(d+1)]
    def above(x):
        v=co[:]
        for i in range(d):
            for j in range(d-1,i-1,-1):
                v[j]+=x*v[j+1]
        signs=[c>0 for c in v if c]
        return sum(a!=b for a,b in zip(signs,signs[1:]))
    # Floating estimates accelerate bracketing. Require exact counts on both sides.
    import numpy as np
    e=np.linalg.eigvalsh(np.array(q,dtype=float).reshape(d,d)/scale)
    ans=[]
    for i in range(0,d,2):
        center=int(e[i]*scale)
        radius=max(1024,scale//10**13)
        l,r=center-radius,center+radius
        assert above(l)==d-i and above(r)==d-i-2
        while r-l>1:
            m=(l+r)//2
            count=above(m)
            if count==d-i:l=m
            elif count==d-i-2:r=m
            else:
                # Rounding can split an exact pair. Use the known multiplicity.
                l=m-2*d-1;r=m+2*d+1
                assert above(l)==d-i and above(r)==d-i-2
                break
        ans.extend([(l-d,r+d)]*2)
    assert ans[0][0]>0
    return ans
if __name__=='__main__':
    if not __debug__:raise RuntimeError('assertions required')
    _,_,m,k=assemble()
    spec=[isolate(x,76) for x in [m,k]]
    cost=1+entropy(spec[1],76)-entropy(spec[0],76)
    print('48-dimensional exact checks, cost',cost)
    assert cost<arb('1.270541822926')
    Path('certificates/coupled.json').write_text(json.dumps(dict(bits=76,spectra=[[[str(i),str(j)] for i,j in l] for l in spec],cost=str(cost)),indent=1)+'\n')
