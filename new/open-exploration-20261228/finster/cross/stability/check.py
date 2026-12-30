"""Primary symbolic checks for the cap extension and the Gram obstruction."""
from itertools import combinations, product
import sympy as s

if not __debug__:
    raise SystemExit("enable checks")
Q = s.Rational
V = [x for x in range(32) if x.bit_count() % 2 == 0]
J = sorted(set(V)-{0,15})
D = s.Matrix([[(-1)**(x>>j & 1) for j in range(5)] for x in V])
A,B = [s.Matrix([[int((x^y).bit_count()==d) for y in V] for x in V]) for d in (2,4)]
assert D.T*D == 16*s.eye(5) and B*D == -3*D
assert B**2 == 5*s.eye(16) + 2*A
assert A.eigenvals() == {10:1,2:5,-2:10}
N = {x:{y for y in V if (x^y).bit_count()==4} for x in V}
known = {i for i in V if N[i] <= set(J)}
assert len(known)==6
assert sum(1 for x,y in combinations(J,2) if y not in N[x])==60
cliques = lambda k,W: [set(t) for t in combinations(W,k) if all(y not in N[x] for x,y in combinations(t,2))]
assert not cliques(6,V) and sorted(map(sorted,cliques(5,V)))==sorted(map(sorted,N.values()))
candidates = [t for t in cliques(4,J) if all(len(t&N[i])<=2 for i in known)]
assert sorted(map(sorted,candidates))==sorted(sorted(N[i]&set(J)) for i in set(V)-known)
C=B.extract([V.index(j) for j in J], [V.index(i) for i in V if i not in known])
ns=C.nullspace()
assert len(ns)==1 and all(ns[0]) and all(sum(x) > 0 for x in C.tolist())
assert D.extract([V.index(j) for j in J],range(5)).rank()==5
print('14 anchors, 60 adjacent pairs, 6 complete and 10 forced partial incidence columns')
print('residual rank',C.rank(),'kernel with all entries nonzero',list(ns[0]))
print('total incidence bound',sum(n*(n-1) for n in [5]*6+[4]*10), '= 4 * 60')
a,t=s.symbols('a t')
beta=Q(7,50)
price=Q(47,50)
k2=Q(24,25)*a*(Q(5,2)-a)
k4=Q(16,25)*a*(Q(5,4)-a)
assert s.expand(k4+4*k2 + Q(112,25)*a*(a-Q(65,28))) == 0
for j in [4,5,10]:
    expr = beta*(a-1)**2+(4*a+j*k2)/16-price
    print('homogeneous',j,'gap',s.factor(expr))
R=s.Matrix([[Q(3,8)+Q(5,8)*s.Rational((D.row(x)*D.row(y).T)[0],5)
              for y in range(16)] for x in range(16)])
assert R == s.eye(16)+A/2
assert R.rank() == 6
assert B.T*B/5 == s.eye(16)+A*Q(2,5)
for eps,eta in product([-1,1],repeat=2):
    x,y=1+eps*t,1+eta*t
    def K(m):
        return s.expand((1+Q(5,2)*m*x*y)**2-(Q(5,2)*x**2-1)*(Q(5,2)*y**2-1))
    def bound(p,n):
        poly=s.Poly(s.cancel(p/t**n),t,domain=s.QQ)
        if poly.is_zero: return 0
        return sum(abs(poly.nth(i))/1000**i for i in range(poly.degree()+1))
    assert bound(K(1)-10-10*(eps+eta)*t,2)<=10
    assert bound(K(Q(1,5))+6*(eps+eta)*t,2)<=40
    assert bound(K(-Q(3,5))+2,0)<1
    G=Q(3,2)-Q(5,2)*t+Q(5,2)*t*t
    z=16*(price-t/100-beta*G*(Q(5,2)*x*x-1))
    M=16*(price-t/100-beta*G*G)
    assert bound(z-M,1)<30 and bound(z-10,0)<1
    assert bound(M-10-Q(416,25)*t,2)<32
assert Q(66,25)-Q(1452,1000)>0
assert 24*Q(1,1000)+160*Q(1,1000)**2<1
assert Q(16,5)-Q(242,1000)>Q(14,5)
print('mixed scalar gap at least 1.188 t U^2 + V^2, vector price excess > .175 t')
for j in (4,5,10):
    true=16*beta*G**2
    for eps,eta in product([-1,1],repeat=2):
        x,y=1+eps*t,1+eta*t
        true+=Q(2-eps,4)*Q(2-eta,4)*(K(1)+j*K(Q(1,5)))
    print('mixed uniform score',j,s.factor(true/16-price))
print('passed')
