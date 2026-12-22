import math, random
from fractions import Fraction as F
def H(x): return (0 if x in (0,1) else -x*math.log(x)-(1-x)*math.log(1-x))
def dbl(f,X,Y,n=800):
    s=0.0; dx=X/n; dy=Y/n
    for i in range(n):
        a=(i+.5)*dx
        for j in range(n):
            b=(j+.5)*dy; s+=f(a,b)
    return s*dx*dy
for rho in [0.1,0.3,0.5,0.7,0.9]:
    print("smear",rho,dbl(lambda a,b:1/(a+b),1-rho,rho),H(rho))
n=200000; print("int H",sum(H((i+.5)/n) for i in range(n))/n)
def G(rho): X=1-rho;Y=rho; return (Y**2*math.log(Y)-X**2*math.log(X))/2+X*Y/2
for rho in [0.01,0.1,0.5,0.9,0.99]:
    v=dbl(lambda a,b:(rho+a)/(a+b),1-rho,rho,600)
    print("3D smear/angle",rho,v,rho*H(rho)+G(rho),"v/rho",v/rho)
print("3D tot",sum(((i+.5)/n)*H((i+.5)/n)+G((i+.5)/n) for i in range(n))/n)
# Monte Carlo pushforwards
random.seed(1); N=600000; B=10
hd=[0]*B;hx=[0]*B;hs=[0]*B;hm=[0]*B
for _ in range(N):
    r=random.random();h=random.random()
    if r+h<1: continue
    hd[min(int(r*B),B-1)]+=1; hx[min(int((1-h)*B),B-1)]+=1
    l=(1-h)+random.random()*(r+h-1); hs[min(int(l*B),B-1)]+=1
    m=(r+1-h)/2; hm[min(int(m*B),B-1)]+=1
c=[(k+.5)/B for k in range(B)]
for name,hh,ref in [("down",hd,c),("across",hx,[1-x for x in c]),("smear",hs,[H(x) for x in c]),("mid",hm,[2*min(x,1-x) for x in c])]:
    print(name,[round(v/N*B,3) for v in hh]); print("  ref",[round(x,3) for x in ref])
