"""Exact collective contact ranks and second derivatives for Report 17."""
import os
for key in ['OPENBLAS_NUM_THREADS','OMP_NUM_THREADS','MKL_NUM_THREADS']:
    os.environ[key]='1'
import itertools
import csv
import math
import numpy as np
import sympy as sy

# Nonzero modular minors give rank lower bounds in characteristic zero.
# All factors before modular reduction have absolute value <= p, and all
# matrix products below are over a contracted dimension <= 5.
p=10009
assert sy.isprime(p)
def root(x):
    return next(k for k in range(1,p) if (k*k-x)%p==0)
def inv(x):
    return pow(int(x)%p,-1,p)
t=root(2)
j=root(-1)
E=np.eye(2,dtype=np.int64)
X=np.array([[0,1],[1,0]],dtype=np.int64)
Z=np.diag([1,-1])
Y=np.array([[0,-j],[j,0]],dtype=np.int64)
K=np.kron
I=K(E,E)
G=np.array([K(X,E),K(Y,E),K(Z,X),K(Z,Y),K(Z,Z)])%p
B=np.array([j*x@y%p for x,y in itertools.combinations(G,2)])
H=np.vstack((G,B))
def pivots(A):
    A=A.copy()%p
    h,w=A.shape
    pairs=[]
    for col in range(w):
        row=len(pairs)
        where=np.nonzero(A[row:,col])[0]
        if not len(where):
            continue
        i=row+where[0]
        A[[i,row]]=A[[row,i]]
        pairs.append(col)
        A[row]=A[row]*inv(A[row,col])%p
        where=np.nonzero(A[row+1:,col])[0]+row+1
        A[where]-=A[where,col,None]*A[row]
        A[where]%=p
    return pairs

W=[tuple(2*s*int(i==k) for i in range(5)) for k in range(5) for s in (-1,1)]
D=[s for s in itertools.product((-1,1),repeat=5) if math.prod(s)==1]
def lift(d):
    return np.einsum('i,ijk->jk',d,G)*inv(t)%p
def edge(x,y):
    return sum((a-b)**2 for a,b in zip(x,y))==8
def contact_ranks(F):
    n=len(F)
    rows=[]
    a=2 if n==10 else 5*inv(2)%p
    q=a-1
    for i,k in itertools.combinations(range(n),2):
        if not edge(F[i],F[k]):
            continue
        V=lift(F[i])
        U=lift(F[k])
        P=(2*I-V+U)*inv(4)%p
        T=(U-I)*inv(q)%p
        assert np.all(P@P%p==P) and not np.any(P@T%p@P%p)
        A=(P@H%p@P%p).reshape(15,16).T
        L=P@T%p
        R=T@P%p
        C=(L@H%p@R%p*q%p).reshape(15,16).T
        M=np.zeros((16,15*n),dtype=np.int64)
        M[:,15*i:15*(i+1)]=A
        M[:,15*k:15*(k+1)]=C
        rows.extend(M)  # all sixteen entries, no preselection
        def split(V):
            return ((q-1)*B-V@B%p@V-V@B-B@V)%p
        assert not np.any((P@split(V)%p@P+q*(P@T%p@split(U)%p@T%p@P%p))%p)
    M=np.stack(rows)
    r=len(pivots(M))
    assert r==15*n-30
    for i in range(n):
        assert len(pivots(M[:,15*i:15*(i+1)]))==15
    ranks=[len(pivots(M[:,[j for j in range(15*n) if a<=j%15<b]]))
           for a,b in [(0,5),(5,15)]]
    assert ranks==[5*n-15,10*n-15]
    return len(rows)//16,r,*ranks

