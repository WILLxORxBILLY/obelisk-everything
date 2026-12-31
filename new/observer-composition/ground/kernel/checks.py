"""Finite diagnostics independent of both peer implementations. Exact arithmetic."""
import itertools as it
from math import comb
from sympy import Matrix, I, Rational as R, eye, zeros, kronecker_product as kron, prod


def spin(k):
    X,Y,Z=Matrix([[0,1],[1,0]]),Matrix([[0,-I],[I,0]]),Matrix([[1,0],[0,-1]])
    n=(k-1)//2
    ident=eye(2**n)
    A=[kron(*([Z]*i+[axis]+[eye(2)]*(n-i-1))) for i in range(n) for axis in (X,Y)]
    A.append(kron(*([Z]*n)))
    B=A[:-1]+[-A[-1]]
    for i,a in enumerate(A):
        assert a==a.H and a*a==ident and a.trace()==0
        assert all(a*b==-b*a for b in A[:i])
    assert prod(A)==-prod(B) and prod(A) in (ident,-ident,I*ident,-I*ident)
    signmap=[A[i]*A[-1] if i<k-1 else ident for i in range(k)]
    for j,U in enumerate(signmap):
        assert U*U.H==ident
        for i in range(k):
            assert U*B[i]*U.H==(-1 if i==j else 1)*A[i]
    # Vectorized Kraus space. The dual operator is positive semidefinite
    # by its exact tensor-Pauli eigenbasis. Enumerate all basis vectors.
    eig=[]
    for tup in it.product([eye(2),X,Y,Z],repeat=n):
        W=kron(*tup)
        ev=[]
        for i in range(k):
            x=A[i]*W*B[i]
            assert x in (W,-W)
            ev.append(1 if x==W else -1)
        assert prod(ev)==-1
        eig.append(sum(ev))
    assert max(eig)==k-2 and eig.count(k-2)==k
    print('Opposite sectors',k,'dual levels',sorted(set(eig)),'multiplicity at top',eig.count(k-2))
    for p,q,t in [(R(1,2),R(3,4),[R(1)]*k),(R(1,4),R(4,5),[R(1,i+1) for i in range(k)])]:
        z=sum(1/u for u in t)
        delta=q-p
        # Input mass p stays in +. Mass 1-q stays in -. The rest changes sector.
        assert p+(1-q)+delta==1
        for sign,i in it.product((-1,1),range(k)):
            rho=(ident+sign*t[i]*A[i])/ident.rows
            sigma=(ident+sign*t[i]*B[i])/ident.rows
            plus=p*rho+sum((delta/(t[j]*z)*U*sigma*U.H for j,U in enumerate(signmap)),zeros(*ident.shape))
            target=q*rho
            d=target-plus
            assert plus.trace()==q
            assert d==2*sign*(delta/z)*A[i]/ident.rows
            assert sum(abs(v)*m for v,m in d.eigenvals().items())/2==delta/z
        print(' lengths',t,'transfer',delta,'sharp error',delta/z)


def delta(a,b,c):
    return [(a,b),(a^b,c),(b,c),(a,b^c)]


def row(d,a,b,c):
    x=0
    for i,j in delta(a,b,c):
        if i and j:
            x^=1<<((i-1)*(d-1)+j-1)
    return x


def pivots(d,spaces):
    pivot={}
    tests=[]
    for S in spaces:
        for t in it.product(S,repeat=3):
            x=row(d,*t)
            while x:
                j=x.bit_length()
                if j not in pivot:
                    tests.append(t)
                    pivot[j]=x
                    break
                x^=pivot[j]
    return tests


def cost(m):
    return (2**m-1)*(2**m-2)-comb(m,2)


def boundary():
    for m in range(1,6):
        d=2**m
        r=len(pivots(d,[range(d)]))
        assert r==cost(m)
        a=range(d//2)
        b=[i for i in range(d) if (i&1)==0]
        if m>=2:
            assert len(pivots(d,[a,b]))==2*cost(m-1)-cost(m-2)
        print('Dimension',m,'actual product bits',r)
    S=range(4)
    words=list(it.product(S,repeat=3))
    tests=pivots(4,[S])
    views=set()
    for beta in range(512):
        omega={t:(row(4,*t)&beta).bit_count()%2 for t in words}
        for t,o in omega.items():
            assert sum(omega[x] for x in it.permutations(t))%2==0
            if len(set(t))==1:assert not o
        views.add((tuple(omega[t] for t in tests),tuple(omega.values())))
    assert len(views)==len(set(a for a,b in views))==32
    assert row(4,1,1,2)&2
    for a in range(4):
        assert not row(4,a,a,a)
    print('A minimal panel at m=2',tests,'distinguishes all 32 laws with zero class.')
    # All Fano planes, assigned separately, leave hidden global overlap phases.
    planes={tuple(sorted([0,a,b,a^b])) for a,b in it.combinations(range(1,8),2)}
    assert len(planes)==7
    assert len(pivots(8,sorted(planes)))==35
    print('Every plane product together requires 35 bits, whole product 39.')
    # Genuine sign representatives of the 128 marked classes in dimension 3.
    indices=[(i,i,i) for i in [1,2,4]]+[(i,j,j) for i,j in it.combinations([1,2,4],2)]+[(1,2,4)]
    def phase(x,y,z):
        return sum(1<<k for k,(i,j,l) in enumerate(indices) if x&i and y&j and z&l)
    def comm(t):
        x=0
        for u in it.permutations(t):x^=phase(*u)
        return x
    assert set(comm(t) for t in it.product(range(8),repeat=3))=={0,64}
    vanishing=[j for j in range(128) if all((phase(i,i,i)&j).bit_count()%2==0 for i in range(7))]
    assert vanishing==[0,64]
    print('Three-axis commutators read exactly one of seven coefficients.')


if __name__=='__main__':
    for k in (3,5,7):
        spin(k)
    boundary()
