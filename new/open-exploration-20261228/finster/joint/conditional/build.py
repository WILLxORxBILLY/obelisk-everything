"""Bernstein lower bound for the symmetrized three-radius loss."""
if not __debug__:raise SystemExit("enable assertions")
import sympy as S
from itertools import permutations
from math import comb
Q=S.Rational
I,J,K=S.symbols('I J K')
def pair(X,Y):
 i,j=X/5,Y/5
 h=(i-j)**2;l=(i+j)/2
 g=Q(1,5)*(1+i*j)-Q(27,100)*(i+j)
 p=(1-5*l*l)/(10*(1+3*l))
 a=l+Q(27,1000)*h
 N=Q(1,5)+l*l-(1-l)*p+Q(23,1000)*h
 return a,p,a+p,N,g-2*p+Q(3,100)*h
def gap(i,j,k):
 l,x,M,N,g=pair(i,j)
 a,y,P,H,u=pair(i,k)
 b,z,U,V,w=pair(j,k)
 return (1-5*x)*(1-5*y)/25-b*M*P-N*y-Q(2,3)*g
h=sum(gap(*t) for t in permutations([I,J,K]))/6
def coeff(h):
 n,d=S.together(h).as_numer_denom()
 p=S.Poly(n,I,J,K)
 assert p.degree_list()==(6,6,6) and S.expand(d-281250000000000*(3*I+3*J+10)*(3*I+3*K+10)*(3*J+3*K+10))==0
 import numpy as np
 a,b,c=p.degree_list()
 r=np.zeros((a+1,b+1,c+1),dtype=object)
 for w,t in p.terms():r[w]=t
 for i,m in enumerate([a,b,c]):
    H=np.array([[Q(comb(k,j),comb(m,j)) for j in range(m+1)] for k in range(m+1)],dtype=object)
    r=np.moveaxis(np.tensordot(H,r,(1,i)),0,i)
 assert r.min()==0 and (r==0).sum()==5
 return r
r=coeff(h-Q(1,100)*sum((i-j)**2 for i,j in [(I,J),(J,K),(K,I)])/75-Q(1,1000)*sum(i*i*(1-i) for i in [I,J,K])/3)


import csv
with open('radius.csv','w') as f:
    w=csv.writer(f,lineterminator='\n')
    w.writerow(['I','J','K','numerator_bernstein'])
    for i in range(7):
        for j in range(7):
            for k in range(7):
                w.writerow([i,j,k,r[i,j,k]])
print("PASS cleared radial degree (6,6,6), 338 positive and 5 zero Bernstein coefficients")
l,t=S.symbols('l t')
v=(1+l)/(1+5*l)
p=(1-5*l*l)/(10*(1+3*l))
def positive(label,expr):
    n,d=S.cancel(S.cancel(expr).subs(l,t/(5*(1+t)))).as_numer_denom()
    if d.subs(t,0)<0:n,d=-n,-d
    assert min(S.Poly(n,t).all_coeffs())>=0 and min(S.Poly(d,t).all_coeffs())>=0 and d.subs(t,0)>0,label
    print("PASS",label)
positive('p slope',p.diff(l)+Q(3,10))
positive('p decreases',-p.diff(l))
positive('gap upper',Q(5,8)-2*(l+v)/(1+v)**2)
positive('angular w',Q(997,500)*(l+1+2*v)/(1+v)**2-1-Q(9,20))
positive('angular z high',Q(21,20)-2*(1+(2*v-l)/3)/(1+v)**2)
positive('angular z middle',Q(3,4)-2*(Q(3,5)+(2*v-l)/3)/(1+v)**2)
for b in (Q(497,500),1):
    c=(1+b)/(1+v)**2
    assert S.cancel(c*((2*v-l)/5-v*v*l)-(1+b)*p)==0
    positive('low angular determinant '+str(b),4*c*(v+l)**2*(2*c+Q(13,20))-(8*c*(v+l)/3+Q(6,25)+13*l/20)**2)
x=p/(1-l)
y=(1+5*l)**3/(10*(1+3*l)*(1+2*l+5*l*l))
positive('exchangeable four',1-x-3*y)
positive('matched Gram',1-v-2*l)
print("PASS exact fourth-order control and scalar bounds")
