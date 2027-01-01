"""Power convolution and direct Pascal conversion of the eight minorant candidates."""
import sympy as s, json, sys, csv
import numpy as np
from math import comb
assert __debug__
x,y,m0,v,w=s.symbols('x y t v w')
m=2*m0-1
p=(1-x*x)*(1-y*y)
S=p*v*w
h=m+x*y
q=1-(x*x+y*y)/2
R=s.Rational
grams=[s.Matrix(a)/10**7 for a in json.load(open('grams.json'))]
assert len(grams)==6
def f(u,b):
 g=b*(1-u*u);a=2*u-1
 return s.Matrix([1,a,a*a,a**3,g,a*g])
cfs=[1,m,(4*m*m-1)/3,2*m**3-m,(16*m**4-12*m*m+1)/5,(32*m**5-32*m**3+6*m)/6]
penalty=R(1,125)+R(47,50)*x*x*y*y
for b,c in zip(grams,cfs):
 assert b==b.T and b.shape==(6,6)
 assert min(((-1)**i*a)for i,a in enumerate(b.charpoly().all_coeffs()))>0
 penalty+=c*(f(x,v).T*b*f(y,w))[0]
print('six symmetric positive definite matrices via alternating characteristic coefficients')
degrees=[4,4,5,1,1]
def asbern(p):
 A=np.zeros([a+1 for a in degrees],dtype=object)
 for idx,c in s.Poly(p,x,y,m0,v,w).terms():A[idx]=c
 for i,d in enumerate(degrees):
    mat=np.array([[R(comb(j,k),comb(d,k)) for k in range(d+1)]for j in range(d+1)],dtype=object)
    A=np.moveaxis(np.tensordot(mat,A,axes=(1,i)),0,i)
 return [int(s.floor(a*10**12))for a in A.flat]
A=[0,(h-q)*(3*q-h),(h+q)*(-3*q-h),h*h-2*q*q,(h*h-p)/2]
P=[R(43,50)*b+R(7,50)*h*h for b in A]+[R(7,50)*S,R(32,75)*h*h-R(43,150)*S,h*h-R(43,50)*(2*p-S)]
B=[a for z in P for a in asbern(z-penalty)]
assert len(B)==4800 and max(map(abs,B))<2**50
open(sys.argv[1],'w').write(' '.join(map(str,B))+'\n')
print('reconstructed',len(B),'Bernstein coefficients')
weights=[0,0,R(1,3),1,R(11,5),R(13,3)]
G=sum((a*b for a,b in zip(weights,grams)),s.zeros(6))
W=[]
for b in (0,1):
 z=f(x,b)
 ff=s.Poly((z.T*G*z)[0],x)
 for j in range(32):
    poly=s.Poly(sum(ff.nth(k)*(j+(1+j)*x)**k*(1+x)**(6-k)/32**k for k in range(7)),x)
    co=[poly.nth(i)/comb(6,i) for i in range(7)]
    assert max(co)<R(29,50)
    W.append([b,j,*co])
with open('weight.csv','w') as file:
 out=csv.writer(file,lineterminator='\n');out.writerow('b j p0 p1 p2 p3 p4 p5 p6'.split());out.writerows(W)
print('448 dispersion bounds, largest',max(max(r[2:])for r in W),'< 29/50')
