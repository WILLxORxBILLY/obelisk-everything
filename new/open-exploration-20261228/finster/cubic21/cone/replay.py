from fractions import Fraction as Q
import csv
assert __debug__
c=Q(40,49)
with open('columns.csv') as f:
 r=csv.reader(f)
 next(r)
 for l in range(1,17):
    g=Q(1,16)+Q(l,3840)
    a=c*(16*g-1)
    b=1-15*g
    for m in range(1,15):
        h=1-m*g
        pivot=c*h/(h+g)
        one=a*b+a*a/(c*(1-g))
        delta=a*b+a*a/pivot
        assert delta==c*g*g*(16-m)*(16*g-1)/h
        center=(16-m)*g/h
        rhs=delta*(1+m/(c*h))
        assert list(map(Q,next(r)))==[l,m,b,pivot,one,delta,delta/one,center,rhs]
        assert (16*g-1)**2*g**2/h**2>=0 and center**2>rhs
        assert g*g/h**2>=delta/pivot
 assert next(r,None)==None
print('224 closed forms including 14 zero diagonals')
# The sign chart of one natural tangent. Cauchy controls all choices.
for j in range(1001):
 x=Q(j,1000)
 a=Q(3,4) if x<=Q(1,2) else 3*x*x
 b=Q(1,4) if x<=Q(1,2) else 2*x**3
 u=max(0,(a-Q(3,17))*x-b)
 if x>=Q(1,2):
    assert 3*x*x/17+17*u*u/14==x**6+3*x**2*(1-x*x)**2/14
print('1001 tangent control points')
