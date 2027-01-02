"""Exact local gravity calculations. Run python3 verify.py with SymPy."""
from pathlib import Path
from runpy import run_path
from itertools import product
from functools import lru_cache
import sympy as s

if not __debug__:
    raise RuntimeError("Assertions must be enabled")
base = Path(__file__).resolve().parents[2]
p = run_path(str(base / 'gravity-recovery/check.py'))
e, g, wedge, curv, ric = [p[k] for k in ('e','g','wedge','curv','ric')]
M = s.Matrix

def jets():
    a,b,c,t = s.symbols('a b c t',real=True)
    K = M([[a,b],[b,c]])
    J = s.eye(2)-t**2*K/2
    def cosine(u,v):
        x,y = J*M(u),J*M(v)
        return x.dot(y)/s.sqrt(x.dot(x)*y.dot(y))
    for expr,result in [(cosine([1,0],[0,1]),-2*b),(cosine([1,1],[1,-1]),c-a),
                        (J.det(),-a-c)]:
        assert s.simplify(expr.diff(t,2).subs(t,0)-result)==0
    print('Cosine accelerations -2b and c-a, area acceleration -a-c')

def frames():
    v = s.symbols('v:20')
    R = curv(v)
    A = p['optics']()
    A[9:19,:] = -A[9:19,:]
    assert A.det() == s.Rational(16698832846848,15625)
    rows = []
    for j in range(5):
        F = s.eye(4)
        if j==4:
            F[0,0] = 2
            F[1:,0] = s.ones(3,1)
            F[0,1:] = s.ones(1,3)
            F[1:,1:] = s.eye(3) + s.ones(3)/3
        elif j:
            F[0,0] = F[j,j] = s.Rational(5,4)
            F[0,j] = F[j,0] = s.Rational(3,4)
        assert F.T*g*F == g
        W = M.hstack(*(wedge(F[:,i],F[:,0]) for i in range(1,4)))
        K = W.T*R*W
        assert s.expand(K.trace()-F[:,0].dot(ric(R)*F[:,0]))==0
        rows += [-2*K[0,1],-2*K[0,2],-2*K[1,2],K[1,1]-K[0,0],K[2,2]-K[0,0]]
    B = M(rows).jacobian(v)
    L = A[9:19,:]
    scalar = p['components'](s.diag(-1,-1,-1,1,1,1))
    print('Timelike only:', B.rank(), B.T.rref()[1])
    C = L.col_join(B)
    piv = C.T.rref()[1]
    print('Light and timelike:',C.rank(),piv)
    assert C*scalar==s.zeros(C.rows,1)
    assert len(piv)==19
    D = C[list(piv),:].col_join(A[-1:,:])
    print('Mixed determinant:',D.det())
    assert D.inv()*D==s.eye(20)

    # Rows in the table, numbered from 1 within each five-angle group.
    groups = [(1,2,3,4,5),(1,2,3,4,5),(1,2,3,5),(1,2,3),(1,2)]
    ids = [5*j+h-1 for j,hs in enumerate(groups) for h in hs]
    assert B[:20,:].rank()==17 and B.rank()==19
    assert B[ids,:].nullspace() == [scalar]
    D = B[ids,:].col_join(A[-1:,:])
    print('Timelike determinant:',D.det())
    assert D.det()==-s.Rational(9685512225,4194304)
    assert D.inv()*D == s.eye(20)
    assert all(D[:i,:].col_join(D[i+1:,:]).rank()==19 for i in range(20))
    return D

def schwarzschild():
    coords = t,r,theta,phi = s.symbols('t r theta phi', positive=True)
    mass = s.symbols('m', positive=True)
    f=1-2*mass/r
    G=s.diag(-f,1/f,r**2,r**2*s.sin(theta)**2)
    indices=range(4)
    @lru_cache(None)
    def gamma(a,b,c):
        return s.simplify((G[a,b].diff(coords[c])+G[a,c].diff(coords[b])
                          -G[b,c].diff(coords[a]))/(2*G[a,a]))
    norm=[1/s.sqrt(f),s.sqrt(f),1/r,1/(r*s.sin(theta))]
    def component(a,b,c,d):
        h=gamma(a,d,b).diff(coords[c])-gamma(a,c,b).diff(coords[d])+sum(
          gamma(a,c,i)*gamma(i,d,b)-gamma(a,d,i)*gamma(i,c,b) for i in indices)
        return s.simplify((G[a,a]*h*norm[a]*norm[b]*norm[c]*norm[d]).subs(theta,s.pi/2))
    R=M([[component(a,b,c,d) for c,d in p['basis']] for a,b in p['basis']])
    assert R==mass/r**3*s.diag(-2,1,1,2,-1,-1)
    k=e[0]+e[2]
    W=M.hstack(wedge(e[1],k),wedge(e[3],k))
    K=W.T*R*W
    assert K==mass/r**3*s.diag(-3,3)
    chi=r**2*(K[1,1]-K[0,0])
    assert s.simplify(chi-6*mass/r)==0
    assert s.simplify(4*r**4*sum(a*a for a in R)-4*chi**2/3)==0
    print('Schwarzschild metric to tetrad: K = diag(-3,3) m/r^3, chi = 6 m/r')

def example():
    histories=[]
    for bits in product([0,1],repeat=8):
        z,b,c,x=bits[:3],bits[3:6],bits[6],bits[7]
        if all(z[i]+b[i]==b[i]+z[(i+1)%3]==z[i]+x==b[i]+c==1 for i in range(3)):
            histories.append((bits,s.Rational(sum(z)+c,2)))
    assert histories==[((0,0,0,1,1,1,0,1),0),((1,1,1,0,0,0,1,0),2)]
    print('q=1: two histories in 256, removing x leaves chi=2')

if __name__=='__main__':
    print('SymPy',s.__version__)
    jets()
    frames()
    schwarzschild()
    example()
