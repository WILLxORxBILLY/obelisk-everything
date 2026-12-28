# Agent-written, 2026-12-24. Checks for step 30 of DERIVATION.md. Own code, no libraries, about one second.
import random
from fractions import Fraction as F
random.seed(12); R=random.randint
mul=lambda m,k:((m[0]*k[0]+m[1]*k[2],m[0]*k[1]+m[1]*k[3],m[2]*k[0]+m[3]*k[2],m[2]*k[1]+m[3]*k[3]))
el=lambda x,z,e:(z,x-e,x+e,-z)
on=lambda m,w:(m[0]*w[0]+m[1]*w[1],m[2]*w[0]+m[3]*w[1])
br=lambda p,q:p[0]*q[1]-p[1]*q[0]
# count the ports of every small element by looking for kept directions, and compare with its field number
def root(n):
    if n<0: return None
    r=int(n**.5)
    while r*r<n: r+=1
    while r*r>n: r-=1
    return r if r*r==n else None
seen={1:set(),0:set(),-1:set()}
for x in range(-6,7):
    for z in range(-6,7):
        for e in range(-6,7):
            if (x,z,e)==(0,0,0): continue
            m=el(x,z,e); s=x*x+z*z-e*e; r=root(s)
            if s>0 and r is None: continue                    # its ports are not whole numbers
            P={(u,v) for u in range(0,40) for v in range(-40,41) if (u>0 or v==1) and __import__('math').gcd(u,abs(v))==1 and br((u,v),on(m,(u,v)))==0}
            seen[(s>0)-(s<0)].add(len(P))
print('ports: exterior',seen[1],'| boundary',seen[0],'| interior',seen[-1])
# two questions with whole-number ports: field of the meeting against how the ports lie
ok=True
for _ in range(4000):
    p,q,r,s=[(R(-4,4),R(-4,4)) for _ in range(4)]
    if not br(p,q) or not br(r,s): continue
    Q=lambda p,q:(-(p[0]*q[1]+p[1]*q[0]),2*p[0]*q[0],-2*p[1]*q[1],p[0]*q[1]+p[1]*q[0])
    a,b=Q(p,q),Q(r,s); K=tuple(i-j for i,j in zip(mul(a,b),mul(b,a))); f=mul(K,K)[0]
    share=any(br(i,j)==0 for i in(p,q) for j in(r,s)); ok&=(f==0)==share
print('meeting is on the boundary exactly when a port is shared:',ok)
# step 18 against the record's cells: h=1-d, r^2=d^2+U ; a cell is 0<=h<1, 1-h<=r<=1 ; never interior (r<1-h)
ok=True; edge=True
for _ in range(4000):
    fb=[(R(0,5),R(0,5)) for _ in range(R(1,5))]; fb=[t for t in fb if sum(t)]
    if not fb: continue
    N=sum(map(sum,fb)); d=abs(F(sum(a-b for a,b in fb),N)); U=sum(F(4*a*b,(a+b)*N) for a,b in fb); r2=d*d+U
    if d==0: continue
    ok&= d*d<=r2<=1; edge&=(r2==d*d)==all(a*b==0 for a,b in fb)
print('every record with a lean is a cell of the exterior field or on the boundary, never interior:',ok,'| on the boundary exactly when it forces the answer everywhere:',edge)