# Independent characteristic-zero matrix computation. All directed edges
# are included. The skew mode is B=i Gamma_1 Gamma_2.
def hessian(F):
    I=sy.I
    Z=sy.diag(1,-1)
    X=sy.Matrix([[0,1],[1,0]])
    Y=sy.Matrix([[0,-I],[I,0]])
    E=sy.eye(2)
    U=sy.eye(4)
    K=sy.kronecker_product
    G=[K(X,E),K(Y,E),K(Z,X),K(Z,Y),K(Z,Z)]
    B=I*G[0]*G[1]
    def tr(M):
        return sy.expand(M.trace()/4)
    def red(M):
        return M.applyfunc(sy.expand)
    n=len(F)
    a=sy.Rational(2 if n==10 else '5/2')
    q=a-1
    k=8 if n==10 else 10
    S=V=H=C=0
    cache=[]
    for f in F:
        X=U+sum((x*g/sy.sqrt(2) for x,g in zip(f,G)),0*U)
        Y=(X-2*U)/q
        R=red(q*B-X*B*X)
        A=red(Y*R)
        assert tr(A)==tr(R)==tr(X*R)==0
        cache.append((X,R,-q*tr(A*A)))
    for i,(X,R,v) in enumerate(cache):
        V+=v/n
        T=red(R*X+X*R)
        L=tr(T*T)+2*tr(red(X*X)*red(R*R))
        m=2*(1+a)*tr(R*R)
        S+=(L-m)/n
        C+=(-L+2*m-2*q*v)/n
        count=0
        for j,(Y,P,u) in enumerate(cache):
            if not edge(F[i],F[j]):
                continue
            count+=1
            T=red(R*Y+X*P)
            L=tr(T*T)+2*tr(red(X*Y)*red(R*P))
            H+=(L-q*(v+u))/(2*k*n)
        assert count==k
    assert (V,S,C,H)==((-sy.Rational(4,5),208,-sy.Rational(768,5),0)
                        if n==10 else (0,276,-192,0))
    return V,S,C,H

def scalar_checks():
    t=sy.symbols('t')
    r=sy.Rational
    for q,bar,lam in [(r(3,2)+t,r(5,2)+9*t/8,r(5,36)),
                      (r(3,2)-t,r(5,2)-9*t/10,r(1,7))]:
        M=r(5,2)-3*t/2
        F=(4-q)*(3+2*q*q)/6-r(9,4)*(q-1)
        A=r(5,8)+lam*(r(9,4)-q*q)
        def G(m):
            return (m+r(3,2))**2/(m+q+1)
        h=G(bar) if lam==r(5,36) else (G(bar)+2*G(M))/3
        J=((1+M)**2-q*q+10*((1+M/5)**2-q*q))/16
        expected=([t*(120-77*t)/192,t*(1344+10243*t-1122*t*t-2454*t**3)/(576*(17*t+40))]
            if lam==r(5,36) else [t*(150-257*t)/300,
                t*(1440+85118*t-41355*t*t-15600*t**3+7256*t**4)/(1680*(2-t)*(50-19*t)),
                t*(930-779*t)/2240])
        for a,goal in zip([bar**2-5*(3+2*q*q)/6,F-A*h]+([J-A] if lam==r(1,7) else []),expected,strict=True):
            assert sy.cancel(a-goal)==0
            print('insertion',sy.factor(a))


def boost_check():
    h,m,z=sy.symbols('h m z')
    a=sy.Rational(5,2)
    q=a-1
    n=16
    root=sy.sqrt(10)
    l=(2+root)/18
    A=sy.Rational(5,8)+9*l/4
    x=2*sy.sqrt(q)*z*h+(q+z**2)*h**2+sy.sqrt(q)*z*h**3
    e=sum((-x/a)**j/a for j in range(5)).expand()
    H=n*sum(e.coeff(z,j)*u for j,u in [(0,1),(2,a/5),(4,m)])
    U=n*(a+(q+a/5)*h**2)
    w=A*(H*(4+l*U)-l*n*n)-4*(4+l*(U-2*n+H))
    assert all(w.expand().coeff(h,i)==0 for i in range(4))
    c=w.expand().coeff(h,4)
    assert c.coeff(m)<0
    assert sy.simplify(c.subs(m,sy.Rational(1,4))+64*(2*root-5)/225)==0
    print('boost reciprocal difference, order four',c)


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError("Assertions must be enabled")
    print(f'p={p} sqrt(2)={t} sqrt(-1)={j}')
    with open('contacts.csv','w',newline='') as f:
        writer=csv.writer(f,lineterminator='\n')
        writer.writerow(['law','N','edges','rank','vector_rank','bivector_rank','single_rank',
                         'mean_det2','mean_self0','mean_self1','mean_edge2','translation_net','split_net'])
        for name,F in [('W',W),('D',D)]:
            edges,r,rv,rb=contact_ranks(F)
            v,S,C,h=hessian(F)
            n=len(F)
            a=sy.Rational(2 if n==10 else '5/2')
            q=a-1
            l=sy.Rational(7,50)
            alpha=2*l*q+sy.Rational(4,n)
            beta=4*l*q+sy.Rational(16,n)
            tr=alpha*(1+a/(5*q))-n*beta**2/80
            split=2*l*q*v+(S+l*C)/n
            assert tr>0 and split>0
            row=(name,n,edges,r,rv,rb,15,v,S,C,h,tr,split)
            print(*row)
            writer.writerow(row)
    scalar_checks()
    boost_check()
