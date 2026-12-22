"""Exhaustive menu mass, field, rank, geometry and price checks. Standard Python."""
from fractions import Fraction as F
from math import sqrt
from itertools import product
import json
if not __debug__:
    raise RuntimeError("Assertions must be enabled.")

D,N,R=256,255,175927
a=F(R,N)
u=[(i+1)*a%1 for i in range(N)]
counts=[int((i+1)*a)-int(i*a) for i in range(N)]
assert set(counts)=={689,690} and sum(counts)==R

def shift(x):
    return (x<<1)^(0x11d if x&128 else 0)
exp=[1]
for _ in range(254):
    exp.append(shift(exp[-1]))
assert shift(exp[-1])==1 and set(exp)==set(range(1,D))
assert exp[:8]==[1<<i for i in range(8)]
log={v:i for i,v in enumerate(exp)}
def multiply(x,y):
    return exp[(log[x]+log[y])%N] if x and y else 0
assert all(multiply(x,y)==multiply(y,x) for x in range(D) for y in range(D))

def parity(a,b):
    return bin(a&b).count("1")%2

# The nonzero GF4 multiples form a binary 2-plane with zero removed.
planes=[[exp[i],exp[i+85],exp[i+170]] for i in range(85)]
assert sorted(sum(planes,[]))==list(range(1,256))
assert all(x^y^z==0 for x,y,z in planes)
affected=[0]*256
for line in planes:
    tested=[sum(parity(t,x) for x in line) for t in range(256)]
    assert tested.count(0)==64 and tested.count(2)==192
    for t,value in enumerate(tested):
        affected[t]+=value
assert affected==[0]+[128]*N
print("85 settings, 255 distinct errors. Each reader has 64 scalar and 192 vector masks.")
print("Each nonzero question anticommutes with exactly 128 of the 255 errors.")
best=F(0)
checks=0
data=[]
for j in range(2,9):
    m=2**j-1
    H=sorted(log[h] for h in range(1,m+1))
    assert H[:2]==[0,1] and len(H)==m
    cap=F(1,m)+(F(1,1378) if j<8 else F(0))
    weights=[F(0)]*N
    highest=F(0)
    lowest=F(1)
    offsets=[]
    for i in range(N):
        x=F(1,2)-sum(u[(i-h)%N] for h in H)/m if j<8 else F(0)
        offsets.append(float(x/counts[i]))
        assert abs(x)<F(1,2)
        mass=F(0)
        span={0}
        for h in range(j):
            v=exp[(i+h)%N]
            span|={w^v for w in span}
        assert span=={0}|{exp[(i+h)%N] for h in H}
        for h in H:
            t=(i+h)%N
            p=F(1,m)+x*((h==1)-(h==0))/counts[i]
            assert 0<p<=cap
            highest=max(highest,p)
            lowest=min(lowest,p)
            mass+=p
            weights[t]+=counts[i]*p
        assert mass==1
    assert all(w==a for w in weights)
    targets=[max(9,2*j),max(5,2*j),max(5,2*((j+1)//2))]
    for col,(G,c,r) in enumerate(zip(targets,[1,1,2],[9,5,5])):
        for g in range(r,G):
            ratio2=cap*(2**(c*(g//2))-1)*G*G/(g*g)
            assert ratio2<=F(982,1000)**2
            assert ratio2*F(103,100)*R**2 < (R-2)**2
            best=max(best,ratio2)
            checks+=1
        slots=(G//2,(G+1)//2)
        rate=1 if col==0 else 2
        left,right=[2**(v*rate) for v in slots]
        strong=(j if col<2 else 2*((j+1)//2))
        assert min(slots)>=(j if col<2 else strong//2)
        reserved=2**strong-1
        assert (left-1)*(right-1)>=N
        pairs=[(i,i) for i in range(1,reserved+1)]
        extras=product(range(1,left),range(1,right))
        for i in range(N-reserved):
            pair=next(extras)
            while pair[0]==pair[1] and pair[0]<=reserved:pair=next(extras)
            pairs.append(pair)
        assert len(pairs)==len(set(pairs))==255
    print(j, "m =",m, "cap",cap, "actual range",float(lowest),float(highest), "widths",targets)
    data.append(dict(j=j,m=m,cap=float(cap),low=float(lowest),high=float(highest),H=H,delta=offsets,widths=targets))
assert best<F(981411,10**6)**2
assert F(982,1000)**2*F(103,100)<F(997,1000)**2
assert F(997,1000)*R < R-2
assert F(R,10**13)<F(95000041198,10**11)-F(19,20)
print("All",checks,"smaller-width checks passed. Worst ratio",sqrt(best))
print("Each of 7 schedules has exact column sum",a,"on all 255 masks.")
# Interactive display data. All proofs above use rational arithmetic before rounding.
with open("Menus.json","w") as f:
    json.dump(dict(exp=exp,counts=counts,planes=planes,rows=data),f,separators=(",",":"))

