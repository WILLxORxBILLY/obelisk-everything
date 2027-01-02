"""Exact checks for repeated two-phase sampling, using integer Taylor enclosures."""
from decode import H,E,exact,s,here,Q
import math,json
import mpmath as mp

def norm1(A):
    return max(sum(map(abs,A[:,i])) for i in range(A.cols))
def inf(A):
    return norm1(A.T)
def design(A,C):
    # A=L(0), C=L(1). A bound valid for every minor through J cycles.
    n=math.isqrt(A.rows)
    assert n*(n+1)==A.rows
    J=n*n-n+2
    W=A.rows*J
    H=math.lcm(*(int(v.q) for M in [A,C] for v in M))
    q=1+2*W*int(norm1(C*H))
    return int(J),int(H),int(q)

Z=10**70
def truncate(A,d):
    return A.applyfunc(lambda v:v//d)

def scaled_flow(X):
    assert norm1(X)<=3
    H=math.lcm(*(int(v.q) for v in X))
    T=H*X
    n=X.rows
    I=s.eye(n)
    K=100
    W=I
    d=1
    for i in range(K,0,-1):
        d*=H*i
        W=d*I+T*W
    assert Q(3**(K+1),math.factorial(K+1))/(1-Q(3,K+2))<Q(1,Z)
    return truncate(Z*W,d)

def check(n,ratio):
    h=H.Cone3D(n)
    A,R=exact(h)
    C=s.Matrix(E.generator(h,Q(1)))
    N=A.rows
    U=scaled_flow(A/10);V=scaled_flow(C*ratio/10)
    # Matrix coefficients of Z times the sampled measurement operator.
    W=Z*s.eye(N);L=R*W
    for j in range(1,n+3):
        for D in (U,V):
            W=truncate(D*W,Z)
        L=L.col_join(R[:n-1 if j<=n+1 else 1,:]*W)
    assert L.rows==N and all(v.is_Integer for v in 2*L)
    # ||W/Z - exact product||_1 <= E, including one floor per product.
    k=s.Rational(N+1,Z)
    err=0
    for _ in range(2*(n+2)):
        err=(1+k)*err+2*k
    mp.mp.dps=95
    # No trust in the inverse proposal. Certify its left residual using integers.
    F=mp.matrix([[mp.mpf(int(2*v))/(2*Z) for v in row] for row in L.tolist()])**-1
    G=s.Matrix(N,N,lambda i,j:int(F[i,j]*Z))
    gain=inf(G)/Z
    residual=inf(G*(2*L)-2*Z**2*s.eye(N))/(2*Z**2)+gain*N*err
    assert residual<s.Rational(1,100)
    b=int(s.ceiling(gain/(1-residual)))
    print(n,ratio,'inverse <=',b,'residual',float(residual),flush=True)
    return dict(ratio=str(ratio),gain_lower=int(s.floor(gain/(1+residual))),gain_upper=b,residual_upper=str(s.Rational(s.ceiling(residual*10**60),10**60)))
if __name__=='__main__':
    results={}
    for n in range(2,8):
        h=H.Cone3D(n)
        A,R=exact(h)
        C=s.Matrix(E.generator(h,Q(1)))
        J,scale,q=design(A,C)
        assert J==n*n-n+2 and q>2*A.rows*J*norm1(scale*C)
        results[n]=dict(J=J,H=scale,q=q,tests=[check(n,x) for x in [s.Rational(1),s.Rational(q+1,q)]])
    (here/'cycles.json').write_text(json.dumps(results,indent=1)+'\n')
