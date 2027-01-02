"""Independent checks for N and O. No replay.py, nine.py or matrix files."""
from itertools import product,combinations
from math import comb
import numpy as np
from sympy import Matrix,eye,Rational,sqrt,symbols,expand,simplify,I

# Test the log-norm mixed coefficient on two independent complex jets.
def mixed_log(h0,h1,h2):
    return simplify(h2/h0-h1*h1.conjugate()/h0**2)
t,u=symbols('t u',real=True)
v=Matrix([1,I]);w=Matrix([2-I,1+I]);C=Matrix([[1,2*I],[-2*I,3]])
h=expand(((v.H+u*w.H)*(eye(2)-t*u*C)*(v+t*w))[0])
z0=h.subs({t:0,u:0})
jet=mixed_log(z0,h.coeff(t,1).subs(u,0),h.coeff(t,1).coeff(u,1))
assert jet==simplify((w.H*w-v.H*C*v)[0]/z0-abs((v.H*w)[0])**2/z0**2)
# Sym^3 of the two-dimensional disk. The tensor sum lowers one factor.
basis=list(product((0,1),repeat=3))
F=Matrix(8,4,lambda j,k:int(sum(basis[j])==k)/sqrt(comb(3,k)))
T=Matrix(8,8,lambda i,j:int(sum(basis[i])==sum(basis[j])+1 and
                            sum(x!=y for x,y in zip(basis[i],basis[j]))==1))
A=F.T*T*F/sqrt(3)
assert F.T*F==eye(4) and [A[j+1,j]**2 for j in range(3)]==[1,Rational(4,3),1]
R=A.T*A-A*A.T
assert list(R.diagonal())==[1,Rational(1,3),-Rational(1,3),-1]
assert -R[3,3]+(R[1,1]-R[0,0])+R[2,2]==0
# Sharp order-of-vanishing constraint from the tangent action at the node.
assert [(k,k%5) for k in range(1,15) if k%5 in (1,4) and k-1<2]==[(1,1)]
# Independent projective metric calculation in an indefinite four-space.
r,x,y=symbols('r x y',real=True)
H=Matrix.diag(1,-1,1,-1);base=Matrix([1,0,0,r])
hor=Matrix([0,1,r,0]);vert=Matrix([0,0,0,x+I*y])
def inner(a,b):return (a.H*H*b)[0]
s=inner(base,base)
def length(a):return simplify(-inner(a,a)/s+inner(a,base)*inner(base,a)/s**2)
assert inner(hor,vert)==inner(base,hor)==0 and length(hor)==1
assert simplify(length(vert)-(x*x+y*y)/s**2)==0
assert length(Matrix([0,1,2*r,0])).subs(r,Rational(3,4))<0
print('Jets, sharp symmetric cube, root orders, radial cross terms and excessive-arrow control passed.')

# Direct residue calculation. Global exchange of the two vacuum triples is +1
# on the source, and -1 on the 111 target. Vacuum probability at one cross pair
# equals d^(-2), via the categorical trace on the separated simple leaves.
s0=pow(3,-2,5)
assert [v for v in product(range(5),repeat=3)
        if (v[0]+3*v[1]+v[2])%5==1 and (v[0]+v[1])%5==s0 and
        (2*v[2])%5==0]==[(3,1,0)]
# Independent specializations of the 21-dimensional comb. Use unscaled
# symmetric F matrices and FULL TWISTS only for every charge projector.
leaves=[(0,)]
for _ in range(9):
    leaves=[p+(b,) for p in leaves for b in (0,1) if b or p[-1]]
paths=[p for p in leaves if not p[-1]]
assert len(paths)==21
E=np.eye(21,dtype=np.int64)
def rank(M,p):
    B=M.copy()%p
    h=0
    for j in range(B.shape[1]):
        good=np.flatnonzero(B[h:,j])
        if len(good)==0:continue
        k=h+good[0]
        B[[h,k]]=B[[k,h]]
        B[h]=B[h]*pow(int(B[h,j]),-1,p)%p
        rows=np.flatnonzero(B[h+1:,j])+h+1
        if len(rows):
            B[rows,j:]=(B[rows,j:]-np.outer(B[rows,j],B[h,j:]))%p
        h+=1
        if h==B.shape[0]:break
    return h

