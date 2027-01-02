"""Second, three-variable existence proof at n=3. No imported generator or interval package."""
from sympy import Matrix, symbols, diag, zeros, Rational as Q, Poly, eye

a,b,t=symbols('a b t')
args=(a,b,t)

def pencil(x,y,z):
    # E, ordered 00 10 11 20 21 22, density coordinates
    f=(x+y)/2
    g=(y+z)/2
    M=diag(x/2,y,y/2,z,z,z/2)
    A=-t*M
    for i,j,c in [(0,1,f),(1,2,y),(1,3,g),(2,4,g),(3,4,z),(4,5,z)]:
        A[i,i]-=c
        A[j,j]-=c
        A[i,j]+=c
        A[j,i]+=c
    # adjugate first column
    v=Matrix([(-1)**j*A.minor_submatrix(0,j).det(method='berkowitz')
              for j in range(6)])
    R=Matrix([[2,1,0,1,0,0],[0,1,2,0,1,0],[0,0,0,1,1,2]])
    return (A[0,:]*v)[0].expand(),(R*M*v).applyfunc(lambda w:w.expand())

d,u=pencil(Q(1),a,b)
e,v=pencil(b,a,Q(1))
v=v[::-1,:]
F=Matrix([d,e,(u[0]*v[1]-v[0]*u[1]).expand()])
p=tuple(map(Q,('4.3681250661229626724107419232688001619451274076405674416336169',
              '24.217583961522144','-3.5154324244408738682492900407227916359101426006540162673038873')))
# Rational Newton steps only choose a centre.
J=F.jacobian(args)
def val(A):
    return A.xreplace(dict(zip(args,p)))
for _ in range(3):
    p=tuple(Q(int(q*10**68),10**68) for q in Matrix(p)-val(J).inv()*val(F))

def bound(g):
    return sum(abs(c)*26**sum(m) for m,c in Poly(g,*args).terms())
def norm(A):
    return max(sum(map(abs,row)) for row in A.tolist())

r=Q(1,10**52)
H=val(J).inv()
assert 1+r<p[0]<p[1]-2*r and p[1]<25 and -5<p[2]<-3
assert norm(H*val(F))<r/2
assert r*norm(H)*sum(bound(q.diff(x)) for q in J for x in args)<Q(1,2)
for w in [u[0],v[0]]:
    assert abs(val(w))>r*sum(bound(w.diff(x)) for x in args)
print('two singular density pencils with proportional nonzero readings',*[float(x) for x in p])
