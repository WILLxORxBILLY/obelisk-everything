"""Directed rational constants, exact spectral controls and sharp mass test."""
from fractions import Fraction as F
from math import comb
from itertools import product
import sympy as s
assert __debug__
a=F(1,100000)
b=F(1,1000)
assert F(22,25)**2>157*F(3,50)**2
assert (3*a**2 <= 1 and 2*a**2+b**2 <= 1)
assert a**6*b**4 >= F(1,10**56)==a**10*b**2
assert sum(comb(6,k)*(4*b)**k for k in range(2,7))+6*3*b*b < 300*b*b
assert 2*b+300*b*b<F('0.004')
assert 2*a+300*b*b<F('0.0004')
assert F(1,25)-2*F('.004')>=F(3,100)
eta=48*a
R=F(32,1000)
gap=F(3,100)
assert R*gap==2*eta
assert 2*R*eta/gap<1
assert 2*R*eta+2*R**2<F(21,10)*R**2
assert (1+R**2)**2*(2+F(21,10)*R**2)<2+10*R**2
assert 10*R**2<F(11,1000)
assert 2*F('.004')+F('.011')<F('.02')
assert 2*F('.0004')+F('.011')<F('.012')
assert 4*F('.012')<F('.1')
assert F('1.57')<2*F('.9')**2
assert F('.17')*16*4*F('2.1')**2<50
print('Forced break, contraction, normalized J-unitaries and all error constants PASS')
gaps=set()
for signs in product([1,-1],repeat=4):
    if sum(signs):continue
    for j in (1,2,3):
        internal=sum(x!=y for group in (signs[:j],signs[j:]) for i,x in enumerate(group) for y in group[i+1:])
        if j!=2:assert internal==2
        else:assert internal in [0,2]
        gaps.add((j,internal))
assert len(gaps)==4
n0=10**60
assert 2*103*36*10**56<n0
assert 11**2>103
for mult,C in [(1,4*10**20),(8,4*10**21)]:
    assert (4*50*11*mult)**7*n0**2 < C**7
assert 8*F('.14')>1 and 7**2*10**20>4*10**21
print('Deletion, reciprocal spectrum and compression at all budgets >= 10^60 PASS')
# one spectator and a resonant pair
u,z,w=s.symbols('u z w')
def rot(k,i):
    V=s.eye(3)
    V[0,0]=V[i,i]=(1-k*k*u)/(1+k*k*u)
    V[0,i]=-2*k*s.sqrt(u)/(1+k*k*u)
    V[i,0]=-V[0,i]
    return V
D=s.diag(2,1,-1)
U=rot(3,1)*rot(1,2)
assert s.simplify(U*U.T)==s.eye(3)
pol=s.factor((D*U*D*U.T).charpoly(z).as_expr())
blow=s.factor(pol.subs(z,1+w*u)/u**2)
assert s.expand(blow.subs(u,0))==-3*((w-12)**2+144).expand()
assert s.discriminant(pol.subs(u,s.Rational(1,10**10)),z)<0
assert 144*(F('.86')*F(2,3)**2-F('.045')*8*F(2,3))==F(512,25)
print('Real-product shortcut rejected. Imaginary split ±12 and quartic residue 512/25 PASS')
# common-law mass at nineteen out of twenty
h=-F(19,581)
for n in range(2,20):
    q=F(1,n)
    e=h+(1-h)*q
    T=n*(n-1)/(1-h)
    m=1-n*F(19,600)
    assert e>0 and (e-h)**2*T==1-e
    assert m**2*(1-e)==e**2*T
assert m==F(239,600)
print('Exact compensating mass, all proper nonsingleton subsets. 19-row floor 239/600 attained.')
