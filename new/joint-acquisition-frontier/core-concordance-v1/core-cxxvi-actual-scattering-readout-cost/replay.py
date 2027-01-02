from fractions import Fraction as F
from math import log,log1p,ceil,exp,sqrt
def H(p):
 return -sum(float(x)*log(float(x)) for x in (p,1-p) if x)
def test(t,eps):
 t=F(t);T=4/(t+1/t)**2;q=T*T+(1-T)**2
 if q==1:return None
 thresh=4*eps*(1-eps)
 n=ceil(log(float(thresh))/log1p(float(q-1)))
 while q**n>thresh:n+=1
 while n>1 and q**(n-1)<=thresh:n-=1
 assert q**n<=thresh<q**(n-1)
 # Exact center state Bloch contrast for rational t.
 a=(t+1/t)/2;c=(t-1/t)/2;r=2*a*c/(a*a+c*c);p=(1+r)/2
 assert r*r==4*(1-T)/(2-T)**2
 Dnorm=exp(-H(p))-.5
 center3=(1-p**3+F(1,8))/2
 return T,q,n,Dnorm,center3
for t in [2,4,8,16,32,64,128,256]:
 T,q,n,d,e=test(t,F(1,10))
 print(t,'T',T,'N',n,'Dnorm',f'{d:.12g}','center3 err',float(e))
T,q,n,d,e=test(64,F(1,10));assert n==524 and q**524<=F(9,25)<q**523 and e<F(1,10)
print('t=64 exact 523 rejection and 524 acceptance; three center X readings sufficient')
