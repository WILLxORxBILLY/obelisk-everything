"""Check the full Hermitian map and the split projection on a Clifford basis."""
import sympy as S, csv, itertools
if not __debug__: raise RuntimeError
I=S.I
A=S.eye(2);P=S.Matrix([[0,1],[1,0]]);Q=S.Matrix([[0,-I],[I,0]]);Z=S.diag(1,-1)
G=[S.kronecker_product(u,v)for u,v in [(P,A),(Q,A),(Z,P),(Z,Q),(Z,Z)]]
M=S.eye(4);tau=lambda X:S.trace(X)/4
basis=[M]+G+[I*x*y for x,y in itertools.combinations(G,2)]
assert S.Matrix(16,16,lambda i,j:tau(basis[i]*basis[j]))==S.eye(16)
for B,h in zip(basis,[5]+[-3]*5+[1]*10,strict=True):
    assert sum([x*B*x for x in G],S.zeros(4))==h*B
print('All 16 Clifford channels verified')
a,g=S.symbols('a g');R=S.Rational
T=(1+a+(1-3*a/5)*(1+25*g/24)-R(121,2400))/2
L=S.expand((T-(a-1)*g/2)/R('1.09')+R('.14')*(a-1)*g)
H=S.expand(R('.14')*g**2+R('.62')*(R('1.7')-g**2/2))
assert S.Poly(L,a,g).degree_list()==(1,1)
assert L.diff(g).subs(a,2)<0 and L.diff(g).subs(a,R('2.5'))<0
assert L.subs({a:R('2.5'),g:R('.5')})==R(32521,32700)
assert L.subs({a:2,g:R('.5')})>1
assert H.subs(g,R('.5'))==R(2023,2000)
assert H.diff(g,2)<0 and H.diff(g).subs(g,0)==0
rows=list(csv.reader(open('cuts.csv')))[1:]
assert len(rows)==101
for j,row in enumerate(rows):
    u,*v,h,p=map(R,row)
    assert u==R(j,200) and len(v)==3 and h==H.subs(g,u)
    assert v==[L.subs({a:2+R(i,4),g:u}) for i in range(3)]
    assert 0<p<1 and (1-p)*(min(v)+h)==R('1.88')
print('Both coefficient identities, extrema and 101 stationary mass cuts verified')
u=S.Symbol('u')
n=R('.4')
a1=(R('.5')+R('1.15')*u)/(n+u/2)+(R('.5')-R('1.15')*u)/(n-u/2)
assert S.cancel((R('2.5')-a1)*(R('.16')-u**2/4))==R('.525')*u**2
assert 10*R(1,2000)+8*R(1,2000)**2<R('.01')
print('Moving demicube second moment identity verified')
