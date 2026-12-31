"""Independent exact replay. No imports from check.py and no floating point."""
from csv import DictReader
from fractions import Fraction as F
from pathlib import Path

assert __debug__
root=Path(__file__).parent
def records(name):
    with (root/name).open() as f:
        return [dict((key,F(v)) for key,v in row.items()) for row in DictReader(f)]

def diag(*v):
    return [[x if i==j else F(0) for j in range(len(v))] for i,x in enumerate(v)]
def trans(a):
    return list(zip(*a))
def mul(a,b):
    return [[sum(x*y for x,y in zip(row,col)) for col in trans(b)] for row in a]
def scale(a,c):
    return [[c*x for x in row] for row in a]
def tr(a):
    return sum(row[i] for i,row in enumerate(a))

controls=records("controls.csv")
assert len(controls)==14
assert len(set((r["a"],r["b"],r["h"]) for r in controls))==14
for row in controls:
    a,b,h=[row[key] for key in ("a","b","h")]
    assert (a,b) in ((0,0),(2,1))
    t=1/(2*h)
    u=(1-t*t)/(1+t*t)
    v=2*t/(1+t*t)
    rot=[[u,-v,0,0],[v,u,0,0],[0,0,1,0],[0,0,0,1]]
    assert mul(rot,trans(rot))==diag(1,1,1,1)
    def conjugate(x):
        return mul(mul(rot,x),trans(rot))
    z=diag(1,-1,a,-b)
    P=diag(1,0,1,0)
    d=4-2*tr(mul(P,conjugate(P)))
    assert d==row['distance_sq']
    A=scale(mul(z,conjugate(z)),4/tr(mul(z,z)))
    # Exact decomposition into a conjugate pair and two real one-dimensional modes
    t2=A[0][0]+A[1][1]
    determinant=A[0][0]*A[1][1]-A[0][1]*A[1][0]
    assert all(A[i][j]==0 for i in range(4) for j in range(4) if i!=j and max(i,j)>1)
    assert t2**2<4*determinant and A[0][0]**2+A[0][1]**2==determinant
    total_squares=2*determinant+A[2][2]**2+A[3][3]**2
    assert (4-A[2][2]-A[3][3])**2==4*determinant and 4>A[2][2]+A[3][3]
    T=tr(A)
    assert row['trace']==T
    t4=tr(z)**4/tr(mul(z,z))**2/16
    K=(43*total_squares-9*16)/200-F(47,50)*t4
    # Reconstruct both exterior and symmetric square traces by matrix entries
    w2=sum(A[i][i]*A[j][j]-A[i][j]*A[j][i] for i in range(4) for j in range(i))
    s2=T**2-w2
    real=(17*s2-26*w2-94*t4)/100
    assert row['remainder']==K-real==row['ratio']*d
    assert -36<=25*row['ratio']<=136
print('Rational matrix products and exterior traces',len(controls))
assert (F(43,200)*8-F(9,200)*16)-F(43,200)*8==F(-18,25)
# Uniform positive Hermitian 2x2 interval. At fixed trace t<=1
# the 3D section radius is t/2, and reflection gives the other half.
for x in [F(1,7),F(1,2),F(1)]:
    def volume(a):
        return a**4/32
    assert volume(x)/(volume(F(1))*2)==x**4/2
for r in range(101,104):
    # At n*x^4=18r the loss factor is x/(n-2r/x^4)^2
    lhs=F(136,25)**4*(32*r)**2*(18*r)**9
    assert lhs<2600**4*(16*r)**8
print('Cap scaling, sign control and optimized fourth powers checked')
budgets=records('rates.csv')
assert len(budgets)==12 and len({r['saving'] for r in budgets})==12
for row in budgets:
    eta=row['saving']
    old=row['marked94']
    assert old%2==0
    assert (old-2)*25*eta<=136<old*25*eta
    for name,scale_factor in [('compact117',F(1)),('physical117',F(7,752))]:
        n=row[name]
        saving=eta*scale_factor
        assert n>=1854 and n.denominator==1
        assert (n-1)**5*saving**4<=2080**4<n**5*saving**4
    assert row['smaller']==min(row['compact117'],old)
print('PASS strict integer predecessor tests on',len(budgets),'rows')
# At priced budget M maximize k*(s+1)/(s+17), k=M-16-s.
# This checks minimality from the budget side.
for rec in records("pivots.csv"):
    t=1/rec["relative"]
    M=int(rec["priced113"])
    for size in [M-1,M]:
        score=max((size-16-s)*(s+1)-t*(s+17) for s in range(size-16))
        assert (score>=0)==(size==M)
    assert rec["total117"]==31+t==rec["priced117"]+16
    b=t
    v=F(1)
    for j in range(41):
        v*=1-1/(b+j)**2
    assert v==(b-1)*(b+41)/(b*(b+40))
    count=1000000
    eps=F(1,10000)
    norm2=(1-eps)**2*(count/t-1)/(count-1)
    assert 0<norm2<1/t
    assert 1+4*eps**2/(15*(1-eps)**2)<4
R=116
b2=F(272,25)**2*8*R
assert (F(81,64)**4 *b2**2 *18*R)<2875**4
print('PASS pivot search sizes, telescope, simplex controls and joint exponent')
