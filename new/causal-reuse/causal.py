"""End-to-end artificial phase expansion with the signed endpoint conventions of 27."""
import sys, os
from itertools import product
sys.path.insert(0,os.environ['SRC'])
from physical import ket, add, phase, proj, apply, mul, turn, Counter
def cat(i):
    return add(ket(0),phase(ket(15),2*i))
def B(i,j):
    return mul((1<<i,3),(1<<j,0))
def act(M,v):
    return add(apply(M,v))
def recycle(g,t):
    # Check both report sectors and both inserted phases. The frame is
    # conditional on the report. Each turn carries an omitted sqrt(2).
    v=cat(g)
    for r in (0,1):
        out=add(*(proj(proj(v,0,2,h),4,6,h^r) for h in (0,1)))
        assert out==(add(v,v,v,v) if r==1-g else Counter())
    if t:v=act(B(0,2),v)
    v=turn(turn(v,1,2,0),5,6,1-g)
    if g:v=act(B(0,1),v)
    assert v==add(cat(t),cat(t))
for g,t in product(range(2),repeat=2):recycle(g,t)

# Swapping adjacent labels j-1,j moves old j left with no sign.
order=[0,9,2,11,4,13,6,15,1,8,3,10,5,12,7,14,16,17]
def route(v):
    q=list(range(len(order)))
    turns=0
    for i,k in enumerate(order):
        j=q.index(k)
        while j>i:
            q[j-1],q[j]=q[j],q[j-1]
            v=turn(v,j-1,j,0)
            j-=1
            turns+=1
    assert q==order and turns==44
    v=act((sum(1<<(2*i) for i in [1,3,4,6]),0),v)
    # exp(+pi gamma16 gamma17 /4) gives relative -i at occupation one.
    return turn(v,16,17,0)

def link(a,b,t,tags):
    v=add(*(phase(ket(15*x+240*y),2*(a*x+b*y)) for x,y in product(range(2),repeat=2)))
    for j in range(3):v=proj(v,2*j+1,8+2*j,tags>>j&1)
    # Normalize the three measured signs by input stabilizers.
    for j in range(3):
        if tags>>j&1:v=act(mul(B(2*j,2*j+1),B(6,7)),v)
    g=mul(B(7,16),B(17,14))
    assert g==mul(B(7,14),B(16,17))
    assert act(g,v)==phase(v,2*(a^b))
    v=add(v,act(g,v))
    if t:v=act(B(7,16),v)
    v=route(v)
    w=add(ket(384*t),phase(ket(384*t+15),2*a))
    # Four doubled projections, two unnormalised cats and 45 cleared turns.
    # One common factor for every admitted column.
    target=Counter({(x,p):n*(1<<25) for (x,_),n in w.items() for p in (0,1)})
    assert v==(target if a==b else Counter())
for a,b,t in product(range(2),repeat=3):
    for tags in range(8):link(a,b,t,tags)
print('two raw sign replacements, split and routed link verified')

# Verify the complete 12-bit phase table independently of the target formula.
def replay(x):
    t=[x>>i&1 for i in range(12)]
    # Return tags for dummy Bell slots.
    if t[11] or t[7] or t[5] or t[0]:return
    s=t[10]^t[8]
    if (1^s)!=0:return
    if (1^t[6])!=1:return
    a=t[9]^t[3]
    b=t[4]^t[2]
    if a!=b:return
    return a,t[1],(-1)**(t[8]^t[3]^t[2])
def char(x,y):return (x&y).bit_count()%2
S=[20*u^520*v^1280*w for w,v,u in product(range(2),repeat=3)]
want={1024^528*i^2*j^s:(i,j,(-1)**k.bit_count()) for i,j in product(range(2),repeat=2)
      for k,s in enumerate(S)}
got={x:replay(x)for x in range(4096) if replay(x)}
assert got==want and len(got)==32
assert all(char(x,e)==char(1024,e)for e in [1408,96,540] for x in got)
sampled=[x for x in got if not x&~(1024|512|64|16|2)]
assert sampled==[1024,1026,1552,1554]
assert any(a and s!=(-1)**((x>>3&1)^(x>>2&1)) for x,(a,j,s) in got.items())
print('4096 phase columns, 32 live, projected posterior',sampled,'missing complement rejected')

# Evaluate the actual time-ordered circuit on the transposed witness.
from fractions import Fraction
import numpy as np
I=np.eye(2,dtype=np.int64)
Z=np.zeros_like(I)
R=np.array([[0,-1],[1,0]],dtype=np.int64)
M=[(I,Z),(I,Z),(R,Z),(np.diag([1,0]),np.diag([0,1]))]
K=np.zeros((2,2,2,2,2),dtype=np.int64)
for x,(i,j,h) in got.items():
    a,b=I,Z
    for k in range(11,-1,-1):
        r=(1948>>k)&1
        s=(-1)**(x>>k&1)
        c,d=(u+s*v for u,v in zip(M[2*r],M[2*r+1]))
        a,b=c@a-d@b,c@b+d@a
    K[i,j]+=h*np.stack((a,b))
assert not K[1].any() and not K[0,1].any()
p=Fraction(int(np.sum(K*K)),2*32*4096**2)
assert p==Fraction(1,256)
print('1948, fixed Bell and link record',p,'eight links total',p*8)
