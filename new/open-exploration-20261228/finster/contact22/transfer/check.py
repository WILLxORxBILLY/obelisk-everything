"""Audit using earlier Gram maps and exact univariate positivity."""
import sympy as s
import csv,sys
from pathlib import Path
assert __debug__
sys.path.insert(0,str(Path('../../kernel').resolve()))
import check as source
w,v,x,y,j,t,r,h,m,n,d,a,b=s.symbols('w v x y j t r h m n d a b')
R=s.Rational
def feature(L,w,x):
 return sum(c*w**k*(1 if u=='I' else x) for u,c,k in L)
f=R(9,5)*w**2*v**2
for name,level,factor,L,T in source.maps():
 if level==0 and name in 'ABCDE':
    c=dict(A=-R(1,3),B=-R(4,3),C=R(25,3),D=2,E=2*w*v)[name]
    f-=c*factor*feature(L,w,x)*feature(T,v,y)
g0=-3*j**3/4+(3*j-1)*h/4+11*j**2/20-11*j/20-R(1,20)
l=lambda z:11*z/30-7*z**3/18
assert s.expand(f-g0.subs({j:w*v,h:w*w+v*v})-x*l(v)-y*l(w)+2*x*y/9)==0
assert s.expand(2*(t*t-a)+2*j*a-(t**3-2*t*a+b)/3-4*(t*a-b)/3+25*b/3
                -(2*t**2-t**3/3-2*(1-j+t/3)*a+28*b/3))==0
for z in [0,1,s.sqrt(R(11,35))]:assert l(z)**2<R(7,50)**2
assert 3*(R(6,25)-R(2,27))**2>R(7,25)**2
assert s.expand(R(1,5)-g0.subs(h,2*j)-(1-j)*(5+26*j-15*j*j)/20)==0
assert s.expand(g0.subs(h,1+j*j)-(-3+2*j+3*j*j)/10)==0
U=m+n
a2=m*m*((w-d)**2+2*n)+n*n*((w+d)**2+2*m)
assert s.expand(a2-(U**2*(w*w+d*d)+2*m*n*(U-w*w-d*d)+2*w*d*(n*n-m*m)))==0
assert s.expand(8*(R(9,8)*(w*w+2*d*d)-(w*w+d*d)/2-2*w*d)-(5*w*w-16*w*d+14*d*d))==0
assert 5*14>8**2
for p in [R(3,8)*r*(1-r)**2,(1-r)**2*(2+7*r)/32]:
 assert all(p.subs(r,u)<=R(27,392) for u in [0,1]+s.solve(s.diff(p,r),r) if 0<=u<=1)
assert R(4,3)+R(270,392)+R(1,5)+R(6,25)<R(5,2)
base=2+2*j*j+(3-2*j-3*j*j)/10+R(6,25)+(1-j)**3/2+(1-j)**4/144
cert=[]
for a,b,g in [(0,R(63,100),R(270,392)),(R(63,100),R(49,50),5*(1-j)**2)]:
 P=s.Poly(s.cancel((R(399,100)-base-g).subs(j,(a+b*h)/(1+h))*(1+h)**4),h)
 row=[a,b]+list(reversed(P.all_coeffs()))
 assert len(row)==7 and min(row[2:])>0
 cert.append(row)
assert 2+R(16,25)+R(3,10)+R(6,25)+R(1,50)**3/2+R(1,50)**2/3+R(5,2500)<R(399,100)
with open('rational.csv','w') as fp:
 writer=csv.writer(fp,lineterminator='\n')
 writer.writerow('left right p0 p1 p2 p3 p4'.split());writer.writerows(cert)
print('Five scalar channels and two power identities agree')
print('Exterior-cube bound 27/392, exact quartic margins',*[min(p[2:]) for p in cert])
print('Guaranteed endpoints',R(1,8)-R(1,2**26),R(7,50)+R(2,5*2**35))