def check(p,z,b):
    a=(z+pow(z,-1,p))%p
    assert pow(z,5,p)==1 and z!=1 and b*b%p==a
    f=np.array([[a,b],[b,-a]],dtype=np.int64)
    assert np.array_equal(f@f%p,np.eye(2,dtype=np.int64))
    tau=-pow(z,-1,p)%p
    def gen(j):
        B=np.zeros_like(E)
        for i,l in enumerate(paths):
            if l[j-1]!=l[j+1]:B[i,i]=tau
            elif not l[j-1]: B[i,i]=pow(z,-2,p)
            else:
                for k,m in enumerate(paths):
                    if m[:j]+m[j+1:]==l[:j]+l[j+1:]:
                        B[k,i]=(f@np.diag([pow(z,-2,p),tau])@f)[m[j],l[j]]%p
        return B
    g={j:gen(j) for j in range(1,9)}
    def word(w):
        M=E
        for j in w:M=M@g[j]%p
        return M
    def inv(w):return tuple(-i for i in reversed(w))
    for j in range(1,9):
        g[-j]=word((j,)*9)
        assert np.array_equal(word((j,-j)),E)
    def cut(j,n):
        twist=word(tuple(range(j,j+n-1))*n)
        t=z*z%p
        # Full twist = theta_output / theta_tau^n.
        M=(twist*pow(t,n,p)-E*t)*pow(1-t,-1,p)%p
        assert np.array_equal(M@M%p,M)
        return M
    def pull(w,X):return word(inv(w))@X@word(w)%p
    def commute(A,B):return not np.any((A@B-B@A)%p)
    def meet(X):
        # Matrix units, row-major vectorization. Unknown operator is unrestricted.
        M=np.vstack([np.kron(A,E)-np.kron(E,A.T) for A in X])
        return 441-rank(M,p)
    U=[cut(j,2) for j in (1,3,5)]
    R=cut(7,3)
    assert [rank(m,p) for m in U+[R]]==[8,8,8,5]
    assert all(not commute(M,pull((6,6),R)) for M in (U[2],R))
    sh=(6,7,3,4,5,6)
    answers=[]
    for w in [sh,(2,2)+sh,sh+(6,6)]:
        D=[pull(w,cut(j,3)) for j in (1,4,7)]
        answers.append((all(commute(A,B) for A in U for B in D),
                        all(np.array_equal(U[k],pull(w,cut(1+3*k,2))) for k in range(3))))
        if w!=sh:continue
        X=U+[R]+D
        assert all(commute(X[i],X[j])==((i,j) not in [(3,4),(3,5),(3,6)])
                   for i,j in combinations(range(7),2))
        assert meet([R,*D])==17
        active=E
        for M in U:active=active@(E-M)%p
        weight=active@R%p
        for M in D:weight=weight@(E-M)%p
        assert weight.trace()%p==(7*(1+a)-11)%p
        assert rank(active,p)==5 and rank(active@R,p)==1
    assert answers==[(True,True),(True,False),(False,False)]
    print('Specialization p, zeta, b, commutant dimension, overlap:',p,z,b,17,int(weight.trace()%p))

# Count full-support subspaces two ways. A rank r generator matrix
# has nonzero columns spanning the ambient r-space. Divide by |GL_r|.
def gaussian(k,r):
    if r>k:return 0
    from math import prod
    return prod(5**k-5**j for j in range(r))//prod(5**r-5**j for j in range(r))
def subspaces(k,r):
    from math import prod
    a=sum((-1)**j*comb(k,j)*gaussian(k-j,r) for j in range(k+1))
    # Recurrence by span of the first i columns.
    h=[1]+[0]*r
    for _ in range(k):
        h=[v*(5**j-1)+(h[j-1]*(5**r-5**(j-1)) if j else 0)
           for j,v in enumerate(h)]
    assert a*prod(5**r-5**j for j in range(r))==h[-1]
    return a
def trees(n):
    # Pruefer string on internal symbols with each occurring at least twice.
    from math import factorial,prod
    def ways(m,l):
        if not l:return int(m==0)
        return sum(comb(m,i)*ways(m-i,l-1) for i in range(2,m+1))
    t=[ways(n+k-1,k+1)//factorial(k+1) for k in range(n-2)]
    assert t[1]==2**(n-1)-n-1 and t[-1]==prod(range(1,2*n-4,2))
    # Independently attach a new labeled leaf to a vertex or subdivide an edge.
    row=[1]
    for m in range(3,n):
        row=[(j+1)*a+(m+j-1)*b for j,(a,b) in enumerate(zip(row+[0],[0]+row))]
    assert row==t
    f=[sum(t[k]*subspaces(k,r) for k in range(n-2)) for r in range(n-2)]
    assert 4*f[1]==sum(t[k]*4**k for k in range(1,n-2))
    print('n, trees by edges, finite subgroup classes by rank:',n,t,f)
if __name__=='__main__':
    for params in ((31,2,7),(71,25,24),(101,36,27)):check(*params)
    for n in range(6,10):trees(n)
