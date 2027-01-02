# how sharp is 26 M^2 / s? One pair. From the most uneven records (N of x, about sqrt N of y and of x+y) and from even ones: chance that one given ready thing is EVER made, along runs drawn by counts.
import random, math
def ever(p,q,r,mult,rng):
    a=1.0; n0=p+q+r; N=n0; miss=1.0; P,Q,R=p,q,r
    while N<mult*n0:
        rx=2*q*r+1-p; ry=2*p*r+1-q; rz=2*p*q-r; k=rx+ry+rz
        miss*=1-1/k; u=rng.random()*k
        if u<rx: p+=1
        elif u<rx+ry: q+=1
        else: r+=1
        N+=1
    return 1-miss, 1.5/N
rng=random.Random(2)
for N in (400,3000,20000,173056):
    s=math.isqrt(N); q=int(1.05*s)+1
    x=[ever(N-2*q,q,q,12 if N>1e5 else 60,rng) for _ in range(3)]; y=ever(N//3,N//3,N//3,8 if N>1e5 else 60,rng)
    print(N,'uneven: about %.2e'%(sum(a+b for a,b in x)/3),' even: about %.2e'%(sum(y)),' 1.5/N = %.2e'%(1.5/N),' bound 416/s =',round(416/s,2),' acts needed for the bound to say anything: 173056')
