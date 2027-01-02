"""Independent-product coefficients by direct geometry, angular and precision constants."""
import sympy as s
from fractions import Fraction as F
from itertools import product, combinations
from collections import Counter
from pathlib import Path
assert __debug__
V=[z for z in product((-1,1),repeat=5) if s.prod(z)==1]
for k in range(1,5):
    for j in combinations(range(5),k):
        assert sum(s.prod(v[i] for i in j) for v in V)==0
assert Counter(-sum(v) for v in V)=={-5:1,-1:10,3:5}
x=s.Symbol('x')
P=3*(x+1)**2*(x+5)*(x+21)/1024
assert s.expand(P-x*x-(x-3)**2*(3*x*x+102*x+35)/1024)==0
assert sum(P.expand().coeff(x,j)*m for j,m in enumerate((1,0,5,0,65)))==45*s.Rational(1,16)
assert sum(max(0,-sum(v))**2 for v in V)==45
print('All sign products through degree four and both quartic half-lines PASS')
TW=F(461,1250)
TD=F(2027,9375)
for a,T,U,ratio in [(2,TW,F(11516,625),F(1,10)),(F(5,2),TD,F(1557,100),F(9,80))]:
    b=F(12,5)*(1+a)
    assert F(519,280)*b<=U and F(519,280)*ratio<=T
assert TW>F('.08') and F(11516,625)>F('.32')
assert (TW+F('.08'))*100/9==F(374,75)
assert 20*TW/9==F(922,1125) and 20*TD/F('12.25')==F(32432,91875)
# Opposite smooth comparison
d=F(1,10**50)
assert F('.36')*4*6*50**3<10**7
assert 4*10**14*(d+F(1,10**25))+(3*10**11+10**7)*d+10**24*d<F(1,10**10)
assert 10**10*d*2*16+10**6*10**20*d<F(1,10**20)
assert (1+F(1,10**6))**2+F(1,10**6)<1+F(1,10**5)
assert (1+10**6)*100*16*F(1,10**130)<F(1,10**117)
assert F(519,280)/(1+F(1,10**5))>F('1.85')
print('Leakage coefficients, opposite surplus and error budget PASS')

# Independent spatial Taylor calculation. Coefficient extraction in x through second order.
rows=[]
for tag in ('one','five','eight'):
    a=s.Rational(5,2) if tag=='eight' else s.Integer(2)
    q=a-1
    V0=[s.Matrix(v)/s.sqrt(2) for v in V] if tag=='eight' else [
        s.sqrt(2)*b*s.eye(5)[:,j] for j in range(5) for b in (-1,1)]
    N=len(V0)
    u=s.ones(5,1)/s.sqrt(5) if tag=='five' else s.eye(5)[:,0]
    l=s.Rational(7,50)
    B=4*l*q+s.Rational(16,N)
    v=[w+s.sqrt(q)*x*u+x*x*w.dot(u)*u/2 for w in V0]
    p=[1/s.Integer(N)-B*s.sqrt(q)*w.dot(u)*x/(8*a) for w in V0]
    def cut(z):
        z=z.expand()
        return z.coeff(x,0)+z.coeff(x,1)*x+z.coeff(x,2)*x*x
    g=[cut(w.dot(w)-1) for w in v]
    price=0
    for i,j in product(range(N),repeat=2):
        hinge=cut((1+v[i].dot(v[j]))**2-g[i]*g[j])
        if i==j: assert cut(hinge-4*(g[i]+1))==0
        elif V0[i].dot(V0[j])==a-2: assert hinge==0
        elif tag=='eight':
            assert hinge.subs(x,0)<0
            hinge=s.Integer(0)
        else:
            assert hinge==(4-4*V0[i].dot(u)**2)*(-x*x)
            if hinge.expand().coeff(x,2)<0:hinge=s.Integer(0)
        price+=cut(p[i]*p[j]*(l*g[i]*g[j]+hinge))
    coeff=cut(price-s.Rational(47,50))
    expected={'one':s.Rational(561,1250),'five':s.Rational(461,1250),'eight':s.Rational(2027,6250)}[tag]
    assert coeff==expected*x*x
    idx=[i for i in range(N) if (1 if tag=='eight' else -1)*g[i].coeff(x,1)>0]
    slope=abs(g[idx[0]].coeff(x,1))/(2*s.sqrt(a))
    P0=(1+a)*s.Rational(len(idx),N)
    c=s.cancel(expected/(slope**2*P0**2))
    assert c=={'one':s.Rational(374,75),'five':s.Rational(922,1125),'eight':s.Rational(32432,91875)}[tag]
    rows.append(','.join(map(str,[tag,N,len(idx),slope,expected,P0,c])))
    print(tag,N*N,'products, compact coefficient',c)
raw='trial,sites,marked,slope,trace_price_coefficient,compact_mark_mass,compact_coefficient\n'+'\n'.join(rows)+'\n'
if '--write' in __import__('sys').argv: Path('trials.csv').write_text(raw)
assert Path('trials.csv').read_text()==raw
assert F(1,4)<F(3,10) and F(6,1000)<F(1,100)
print('Actual ordered hinges PASS. One-axis boost reopens the opposite pair.')
