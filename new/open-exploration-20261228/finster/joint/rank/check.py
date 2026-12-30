"""Exact rank cutoff. Identities and two projective charts for one sextic."""
from pathlib import Path
import csv
from sympy import Poly, symbols, cancel, Rational as F
if not __debug__:
    raise SystemExit("requires assertions")
def zero(expr):
    assert cancel(expr)==0
r,u,v,h,X,Y,z,p,G,g,V,d,M,s,n = symbols('r u v h X Y z p G g V d M s n')
def variance(h,x,y):
    r=1+h
    return 4*r**2+(2*r**2+6*r+2)*x+(2*r**2-6*r+2)*y+(x-y)**2/4
def disc(h,x,y):return 8*(1+h)*(y-x)
def det(h,x,y):return ((h+2)**2-x)*(h*h-y)
A=[2+h+u,2+h-u,-h+v,-h-v]
T=sum(a*a for a in A)**2/16
W=sum(a**4 for a in A)/4-T
D=det(h,u*u,v*v)
zero(A[0]*A[1]*A[2]*A[3]-D)
zero(W-variance(h,u*u,v*v))
zero(T-W-D-disc(h,u*u,v*v))
K=V-d/2
zero(K*p*p+F(2,25)-p*(F(11,10)+F(2,5)*g)-
    ((2-20*p)*(1-5*(1+g)*p)/25+p/10+p*p*(K-4*(1+g))))
zero(K*p*p+F(4,25)-p*(F(8,5)+F(4,5)*g)-
    (F(4,5)*(1-5*(1+g)*p)*(F(1,5)-p)+p*p*(K-4*(1+g))))
zero(4*p*p-F(11,10)*p+F(2,25)-4*(p-F(11,80))**2-F(7,1600))
e=V-4*(1+g)
for j,lower in enumerate([F(2,25)*(V*(1+e)-4*d),F(4,25)*(V*e-2*d)]):
    t=[F(11,10)+F(2,5)*g,F(8,5)+F(4,5)*g][j]
    zero(K*F(16,25)+V*V*(j+1)*F(2,25)-F(4,5)*V*t-lower)
zero(2*(h+2)*h*(h*(h+2)-g)-(h+2)**2*Y-(h*(h+2)-g)**2-X*(h*h-Y)+g*g-det(h,X,Y))
b=(h-1)**2+1
L=4+8*h+F(3,2)*h*h
B=variance(h,X,Y)
r=1+h
zero(4*h*(B-4*(1+g))-8*r*b*Y-
    (4*h*((2*r*r+6*r+2)*X+(X-Y)**2/4)+8*(2*h*(h*(h+2)-g)-(h+2)*Y)))
P=2*(L*(1+2*(h+1)*h*b)-32*(h+1)*h*h)
rows=[]
for name,arg,factor in [('left',19*z/(16*(1+z)),16**6*(1+z)**6),('right',(19+z)/16,16**6)]:
    C=Poly(cancel(P.subs(h,arg)*factor),z).all_coeffs()[::-1]
    assert len(C)==7 and min(C)>0
    rows.append([name,*C])
with Path(__file__).with_name("sextic.csv").open("w") as f:
    csv.writer(f,lineterminator='\n').writerows(rows)
print("PASS trace, determinant, row identities and inward projection bound")
print("PASS two charts covering h >= 0 with 14 positive integer coefficients")
zero((1-G)*(F(11,10)+F(2,5)*G-F(2,25)*n)+G*(F(8,5)+F(4,5)*G-F(4,25)*n)
     -G*G/2-F(3,10)-F(2,25)*(1+G)*(10-n)-G*(1-G)/10)
U=F(7,50)
a=r*r+(X+Y)/2
c=4-2*(1-2*U)**2
loss=variance(h,X,Y)+U*disc(h,X,Y)-4*(1+g)-c*(a-1-g)
a1=(2*r*r+(6-8*U)*r+2-c/2)
a2=(2*r*r-(6-8*U)*r+2-c/2)
zero(loss-a1*X-a2*Y-(X-Y)**2/4-(4-c)*(r*r-1-g))
zero(a2+(4-c)*(r+1)/(2*h)-2*r/h*(h-(1-2*U))**2)
print("PASS summed row law and split penalty",c)

# The two one-sided cubic bounds and the exact Jensen remainder.
c,h,t=symbols('c h t')
q=t+t**2*(1-t)/2
zero(q-t*(2-t)*(1+t)/2)
zero(1-q-(1-t)*(1-t*t/2))
B=c-h*G
z=c-h*g
zero((1+g)/z-(1+G)/B-(c+h)*(g-G)/B**2-h*(c+h)*(g-G)**2/(B*B*z))
print("PASS cubic index bounds and exact determinant variance remainder")

u,M,G=symbols("u M G")
l0=u*(F(7,8)-M/2+G/2)
l1=u*(1-M+G)
zero((M-G)*l0+G*l1-M*G**2/2-M*(u-M**2/2)-
     (M-G)*(M*M-u*(M+F(1,4))+G*(M-u))/2)
print("PASS scaled row interpolation for every n >= 10")
