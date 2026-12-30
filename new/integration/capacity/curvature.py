"""Lower certificate for the averaged information loss. All checks rational."""
from bloch import m,sig,zz,B,Q,s,k,ln2,S,add,neg
from itertools import product

N=800
scale=10**19
err=Q(1,10**12)
assert 25*Q(24,25)**(N+1)+16*Q(N+1,scale)<err

def derivative(rho):
    # Row-major divided-difference matrix via a polynomial in left/right multiplication
    assert (rho-s.eye(4)/25).is_positive_definite and (s.eye(4)-rho).is_positive_definite
    a=(s.eye(4)-rho)*100
    assert all(x.is_Integer for x in a)
    lists=a.tolist()
    a=[[int(x) for x in row] for row in lists]
    def ident():
        return [[int(i==j) for i in range(4)] for j in range(4)]
    def multiply(M):
        return [[sum(x*y for x,y in zip(row,col)) for col in zip(*M)] for row in a]
    # W_n = sum_{u+v=n} a^u tensor a^v
    P=ident()
    W=[[int(i==j) for i in range(16)] for j in range(16)]
    out=[[0]*16 for _ in range(16)]
    den=1
    for n in range(N+1):
        for i,j in product(range(16),repeat=2):
            out[i][j]+=W[i][j]*scale//(den*(n+1))
        P=multiply(P)
        W=[row for i in range(4) for row in multiply(W[i::4])]
        W=[W[4*j+i] for i,j in product(range(4),repeat=2)]
        for i,j,h in product(range(4),repeat=3):
            W[4*i+j][4*i+h]+=P[j][h]
        den*=100
    out=s.Matrix(out)/scale
    assert out==out.T
    return out

def certify():
    D0=derivative(B)
    # All four marginals are conjugate by permutations.
    v=m[1,1]
    D=derivative(v)
    pieces=[]
    for a,b in zz:
        x=s.Matrix([[0,1],[1,0]])
        P=k(x**int(a<0),x**int(b<0))
        assert P*v*P==m[a,b]
        pieces.append(k(P,P)*D*k(P,P))
    # The true Hessian is PSD. This G is between it and a 5*err upward shift.
    G=s.diag(*pieces)-k(s.ones(4)/4,D0)+3*err*s.eye(64)
    # Dual multipliers for HM = MH = N.
    R=-s.Matrix([[0,-357284,357284,0],
                 [206576,-220591,-79980,1382910],
                 [-206576,79980,220591,-1382910],
                 [0,-259142,259142,0]])/10**9
    rhs=sig[(1,1),0]-v
    # Columns of L: coefficient on T_ab[i,j] for R:(H M) + R.T:(M H).
    L=s.zeros(64,16)
    for a,b,i,j in product(range(4),repeat=4):
        L[48+4*i+j,4*a+b]=int(i==b)*R[a,j]+int(j==a)*R.T[i,b]
    # Positive definiteness follows from comparison with the true PSD Hessian.
    # Rational solve, full-column test.
    X=G.inv(method='DM')*L
    assert G*X==L
    answer=2*((R+R.T).T*rhs).trace()-(L.T*X).trace()-64*5*err
    assert answer>Q(98,10**6)
    gap=answer/(32*ln2[1])
    print('Hessian quadratic lower (millionths)',s.floor(answer*10**6))
    print('gap above averaged lower (trillionths of bit)',s.floor(gap*10**12))
    lo,_=add((1,1),S(B),neg(S(v)))
    print('sequential lower (trillionths of bit)',s.floor((lo+gap)*10**12))
    assert gap>Q(44,10**7)

if __name__=='__main__':
    if not __debug__: raise RuntimeError('assertions required')
    certify()
