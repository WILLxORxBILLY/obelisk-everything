"""Read the vectors as Gaussian integer polynomials. Use point interpolation
and solve separate homogeneous systems at omitted probes."""
from pathlib import Path
import csv
import sympy as s
assert __debug__
V=[list(map(int,r)) for r in csv.reader(Path('curve.csv').read_text().splitlines())]
def row(t):
    a=[sum(c*t**k for k,c in enumerate(col)) for col in zip(*V)]
    b=[x+s.I*y for x,y in zip(a,a[4:])]
    w=[s.expand(z*s.conjugate(z)) for z in b]
    for i in range(4):
        for j in range(i+1,4):
            v=s.expand(b[i]*s.conjugate(b[j]))
            w+=[2*s.re(v),2*s.im(v)]
    return w
# Get all coefficients from 17 sample points, including negative arguments.
B=s.Matrix([row(i) for i in range(-8,9)])
E=s.Matrix([[i**k for k in range(17)] for i in range(-8,9)])
L=E.inv()*B
T=L[:16,:]
d=T.det(method='domain-ge')
F=T.adjugate(method='domain-ge')
assert d and max(map(abs,F))*90882048<=5*abs(d)
assert max(map(abs,L[16:,:]*F))*3<=abs(d)
assert 90882048*F[:,-1]==s.Matrix([1,1,-1,-4]+[0]*12)*d
print('Integer interpolation, adjugate and jet bounds verified')
nodes=list(range(1,31))
U=s.Matrix([row(s.Rational(i,2**17))for i in nodes])
def solve(ids):
    M=s.Matrix.vstack(U[ids,:],s.Matrix([[1]*4+[0]*12]))
    return M.inv(method='DM')[:,-1]*4
def level(k,x):
    assert 10**(-k)*abs(x)>=1 and 10**(-k)*abs(x)<10
with open('deletions.csv') as f:cases=list(csv.DictReader(f))
assert len(cases)==30
for i,q in enumerate(cases):
    r=[k for k in range(30)if k!=i]
    a,b=r[:15],r[15:]
    x=solve(a)
    y=(solve(b+[i])-solve(b+[a[0]]))/8
    assert [i+1,a[0]+1,a[-1]+1]==[int(q[k])for k in ('omitted','plus_start','other')]
    level(int(q['height']),max(map(abs,y)))
    for h in (x-y,x+y):
        assert sum(h[:4])==4 and max(map(abs,3*h-4*s.Matrix([-1,-1,1,4]+[0]*12)))<s.Rational(1,2)
    u=U*x
    v=U*y
    assert [k for k in range(30) if u[k]*v[k]]==[i]
    z=s.Rational(272,25)*u[i]*v[i]/sum(U[i,:4])**2
    assert z==s.Rational(int(q['difference_num']),int(q['difference_den']))
    level(int(q['log_gap']),z)
print('30 pairs of full-rank admissible shapes, 870 ties. Exact signed gaps agree.')
