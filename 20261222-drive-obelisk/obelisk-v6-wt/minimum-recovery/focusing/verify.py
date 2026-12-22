"""Exact geometry and ambiguity checks, independent of the Lean definitions."""
from itertools import combinations, product
from sympy import Matrix, diag, diff, eye, factor, simplify, symbols, Function, zeros, Rational

eta = diag(-1, 1, 1, 1)
def ray(r):
    return Matrix([1+r*r+r**4, 2*r, 2*r*r, 1-r*r-r**4])

rays = [ray(i) for i in range(7)]
assert all((k.T * eta * k)[0] == 0 for k in rays)
ds = [Matrix.hstack(*ks).det() for ks in combinations(rays,4)]
assert len(ds) == 35 and all(ds)
print("35/35 four-ray determinants nonzero. Smallest absolute value:", min(map(abs,ds)))

def normal(ks):
    return (Matrix.hstack(*ks).T * eta).nullspace()[0]

def readings(a):
    return [(a.T * eta * k)[0]**2 / 2 for k in rays]

def ricci(a):
    return (eta*a*a.T*eta - (a.T * eta * a)[0]*eta)/2

for missing in range(7):
    ks = rays[:missing] + rays[missing+1:]
    a,b = normal(ks[:3]),normal(ks[3:])
    v,w = a+b,a-b
    left,right = readings(v), readings(w)
    assert [i for i in range(7) if left[i] != right[i]] == [missing]
    assert ricci(v) != ricci(w)
    if missing==6:
        print('Two indistinguishable sources on the first six rays:')
        for c in [v,w]:
            print('  a =',list(c), 'readings =',readings(c))
print('7/7 deletions reveal an exact ambiguity.')

# Twisting null coframe, with an arbitrary isotropic potential h and
# independent trace-free potentials d and e. All are functions of u.
u,v,x,y = symbols('u v x y', real=True)
coords = (u,v,x,y)
b,h,d,e = [Function(n)(u) for n in ['b','h','d','e']]
P = h*(x*x+y*y) + d*(x*x-y*y) + 2*e*x*y
g = Matrix([[P,1,-b*y/2,b*x/2],[1,0,0,0],[-b*y/2,0,1,0],[b*x/2,0,0,1]])
gi = g.inv()
assert g.det() == -1
I=range(4)
def D(f,i):
    return diff(f,coords[i])
C = {(i,j,k):factor(sum(gi[i,m]*(D(g[m,k],j)+D(g[m,j],k)-D(g[j,k],m))
                          for m in I)/2) for i,j,k in product(I,repeat=3)}
# Curvature R^i_{jkl} so Ric_jl = R^i_{jil}.
def R(i,j,k,l):
    return factor(D(C[i,l,j],k)-D(C[i,k,j],l)+
                  sum(C[i,k,m]*C[m,l,j]-C[i,l,m]*C[m,k,j] for m in I))

ric = Matrix(4,4,lambda j,l:factor(sum(R(i,j,i,l) for i in I)))
assert ric == diag(b*b/2-2*h,0,0,0).applyfunc(factor)
assert (gi*ric).trace()==0
tidal = Matrix(2,2,lambda i,j:factor(sum(g[i+2,m]*R(m,0,j+2,0) for m in I)))
assert (tidal-(b*b/4-h)*eye(2)+Matrix([[d,e],[e,-d]])).applyfunc(simplify)==zeros(2)
# theta'=b. Check null gradient, wave equation, canonical stress and full tensor.
grad = Matrix([b,0,0,0])
assert (grad.T*gi*grad)[0] == 0
assert sum(D((gi*grad)[i],i) for i in I)==0
stress = grad * grad.T
assert (ric.subs(h,0)-stress/2).applyfunc(simplify)==zeros(4)
assert simplify(diff(g[0,3],x)-diff(g[0,2],y)-b)==0
print("Measured circulation density =", b)
print("Transverse tidal matrix =",tidal)
print("Only possibly nonzero Ricci entry, uu =",ric[0,0])
print("Scalar curvature = 0. Wave equation = 0. At h=0, Ric = T/2 for every profile.")
assert simplify(ric[0,0].subs(h,b**2/4))==0
assert tidal.subs({h:b**2/4,d:0,e:0}).applyfunc(simplify)==zeros(2)
print("Control h=b²/4, d=e=0 has identical circulation and zero tide.")
