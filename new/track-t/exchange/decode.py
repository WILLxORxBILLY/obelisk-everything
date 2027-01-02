"""Exact, constructive all-column decoder for the original controlled sensor."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[1]))
from arena import H,E,custom,exact, F as Q, s
from sympy import Matrix, zeros,diag,eye
here=Path(__file__).parent

class Decoder:
    def __init__(self,h):
        self.n=n=h.n
        self.A,self.R=A,R=exact(h)
        self.B=B=Matrix(E.generator(h,Q(1)))-A
        self.N=N=A.rows
        self.r=r=Matrix([2*h.vol['E',i,i] for i in range(n)])
        self.ix=ix={(i,j):(h.sites.index(('E',i,j)),h.sites.index(('I',j,i)))
                    for i in range(n) for j in range(i+1)}
        self.V=Matrix([h.vol[k] for k in h.sites])
        self.b={(i,j):(r[i]+r[j])**2/(2*r[i]*r[j]) for i,j in ix}
        self.z=z=zeros(N,1)
        for i in range(n):
            p,q=ix[i,i]
            z[p]=r[i];z[q]=-r[i]
        U=zeros(n-1,n);G=zeros(n-1,n)
        self.cut=C=zeros(n-1,n)
        for i in range(n-1):
            U[i,i]=U[i,i+1]=G[i,i+1]=1;G[i,i]=-1
            for j in range(i+1):C[i,j]=-4/(r[i+1]-r[i])
        self.F=diag(*[1/a for a in r])*U.T*diag(*[a/2 for a in G*r])*G
        self.recover=(U*diag(*[1/a for a in r])).col_join(s.ones(1,n)).inv()
        assert R*B==zeros(n,N) and R*A*z==zeros(n,1)
        assert (C*R*A*A*z)[0]<0
        self.H=[];P=R*A
        for _ in range(n):
            P=P*B;self.H.append(P)
        self.Z=R*A*A*B

    def cuts(self,read,total):
        return self.recover*(self.cut*read).col_join(total)

    def edges(self,reads):
        n=self.n
        V=[self.cuts(reads[l+1]+2*reads[l],zeros(1,reads[0].cols))
           for l in range(n-1)]
        y=zeros(self.N,reads[0].cols)
        for i in reversed(range(1,n)):
            powers=Matrix(i,i,lambda l,j:(2-self.b[i,j])*(-self.b[i,j])**l)
            a=powers.inv()*Matrix.vstack(*[v[i,:] for v in V[:i]])
            for j in range(i):
                p,q=self.ix[i,j]
                y[p,:]=a[j,:];y[q,:]=-a[j,:]
                for l,v in enumerate(V):
                    v[j,:]+=(2-self.b[i,j])*(-self.b[i,j])**l*a[j,:]
        return y

    def split(self,reads,last):
        y=self.edges(reads)
        cuts=self.cut*(reads[0]-self.R*self.A*y)
        u=zeros(1,y.cols)
        for i in range(1,self.n):
            u-=cuts[i-1,:]/2
            p,q=self.ix[i,i]
            y[p,:]=self.r[i]*u;y[q,:]=-self.r[i]*u
        T=self.R*self.A*self.A
        return y+self.z*((last-T*y)[0,:]/(T*self.z)[0])

    def invert(self,Rx,RAx,reads,late,prefixed):
        A,R,B=self.A,self.R,self.B
        n=self.n
        odd=self.split(reads,late)
        for key,(p,q) in self.ix.items():
            odd[p,:]/=-self.b[key];odd[q,:]/=-self.b[key]
        # Compute J=FX-XF^T from the measured off-diagonal exchange.
        edges=self.edges(prefixed)-B*A*odd
        Rx-=R*odd;RAx-=R*A*odd
        # U+V = (dr/2) K + 2*(Rx_i - Rx_{i+1}) away from the dark kernel.
        corr=Matrix(n-1,Rx.cols,lambda i,j:4*(Rx[i,j]-Rx[i+1,j])/(self.r[i+1]-self.r[i]))
        M=self.recover*(self.cut*RAx-corr).col_join(s.ones(1,n)*Rx)
        r=self.r;F=self.F
        W=Matrix.hstack(*[(F.T**k)*r for k in range(n)]);Wi=W.inv()
        out=odd.copy()
        for col in range(Rx.cols):
            J=zeros(n)
            for (i,j),(p,q) in self.ix.items():
                if i!=j:
                    J[i,j]=-2*edges[p,col]/(r[i]+r[j]);J[j,i]=-J[i,j]
            XW=2*Rx[:,col]-M[:,col]
            for k in range(n-1):
                XW=XW.row_join(F*XW[:,k]-J*W[:,k])
            X=XW*Wi
            assert X==X.T
            for (i,j),(p,q) in self.ix.items():
                out[p,col]+=self.V[p]*X[i,j]
                out[q,col]+=self.V[q]*X[i,j]
        return out

    def check(self):
        A,R=self.A,self.R
        assert self.invert(R,R*A,self.H,self.Z,[P*A for P in self.H])==eye(self.N)
        assert self.split(self.H,self.Z)==self.B

def interpolate(d):
    n=d.n;g=[s.Rational(i,n) for i in range(n+1)]
    V=Matrix([[x**k for k in range(n+1)] for x in g]).inv()
    T=[d.R*d.A for _ in g]
    for j in range(1,n+1):
        T=[u*(d.A+x*d.B) for x,u in zip(g,T)]
        def get(k):
            return sum((a*b for a,b in zip(V.row(k),T)),zeros(d.n,d.N))
        assert get(j)==d.H[j-1]
        if j==2:assert get(1)-d.H[0]*d.A==d.Z

def two_ended(d):
    # Equal partner densities through n-1 persist only for a common constant.
    rows=d.B;W=d.B
    for l in range(1,d.n):
        W=W*d.A;rows=rows.col_join(W)
    assert len(rows.to_DM().rref_den()[2])==d.N-1
    assert rows*d.V==zeros(rows.rows,1)

if __name__=='__main__':
    for n in range(2,8):
        d=Decoder(H.Cone3D(n));d.check();interpolate(d);two_ended(d)
        print('grid',n,'recovered',d.N,'basis preparations and verified interpolation')
        if n<=5:
            d=Decoder(custom([Q(i+1,i+2) for i in range(n)]));d.check()
            for r in [[Q(2**i) for i in range(n)],[Q(i*i+1) for i in range(n)]]:
                d=Decoder(custom(r));two_ended(d);assert d.split(d.H,d.Z)==d.B
    print('strict concave, convex and equal-ratio controls passed')
