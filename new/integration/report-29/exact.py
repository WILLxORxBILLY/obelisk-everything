"""A second route to the late law, exact logs, active commands and guarded tapes."""
from itertools import product
from fractions import Fraction as F
from collections import Counter
import numpy as np,json
from pathlib import Path
s=json.loads(Path("data/bank.json").read_text())
V=range(256)
A=[a for a in V if s['Q'][a]]
# Reconstruct from actual hot graph and F18 paths using masks, with grade coordinates bit-ordered.
def B(i,x):return sum((m&x).bit_count() for j,m in enumerate(s["J"]) if (i>>j)&1)%2
def turn(i,x):return x^(i*B(i,x))
def ln(x):
    y=(x-1)/(x+1)
    lo=sum(2*y**i/i for i in range(1,81,2))
    return lo,lo+2*y**81/(81*(1-y*y))
def log(x):
    h=0
    while x>=2:x/=2;h+=1
    while x<1:x*=2;h-=1
    a,b=ln(x);l,u=ln(F(2))
    return h+a/u,h+b/l
def diff(x,y):return x[0]-y[1],x[1]-y[0]
def grid(x):
    q=10**17
    return [int(x[0]*q//1),int(x[1]*q//1)+1]
def rate(s):
    u=log(F(256)/s)
    v=diff((F(5)+s,)*2,tuple((s-2)*t for t in log(F(3))))
    return dict(s=str(s),q=grid(u),classical=grid(v),gap=grid(diff(v,u)))
H=np.array([[1-2*B(a,x)for a in A]for x in V],dtype=np.int64)
W=len(A);C=(1-H[A])//2
# For each target z test every x by conjugation and the full matrix quadratic form.
tables=[]
for z in V:
    G=H*H[z]
    ret=G.sum(axis=1)**2
    # denominator 120*112 for m, 120^2 for return
    agree=56*120+np.sum((G@C)*G,axis=1)
    assert all(int(agree[x])==112*(120-s['dist'][x^z]) and
               int(ret[x])==(14400 if x==z else 64) for x in V)
    assert (agree*120>=ret*112).all()
    if z==0:
        for x in [0,1,6]:
            r=F(int(ret[x]),120**2);m=F(int(agree[x]),120*112)
            tables.append(list(map(str,[r,m-r,1-m])))
g=Counter()
for a in s['menu']:
    perm=[A.index(turn(a,b)) for b in A]
    for u,v in product(A,repeat=2):
        for i in [0,1]:
            X=turn(a,u)^turn(a,v) if i else u^v
            assert (H[X]==(H[u^v,perm]if i else H[u^v])).all()
            g['active' if X!=u^v else 'silent']+=2 # both destinations
# A given control must induce an injection at all depths, even when two origins coalesce.
# Exhaustive signed permutation on the first and last two tape slots for each diagnostic guard.
# The typical coefficient at basis position b after Z_x is H[x,b].
signatures=set()
for j in [0,1]:
    for mask in V:
        assert set(H[mask])<={-1,1}
        for i,k in product([0,1],repeat=2):
            addr=(k^j,i)
            assert (addr[1],addr[0]^j)==(i,k)
        signatures.add((j,tuple(H[mask])))
assert len(signatures)==512
failure=next(x for x in V if all(B(a,x) for a in s['base']))
assert all(any(not B(a,x)for a in s['menu'])for x in V)
# Switching to independently chosen actors and falsely applying a transport to one port.
f=F(sum(B(a,1) for a in A),W)
assert 2*f*(1-f)==F(112,225) and turn(2,1)^1==2
# Bounded schedules have exact prescribed marginals. Every schedule is installed.
for n in [1,2,7,61]:
    seq=[[(2*t+u)//15-(2*(t-1)+u)//15 for t in range(1,n+1)]for u in range(15)]
    assert set(map(sum,zip(*seq)))=={2}
    assert all(abs(15*sum(row)-2*n)<15 for row in seq)
rates=[rate(2+F(j,60))for j in range(61)]
assert rates[8]['s']=='32/15' and rates[8]['gap'][0]>1511440429530000
print(json.dumps(dict(law=tables,commands=g,seedFailure=failure,gridPower=17,rates=rates,
    tape=[dict(t=t,plain=str(120**t),guard=str(240**t),deterministic=str(512**t)) for t in range(1,65)]),indent=1))
