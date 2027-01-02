"""Cross the previous experiment's 12 reversible routes with a preformed record."""
from itertools import permutations
from fractions import Fraction as F
import sympy as s

P={
    'A':((40,40,0,0),(10,-10,0,0)),
    'B':((25,15,20,0),(25,15,-20,0)),
    'C':((25,15,0,12),(25,15,0,-12)),
    'D':((34,30,0,16),(16,0,0,-16))}
def positions(n):
    return tuple(range(n))+tuple(range(40,90-n))

def pair(q):
    return tuple(a+b for a,b in zip(*q))

def run():
    T=16
    s0=11
    words={k:positions(p[0][0]) for k,p in P.items()}
    assert all(pair(q)==(50,30,0,0) for q in P.values())
    # On a word with 50 odd slots C maps to the 50 active comparisons.
    # Their basis is the prefix in each of two banks. The clock eigenvalue
    # on C|word> is 50, common to the two sides, so its phase cancels.
    for a,b in permutations(P,2):
        R=dict(zip(words[a],words[b]))
        assert len(R)==len(set(R.values()))==50
        before={i:s0 for i in words[a]}
        after={R[i]:v for i,v in before.items()}
        # There is no new observation at the collision.
        assert sum(v*v for v in after.values())==sum(v*v for v in before.values())
        for k in range(T-s0):
            after={j:after[j]+1 for j in words[b]}
        gains=tuple(sum(F(x*x,T*T) for j,x in after.items() if (j<40)==left)
                    for left in [True,False])
        assert gains==tuple(p[0] for p in P[b])
        assert tuple(sum(g*F(p[d],p[0]) for g,p in zip(gains,P[b])) for d in range(4))==(50,30,0,0)
        print(a+' -> '+b,'aged gains',tuple(map(int,gains)))
    print('Just after tick 11 slow-start ratio',F(11**2,T**2),'carried at 16',1,
          'forget and restart at 11:',F(5**2,T**2))
    # A coherent superposition on four orthogonal routes.
    C=s.zeros(4*80,4)
    labels=list(P)
    for i,q in enumerate(labels):
        for j in words[q]: C[i*80+j,i]=1
    K=C.T*C
    assert K==50*s.eye(4)
    A=s.Matrix([[1,1,1,1],[1,-1,1,-1],[1,1,-1,-1],[1,-1,-1,1]])/2
    # On the active range the partial isometry can be stored in
    # factorized form. Test action and isometry without a dense 320x320.
    assert A.T*A==s.eye(4)
    R_on_C=C*A*(C.T*C)/50
    assert R_on_C==C*A and R_on_C.T*R_on_C==K
    left=C.extract([i for i in range(320) if i%80<40],range(4))
    right=C.extract([i for i in range(320) if i%80>=40],range(4))
    assert A.T*left.T*left*A+A.T*right.T*right*A==K
    psi=A[:,0]
    print("Orthogonal-label superposition, conditional gains:",
          (left*psi).dot(left*psi),(right*psi).dot(right*psi))
    # Failure if a collimated pair of excitations reuses a direction.
    # orthogonal records vs a common (or sign-reversed) record
    independent=s.Matrix([1,0])+s.Matrix([0,1])
    assert independent.dot(independent)==2
    assert (1+1)**2==4 and (1-1)**2==0
    print('Two unit writes: separate labels 2, parallel reuse 4, opposite reuse 0.')
    # Equal energy on basis inputs does not suffice for coherent transport.
    M=s.Matrix([[1,1]])
    assert M[:,0].dot(M[:,0])==M[:,1].dot(M[:,1])==1
    assert M.T*M!=s.eye(2) and M*s.Matrix([1,-1])==s.zeros(1,1)
    print('Gram counterexample: unit column norms, failed coherent transport.')
if __name__=='__main__':
    if not __debug__: raise RuntimeError('Enable assertions')
    run()

def stationary():
    """Follow-up algebra. Test the stationary graph and its free scale."""
    a=s.symbols('a', real=True, nonnegative=True)
    C=s.Matrix([[1,0],[0,1],[1,-1]]) # full-rank, nontrivial K
    K=C.T*C
    L=C*C.T
    J=s.eye(2).col_join(a*C)
    G=J.T*J
    assert G==s.eye(2)+a*a*K
    assert s.diag(K,L)*J==J*K
    # A lossless change of channel. Different comparison basis and width.
    S=s.Matrix([[0,1],[1,0]])
    R=s.Matrix([[0,0,1],[1,0,0],[0,-1,0],[0,0,0]])
    out=R*C*S.T
    assert out*S==R*C and R.T*R==s.eye(3)
    assert out.T*out*S==S*K
    Jo=s.eye(2).col_join(a*out)
    assert s.diag(S,R)*J==Jo*S
    # Normalize the graph; the record weight saturates, not a^2 times K.
    expected=(a*a*K*G.inv()).applyfunc(s.factor)
    for v,b in [(s.Matrix([1,1]),1),(s.Matrix([1,-1]),3)]:
        assert K*v==b*v
        assert (expected*v-a*a*b/(1+a*a*b)*v).applyfunc(s.simplify)==s.zeros(2,1)
    print('Stationary record: generator and collision transport for all a, graph metric I+a^2 K.')
    print('Normalized register probability at a=1, eigenvalues 1 and 3:',F(1,2),F(3,4))

if __name__=='__main__':
    stationary()
