"""Exact witness interface. Use SymPy Gaussian-rational matrices. No eigenvalue oracle."""
import sympy as s
from sympy import Matrix, Rational as Q, I
if not __debug__:raise SystemExit('enable assertions')
beta=Q(7,50)
def require(b):
    if not b:raise ValueError('invalid strict certificate')
def mat(M,n):
    require(M.shape==(n,n))
    require(all(all(c.is_Rational for c in z.expand().as_real_imag()) for z in M))
def positive(M):
    require(M==M.H)
    for j in range(1,M.rows+1):require(M[:j,:j].det().expand()>0)
def normalized(X):
    mat(X,4)
    require(X==X.H and X.trace()==4)
    t=s.Symbol('r')
    p=s.Poly(X.charpoly(t).as_expr(),t)
    require(p.TC()!=0 and
            sum(a.count_roots(0,s.oo)*m for a,m in p.sqf_list()[1])==2)
def cost(Z,W,coeff):
    mat(W,4);positive(W)
    P=s.zeros(4)
    for a in reversed(coeff):
        require(all(c.is_Rational for c in s.sympify(a).expand().as_real_imag()))
        P=(P*Z+a*s.eye(4)).expand()
    positive((W-P.H*W*P).expand())
    q=(W.inv()*Z.H*W*Z).trace().expand()/4
    z=(Z*P).trace().expand()/4
    return s.expand(Q(43,50)*q-Q(18,25)*z*z.conjugate())
def recover(g,d):
    # Start with all terms active. Removing nonpositive ones can only increase t.
    S=list(range(len(g)))
    while True:
        t=sum(g[i]/d[i] for i in S)/(1/beta+sum(g[i]**2/d[i] for i in S))
        keep=[i for i in S if g[i]*t<1]
        if keep==S:break
        S=keep
    a=[max(0,1-t*v)/w for v,w in zip(g,d)]
    require(t==beta*sum(x*y for x,y in zip(g,a)))
    return 1/sum(a),[v/sum(a) for v in a]
def witness(X,g,d,reader,target=Q(47,50)):
    """reader(i,j,Z) gives a positive metric and polynomial, ascending order."""
    n=len(X)
    require(n==len(d)==len(g)>0)
    U=s.zeros(n)
    for i,A in enumerate(X):
        normalized(A)
        require(g[i].is_Rational and d[i].is_Rational and g[i]>=0 and d[i]>0)
        require(g[i]**2<=A.det().expand())
        for j in range(i+1):
            Z=(A*X[j]).expand()
            U[i,j]=U[j,i]=cost(Z,*reader(i,j,Z))
    positive(s.diag(*d)-U+beta*Matrix(g)*Matrix(g).T)
    c,p=recover(g,d)
    require(c<target and (Matrix(p).T*U*Matrix(p))[0]<c)
    return c,p

if __name__=='__main__':
    x=Matrix([[0,1],[1,0]]);y=Matrix([[0,-I],[I,0]]);z=s.diag(1,-1)
    e=s.eye(4);id2=s.eye(2)
    A,B,C,D,E=[s.kronecker_product(a,b) for a,b in [(x,id2),(y,id2),(z,x),(z,y),(z,z)]]
    eps=Q(1,10**9)
    r=Q(577,408);q=r*r-1
    W=[e+a*r*G for G in [A,B,C,D,E] for a in [-1,1]]
    def near(i,j,Z):
        if i==j:return e,[1-eps]
        if i//2==j//2:return e,[eps-1]
        N=Z-e
        assert (N*N).expand()==(1-q*q)*e
        return (e+N.H*N/(q*q-1)).expand(),[2*(1-eps)/q,(eps-1)/q]
    args=W,[q]*10,[4*r*r+100*eps]*10,near
    c,p=witness(*args,target=Q(94001,100000))
    assert p==[Q(1,10)]*10 and c>Q(47,50)
    print('rational ten points, relaxed comparison only. Upper',c,'below 94001/100000')
    try:witness(*args)
    except ValueError:print('same certificate rejected at the actual crossing')
    else:raise AssertionError
    def jordan(i,j,Z):
        N=Z-3*e
        if i!=j:assert N!=s.zeros(4) and (N*N).expand()==s.zeros(4)
        return (e+10**9*N.H*N).expand() if i!=j else e,[1-eps]
    X=[e+2*A,e+A+B+C+D]
    c,p=witness(X,[Q(3)]*2,[16+500*eps]*2,jordan,Q(926001,100000))
    assert p==[Q(1,2)]*2
    print('nonsemisimple product at 3, relaxed comparison only. Upper',c,'below 926001/100000')
    c,p=recover([Q(0),Q(1),Q(1000)],[Q(4),Q(8),Q(4004)])
    assert p[-1]==0
    print('inactive coordinate test',c,p)
    r,P=s.symbols("r P")
    a,b=10/(4+5*r),10/(4-5*r)
    D=64+144*r-320*r**2+225*r**3
    opt=(4+5*r)*(80+84*r-55*r*r)/(10*D)
    price=(4*a+36*r*a*a/5)*P**2/8+b*(1-P)**2/2+beta*(P*(a-1)+(1-P)*(b-1))**2
    res=price-Q(47,50)-9*r*(100+161*r-200*r*r)/(10*D)-10*D*(P-opt)**2/(16-25*r*r)**2
    assert not s.cancel(res)
    assert not s.cancel(1-opt-(4-5*r)*(80+276*r-505*r*r)/(10*D))
    print('exact completed square for all sign amplitudes and all weights')
    try:witness(X,[Q(3)]*2,[16+500*eps]*2,jordan)
    except ValueError:print('Jordan control also rejected at the crossing')
    else:raise AssertionError
