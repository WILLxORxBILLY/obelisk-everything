# Agent-written, 2026-12-24. Checks for steps 14 to 20 of DERIVATION.md. Own code, no libraries, about one second.
import random,math
from fractions import Fraction as F
random.seed(3)
ok=ok2=ok3=True
for _ in range(3000):
    k=random.randint(1,5); fb=[]
    while len(fb)<k:
        a,b=random.randint(0,6),random.randint(0,6)
        if a+b: fb.append((a,b))
    if random.random()<.2: fb=[(a+b,0) for a,b in fb]
    if random.random()<.2: a,b=fb[0]; fb=[(a*c,b*c) for c in range(1,k+1)]
    N=sum(a+b for a,b in fb); d=abs(F(sum(a-b for a,b in fb),N))
    U=sum(F(4*a*b,(a+b)*N) for a,b in fb); r2=d*d+U; h=1-d
    ok&= d*d<=r2<=1
    ok2&= (r2==(1-h)**2)==all(a*b==0 for a,b in fb)
    ok3&= (r2==1)==(len({F(a,a+b) for a,b in fb})==1)
print("record: r between 1-h and 1",ok,"| on the cone exactly when forced everywhere",ok2,"| on the cylinder exactly when the record tells nothing",ok3)
# entropy given the record is 1 bit exactly at d=0,r=1 ; arrangements
H=lambda p:0 if p in(0,1) else -p*math.log2(p)-(1-p)*math.log2(1-p)
print("arrangements: one exactly when forced, most when balanced, up to 199 cases",all((max(math.comb(N,m) for m in range(N+1))==math.comb(N,N//2)) and [m for m in range(N+1) if math.comb(N,m)==1]==[0,N] for N in range(1,200)))
# hyperbolic: distance = half log odds ; evidence adds ; right angles: cosh c = cosh a cosh b
g=lambda s,t:s[0]*t[0]-s[1]*t[1]-s[2]*t[2]
def dist(s,t): return math.acosh(max(1,g(s,t)/math.sqrt(g(s,s)*g(t,t))))
e=0
for _ in range(2000):
    a,b=random.uniform(-.95,.95),random.uniform(-.95,.95); o=(1,0,0)
    A,B=(1,a,0),(1,0,b)
    e=max(e,abs(dist(o,A)-abs(.5*math.log((1+a)/(1-a)))),abs(math.cosh(dist(A,B))-math.cosh(dist(o,A))*math.cosh(dist(o,B))))
    # turn + push keep distance
    p,q,u,v=[random.uniform(.2,2) for _ in range(4)]
    def T(s): t,x,z=s; t,x,z=(p*p+q*q)*t,(p*p-q*q)*x+2*p*q*z,(p*p-q*q)*z-2*p*q*x; return ((u*u+v*v)*t+(u*u-v*v)*z,2*u*v*x,(u*u-v*v)*t+(u*u+v*v)*z)
    e=max(e,abs(dist(T(A),T(B))-dist(A,B)))
print("distance: half log odds from the centre, kept by turns and pushes, cosh c = cosh a cosh b at right angles; largest error",e)
