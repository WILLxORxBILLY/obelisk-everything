from fractions import Fraction as Fr
import math
def walk(a,pD,pX,d):
    # returns landing distribution over k=0..d (k = # down steps), MediumWalk convention
    u={1:(pD,0),0:(0,pX)}
    for _ in range(d-1):
        v={}
        for k in range(0,d+1):
            dn = 0 if k==0 else (1-a)*u.get(k-1,(0,0))[0]+a*u.get(k-1,(0,0))[1]
            ac = (1-a)*u.get(k,(0,0))[1]+a*u.get(k,(0,0))[0]
            v[k]=(dn,ac)
        u=v
    return [sum(u.get(k,(0,0))) for k in range(d+1)]
# uniform question
for d in [2,3,4,5]:
    # find a making P(k=0)=1/(d+1): 0.5(1-a)^(d-1)=1/(d+1)
    a=1-(2/(d+1))**(1/(d-1))
    print(d,round(a,4),[round(x,4) for x in walk(a,.5,.5,d)])
def lattice(n,a,pD,pX):
    arr=[0.0]*(n+1)
    for i in range(n+1):
        for j in range(n+1):
            d=i+j-n
            if d<1: continue
            w=walk(a,pD,pX,d)
            for k in range(d+1):
                arr[n-j+k]+=w[k]
    return arr
for n,a in [(10,0.0),(10,0.3)]:
    L=lattice(n,a,.5,.5); print(n,a,[round(x,3) for x in L], sum(L), n*(n+1)/2)
    print(" A formula", .5*(1-(1-a)**n)/a if a>0 else .5*n)
for n in [20,60,120]:
    a=0.3; L=lattice(n,a,.5,.5); scale=n  # density per unit radius ~ L[k]/ (n^2) * n
    print(n,[round(L[int(f*n)]/n,3) for f in (0,0.1,0.25,0.5,0.75,0.9,1.0)])
print("tent",[2*min(f,1-f) for f in (0,0.1,0.25,0.5,0.75,0.9,1.0)])
