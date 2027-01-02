# B4, B5, B6 for large sizes and powers. B drawn without putting back (k, rho, m) by logs of binomials, and the limit case (Poisson, the widest with that mean).
from math import lgamma,exp,log,e
def lc(n,r): return lgamma(n+1)-lgamma(r+1)-lgamma(n-r+1)
def hyp(k,rho,m):
    c=lc(k,m); return [(b,exp(lc(rho,b)+lc(k-rho,m-b)-c)) for b in range(max(0,m-k+rho),min(rho,m)+1)]
def poi(u):
    top=int(u+14*u**.5+40); return [(b,exp(-u+b*log(u)-lgamma(b+1))) for b in range(top)]
cases=[('poisson',u,poi(u)) for u in (1e-4,.01,.1,.5,1,2,5,10,20,40,80,160,400,1000,3000)]
for k,rho,m in ((50,25,25),(200,100,3),(200,3,100),(1000,900,500),(4000,2000,2000),(4000,40,3900),(4000,1,2000),(4000,4000,17)): cases.append(('without',m*rho/k,hyp(k,rho,m)))
for j in (1,2,4,8,16,-1,-2,-4,-8,-16):
    w=(-9,)
    for n,u,P in cases:
        for x in (1,2,3,7,20,100,1000,30000):
            X=x+u; a=u/X**2
            v=(sum(p*(((x+b)/X)**j) for b,p in P)-1)/a
            w=max(w,(v,n,round(u,4),x))
    print('power',j,': largest (E-1)/a = %.4g at'%w[0],w[1:])
f=min((sum(p*(1/x-1/(x+b)) for b,p in P)/(u/(x+u)**2),n,u,x) for n,u,P in cases for x in (1,2,3,7,20,100,1000)); g=min((sum(p*min(1,log((x+b)/x)) for b,p in P)/(u/(x+u)),n,u,x) for n,u,P in cases for x in (1,2,3,7,20,100,1000))
print('B5 least',f,' B6 least',g,' claimed 1/16 =',1/16)
print('least of (1 - e^-D)/D on 0..1:',1-1/e,' so the factor 2 may be',1/(1-1/e))
