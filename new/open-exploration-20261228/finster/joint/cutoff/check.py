"""Two exact cutoffs, the block determinant and the radial graph test."""
import sympy as s
import csv
if not __debug__:raise SystemExit("enable assertions")
a,b,c,d,h,z,x,y,p=s.symbols('a b c d h z x y p')
D=(a+b)*(c+d)*z-a*d-b*c
assert s.expand(a*b*((c*z-d*(1-z)-h/a)*(c*(1-z)-d*z+h/b)-(c+d)**2*z*(1-z))
                +h*h-D*h+a*b*c*d)==0
r=s.Rational
def q(x,y):return (1+x*y)**2-r(43,50)*(x*x-1)*(y*y-1)-p
assert s.cancel(50*(q(x,y)**2-q(x,x)*q(y,y))/(x-y)**2-(
    p*(7*(x+y)**2+100)+36*(x*x+y*y)+244*x*y-14*((x*y)**2+1)))==0
assert r(54,7)+r(7,54)<8 and r(14,5)+r(5,14)<r(16,5)
assert 2+r(7,50)*8+r(43,50)*r(16,5)<6
assert 316-14*8>200
print("PASS pencil determinant, equal-orientation gap and uniform ratio bounds")
with open("sizes.csv","w") as f:
    w=csv.writer(f,lineterminator="\n")
    w.writerow(['squared_radius_cap','all_planes_index','single_star_index'])
    for a in [r(3,2),2,r(5,2),3,4,5,6,7,r(54,7)]:
        t=s.sqrt(1-s.Integer(1)/a)
        n=int(s.floor(1600/(1-t)**4))
        m=int(s.floor(80/(2-3*t+t**3)))
        w.writerow([a,n,m])
assert (n,m)==(79099391,6064)
print('PASS exact cap cutoffs',n,m)
