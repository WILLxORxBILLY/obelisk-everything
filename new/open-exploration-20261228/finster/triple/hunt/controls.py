"""Real four-point split control, direct spectral enclosures and Clifford rank controls."""
from fractions import Fraction as F
from itertools import product
from math import isqrt
import sympy as sp
if not __debug__:raise SystemExit("run without -O")

I=sp.eye(2)
X=sp.Matrix([[0,1],[1,0]])
Y=sp.Matrix([[0,-sp.I],[sp.I,0]])
Z=sp.diag(1,-1)
K=sp.kronecker_product
J=sp.eye(4)
def verify_frame():
    allreal=[K(a,b) for a,b in product([I,X,Y,Z],repeat=2) if (a==Y)==(b==Y) and (a,b)!=(I,I)]
    assert len(allreal)==9 and all(A.conjugate()==A and A.T==A and A*A==J and A.trace()==0 for A in allreal)
    assert sp.Matrix([list(a) for a in allreal]).rank()==9
    gam=[K(X,I),K(Z,I),K(Y,X),K(Y,Y),K(Y,Z)]
    assert all(A*B+B*A==2*int(A==B)*J for A,B in product(gam,repeat=2))
    print('real span 9, Clifford evaluation rank 5 for every unit spinor by anticommutators')

def enclosure(t):
    assert t>=0
    d=10**16
    h=isqrt(int(t*d*d))
    if h*h==t*d*d:return F(h,d),F(h,d)
    assert h*h<t*d*d<(h+1)**2
    return F(h,d),F(h+1,d)

def price(M):
    raw=[]
    norm=0
    for f in ((0,2),(1,3)):
        N=M.extract(f,f)
        tr,det=F(N.trace()),F(N.det())
        assert all(M[i,j]==0 for i in f for j in set(range(4))-set(f))
        # Squared sum of moduli and sum of squared moduli of a real two-by-two matrix.
        if tr*tr>=4*det:
            sq=tr*tr-2*det
        else:
            sq=2*det
        norm+=sq
        raw.append(enclosure(sq+2*abs(det)))
    return tuple(F(43,50)*norm/4-F(18,25)*(sum(x[i] for x in raw)/4)**2 for i in (1,0))

def example():
    axes=(K(Z,I),K(I,Z),K(Z,Z),K(X,I))
    assert all(U*V==V*U and (U*V).trace()==0 for U,V in product(axes[:3],repeat=2) if U!=V)
    assert axes[0]*axes[3]==-axes[3]*axes[0]
    aux=(axes[1],axes[0],axes[1],axes[1])
    radii=(F(1),F(6,5),F(3,2),F(2))
    h=F(1,250)
    points=[]
    g=0
    for i,(R,U,V) in enumerate(zip(radii,axes,aux)):
        p=h
        q=0 if i==0 else h
        M=J+R*U+((p+q)*J+(p-q)*U)*V/2
        assert M.T==M and M.trace()==4 and M*axes[1]==axes[1]*M
        assert sorted(F(v) for v,n in M.eigenvals().items() for _ in range(n))==sorted([1+R+p,1+R-p,1-R+q,1-R-q])
        points.append(M)
        g+=enclosure(F(M.det()))[0]/4
    low=high=0
    for M,N in product(points,repeat=2):
        a,b=price(M*N)
        low+=a/16
        high+=b/16
    A=sum(r*r for r in radii)/4
    e2=F(7,8)*h*h
    bound=F(24,25)+A**2/2000-426*A*e2-F(7,50)*((A-1)**2-g*g)
    assert F(47,50)<bound<=low<=high and high-low<F(1,10**14)
    print('four split points A',A,'mean splitting square',e2,'g lower',g)
    print('certified bound',bound,'above 47/50 by more than',int((bound-F(47,50))*10**6),'/ 1000000')
    print('direct spectral interval',low,high)


def obstruction():
    lo,hi=enclosure(F(47,7))
    c0=(1+2*(1+lo)-F(47,7))/(1+hi)**2
    c1=(1+2*(1+hi)-F(47,7))/(1+lo)**2
    assert F(1138357,10**7)<c0<c1<F(1138358,10**7)<F(1,8)
    for den,upper in [(4,F(12746,1000)),(8,F(13782,1000))]:
        assert 1/(F(1,15)+(c0-F(1,15))/den)<upper
    swap=sp.zeros(16)
    for i,j in product(range(4),repeat=2):
        swap[4*i+j,4*j+i]=1
    plus,minus=((sp.eye(16)+sgn*swap)/2 for sgn in [1,-1])
    allP=[K(a,b) for a,b in product([I,X,Y,Z],repeat=2) if (a,b)!=(I,I)]
    assert sum((K(A,A) for A in allP),sp.zeros(16))==4*swap-sp.eye(16)
    for A in allP:
        D=(K(A,J)+K(J,A))/2
        assert (D*D*plus).trace()==6 and (D*D*minus).trace()==2
        realP=[B for B in allP if B==B.T]
        assert sum((B*A*B for B in allP),sp.zeros(4))==-A
        if A in realP:assert sum((B*A*B for B in realP),sp.zeros(4))==A
    print('twirl, symmetric and alternating compression norms, radical and rank bounds verified')


def heterogeneous():
    from itertools import permutations
    words="XI IX XX|YI IY YY|ZI IZ ZZ|XY YZ ZX|XZ YX ZY"
    basis=dict(zip('IXYZ',[I,X,Y,Z]))
    M=lambda word: K(*[basis[k] for k in word])
    triples=[row.split() for row in words.split('|')]
    assert len(set(sum(triples,[])))==15
    spectra=[(1,2,0),(sp.sqrt(3),0,0),(sp.Rational(3,2),sp.sqrt(5)/2,sp.Rational(1,2)),
             (sp.sqrt(2),sp.sqrt(2),0),(sp.sqrt(10)/2,sp.sqrt(3)/2,sp.Rational(1,2))]
    for row,(R,p,q) in zip(triples,spectra):
        A,B,C=[M(w) for w in row]
        assert A*B==B*A and A*B in (C,-C)
        assert R>=1 and p<=1+R and q<=R-1
        vals=[R+p,R-p,-R+q,-R-q]
        assert sp.expand(sum(v*v for v in vals))==12
        W=sp.Matrix([[1,1,-1,-1],[1,-1,1,-1],[1,-1,-1,1]])
        cols=sp.Matrix.hstack(*(W*sp.Matrix(col)/4 for col in permutations(vals)))
        assert cols*sp.ones(24,1)==sp.zeros(3,1)
        assert (cols*cols.T).expand()==24*sp.eye(3)
    assert F(8,25)*F(32,5)-F(9,50)*4==F(166,125)
    print("five correlated spectra, 120 labeled assignments, exact lower price 166/125")
if __name__=='__main__':
    verify_frame()
    example()
    obstruction()
    heterogeneous()
