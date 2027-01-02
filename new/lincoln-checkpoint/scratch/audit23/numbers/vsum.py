# one pair: V = sum of all six ratios. exact check that the mean of V after a lot is at most (V + e)(1 + 2 C (a_x+a_y+a_z)), with C = 2, on small reachable records
from math import comb
from itertools import product
import random
rng=random.Random(3); worst=-9; n=0
def V(x,y,z): return x/y+y/x+x/z+z/x+y/z+z/y
for _ in range(4000):
    s=[rng.randrange(1,5),rng.randrange(1,5),rng.randrange(0,3)]; q=s[:]
    for _ in range(rng.randrange(1,40)):
        R=[2*q[1]*q[2]+s[0]-q[0],2*q[0]*q[2]+s[1]-q[1],2*q[0]*q[1]+s[2]-q[2]]; k=sum(R)
        u=rng.randrange(k); i=0 if u<R[0] else 1 if u<R[0]+R[1] else 2; q[i]+=1
    if min(q)==0: continue
    R=[2*q[1]*q[2]+s[0]-q[0],2*q[0]*q[2]+s[1]-q[1],2*q[0]*q[1]+s[2]-q[2]]; k=sum(R)
    m=rng.randrange(1,min(k,25)+1); th=m/k; E=0; den=comb(k,m)
    for a in range(min(m,R[0])+1):
        for b in range(min(m-a,R[1])+1):
            c=m-a-b
            if c<=R[2]: E+=comb(R[0],a)*comb(R[1],b)*comb(R[2],c)/den*V(q[0]+a,q[1]+b,q[2]+c)
    x,y,z=q; D=[(1-th)*x+2*th*y*z,(1-th)*y+2*th*x*z,(1-th)*z+2*th*x*y]
    e=sum(th*s[i]/D[j] for i in range(3) for j in range(3) if i!=j); a=sum(th*R[i]/(q[i]+th*R[i])**2 for i in range(3))
    worst=max(worst,E/((V(*q)+e)*(1+4*a))); n+=1
print(n,'records: largest mean of V after / bound:',worst)
