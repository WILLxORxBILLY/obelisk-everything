"""Second reader. Walsh characters and exact Schur complements."""
import csv
import sympy as s
if not __debug__:raise RuntimeError
R=s.Rational
a=R(73,100)
S=s.Matrix(5,16,lambda i,j:(-1)**((j>>i)&1)if i<4 else (-1)**int(j).bit_count())
def turn(c,d,u):
    B=s.Matrix([[c,-d],[d,c]])
    assert B*B.T==s.eye(2)
    # For c-d positive the first two rotated signs are the original signs.
    # Above pi/4 they become -second and first.
    V=s.eye(2)if c>=d else s.Matrix([[0,-1],[1,0]])
    if c<d:u=-u
    H=V*s.Matrix([[a,-u],[u,a]])
    return B,H
def read(m,c,d,u,norm2,loss):
    assert 40*d==(1+c)*m
    A=abs(c-d)
    assert u==min(a,max(0,a+R(1,4)-A-A*A/2))
    B,H=turn(c,d,u)
    # Rebuild one rotation directly from Walsh coefficients
    X=s.diag(B,1,1,1)*S
    Y=s.diag(H,a,a,a)*S
    beta=S.row(0).multiply_elementwise(S.row(1))
    E=s.Matrix([-u,u,0,0,0])*beta
    T=(E+Y).col_join(E-Y)
    assert max((T*T.T).eigenvals())==norm2
    mean=s.zeros(10,1)
    for j in range(16):
        k=(X.col(j).col_join(-X.col(j))).applyfunc(lambda t:max(-a,t*t+2*t-R(1,2)-a))
        assert min(k-T.col(j))>=0
        # orthogonal projection onto centered vectors below k
        v=k.copy()
        live=set(range(10))
        while live:
            b=(sum(v[i]for i in live)-sum(v))/len(live)
            freeze={i for i in live if k[i]<b}
            if not freeze:
                for i in live:v[i]=b
                break
            live-=freeze
        assert sum(v)==0
        mean+=v/16
    assert mean.dot(mean)==8*loss
    # Add a second, independent 3-4-5 turn and test full one-sided Gram
    C,Z=turn(R(4,5),R(3,5),a)
    F=s.Matrix([0,0,-a,a,0])*S.row(2).multiply_elementwise(S.row(3))
    E+=F
    Y=s.diag(H,Z,a)*S
    T=(E+Y).col_join(E-Y)
    X=s.diag(B,C,1)*S
    k=X.col_join(-X).applyfunc(lambda t:max(-a,t*t+2*t-R(1,2)-a))
    assert min(k-T)>=0 and T*s.ones(16,1)==s.zeros(10,1)
    assert T.T*s.ones(10,1)==s.zeros(16,1)
    assert max((T*T.T).eigenvals())==64*a*a
with open('turns.csv')as f:
    data=list(csv.reader(f))[1:]
    assert len(data)==41
    for j,row in enumerate(data):
        assert int(row[0])==j
        read(*map(R,row))
print('41 spectra from exact Gram eigenvalues, cap losses and two-turn centered lifts')
for N,d in [(10,8),(16,10)]:
    for n in range(2,N):
        J=s.ones(n);p=s.ones(n,1)/n
        A=d*(s.eye(n)-J/n)
        G=(A-J).inv()+p*p.T
        k=-d*p;c=d-d/R(n);b=(p.T*k)[0]
        for j in range(n):
            x=k-b*n*s.eye(n).col(j)
            assert (x.T*G*x)[0]==c
        E=A.row_join(k).col_join(k.T.row_join(s.Matrix([c])))
        w=E.inv()*s.ones(n+1,1)
        assert 1/sum(w)==d/R(n+1)-d/R(n)
print('All omitted-index inverse inequalities saturated on W and D restrictions')
