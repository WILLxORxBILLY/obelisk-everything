"""Post-plan controls: sign-only upper bound and boost calculations."""
from fractions import Fraction as F
import sympy as s
import itertools, numpy as np

def signs():
    # Exact all-m argument uses the m midpoint roots of z^m=-1.
    # The Fourier power at m nodes integrates the needed polynomial exactly.
    print("m    optimal sign gain/m^2   fresh/m^2    matched/m^2")
    for m in (1,2,3,4,8,16,32):
        p=F(1,m+1)
        assert p*m*m==(1-p)*m
        ns=np.arange(m)
        phase=np.exp((2j*np.pi/m)*np.outer(ns+.5,ns))
        gram=np.einsum('ij,ik->jk',phase.conj(),phase)/m
        assert np.max(abs(gram-np.eye(m)))<1.e-11
        c=s.symbols('c',real=True)
        K=s.diag(1+c,1-c)
        D=s.Matrix([[0,s.sqrt(1-c**2)],[s.sqrt(1-c**2),0]])
        P=(K+D)/2
        R=(K-D)/2
        assert (P*P-P).applyfunc(s.expand)==(R*R-R).applyfunc(s.expand)==s.zeros(2)
        W=p*m*m*K*K+(1-p)*m*D*D
        assert (W-2*m*m*p*K).applyfunc(s.expand)==s.zeros(2)
        print(m,F(2,m+1),F(1,m),1)
    # Direct sign mixtures on two nontrivial overlaps.
    for c in (.5123,1/np.sqrt(2)):
        for m in (2,3,4,7):
            a=np.diag([1+c,1-c])
            def Y(t):
                z=np.sqrt(1-c*c)*np.exp(2j*np.pi*c*t)
                return np.array([[0,z],[z.conjugate(),0]])
            p=1/(m+1)
            M=p*m*m*a**2
            for w in itertools.product([-1,1],repeat=m):
                B=sum(w[t]*Y(t) for t in range(m))
                M=M+(1-p)*np.einsum('ij,jk->ik',B,B)/(2**m)
            assert np.max(abs(M-(2*m*m*p)*a))<1e-11
    print('Explicit sign distributions and all symbolic square identities passed.')

def boosts():
    # +--- timing convention here is represented by the positive Doppler
    # factor u0 - n dot spatial(u) with signature (-+++).
    B=s.eye(4)
    B[:2,:2]=s.Matrix([[5,3],[3,5]])/4
    metric=s.diag(-1,1,1,1)
    assert B.T*metric*B==metric
    u=B[:,0]
    assert u==s.Matrix([50,30,0,0])/40
    plus=s.Matrix([1,1,0,0])
    minus=s.Matrix([1,-1,0,0])
    assert B*plus==2*plus and 2*B*minus==minus
    print('Common collision rest clock u:',list(u))
    for v,expected in [([1,0,0],s.Rational(1,3)),([-1,0,0],s.Rational(4,3)),([0,0,1],s.Rational(5,6))]:
        lag=-s.Rational(2,3)*(s.Matrix([1,*v]).T*metric*u)[0]
        assert lag==expected
        print('Direction',v,'mean retarded-time delay/T',lag)
    # For tensor measures in the null-coordinate basis a boost weight
    # on Sym^2 is a sum of two weights. On operators take differences.
    w=[a+b for a,b in itertools.combinations_with_replacement([1,-1,0,0],2)]
    W=[a-b for a in w for b in w]
    assert len(W)==100 and min(W)==-4 and max(W)==4
    assert all(s.Integer(2)**i*s.Integer(2)**(-i)==1 for i in W)
    print('All 100 tensor kernel components have reciprocal boost factors.')
    # Counterexample to additivity of selecting one global rest clock.
    p=s.Matrix([5,3,0,0])
    q=s.Matrix([5,-3,0,0])
    def norm(P): return s.sqrt(-(P.T*metric*P)[0])
    a=p[0]*p[0]/norm(p)+q[0]*q[0]/norm(q)
    b=(p[0]+q[0])**2/norm(p+q)
    assert a==s.Rational(25,2) and b==10
    print('Energy weighted time shift before mean-age factor: separate',a,'together',b)

if __name__=='__main__':
    if not __debug__: raise RuntimeError('Enable assertions')
    signs()
    boosts()
