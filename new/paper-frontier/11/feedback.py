"""Proof of a strict advantage from feedback, including randomized open-loop lists."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from market import *
M=numerators(6,9)
D,T=menu(M,2,0,1)
U={j:T[j] for j in [(3,2),(3,3)]}
a,b=U[3,2]
for j,(x,y) in T.items():
    if j in U:continue
    assert x>y and x*b<=y*a and (D-y)*(D-a)<=(D-x)*(D-b)
def one(H,key,d):
    p,q=U[key]
    return hull(minkowski([(a*p,b*q)for a,b in H],[(a*(D-p),b*(D-q))for a,b in H]))
# All distributions of a fixed multiset depend only on the exposure counts.
L=[[(0,1),(1,0)]]
H=L[0]
layers=[H]
for n in range(1,51):
    L=[one(u,(3,2),n)for u in L]+[one(L[-1],(3,3),n)]
    H=extend(H,D,U,D**(n-1))
    layers.append(H)
    f=risk(hull([z for h in L for z in h]),D**n)
    g=risk(H,D**n)
    if f==g:continue
    assert g<f;break
else:raise AssertionError
# Backtrack only the optimal adjacent vertices. Index zero and one mean terminal guesses.
nodes=[0,1]
memo={}
def plan(n,pt):
    if pt==(0,D**n):return 0
    if pt==(D**n,0):return 1
    if (n,pt) in memo:return memo[n,pt]
    x,y=pt
    for j,(a,b)in U.items():
        tail=layers[n-1]
        no={((D-a)*c,(D-b)*d):(c,d)for c,d in tail}
        for c,d in tail:
            key=x-a*c,y-b*d
            if key in no:
                i,l=no[key]
                if c>i or d<l:continue
                left=plan(n-1,(c,d));right=plan(n-1,(i,l))
                index=len(nodes)
                nodes.append([j[1],left,right])
                memo[n,pt]=index
                return index
    raise AssertionError
i=next(i for i,(x,y)in enumerate(H)if x>=y)
x,y=H[i-1];v,w=H[i]
mix=F(v-w,v-w+y-x)
ids=[plan(n,H[i-1]),plan(n,H[i])]
def replay(i):
    if i<=1:return i,1-i
    k,l,r=nodes[i];a,b=U[3,k]
    return tuple(F(t*c+(D-t)*d,D)for t,c,d in zip([a,b],replay(l),replay(r)))
assert all(mix*c+(1-mix)*d==g for c,d in zip(*map(replay,ids)))
E,taps=menu(M,2,0,0)
P=[(0,1),(1,0)]
for h in range(n):P=extend(P,E,{(2,3):taps[2,3]},E**h)
easy=risk(P,E**n)
assert easy<g<f and n==44
# Even quota counterexample. Favor bit zero slightly at the second bank.
p=F(3,100)
front=majority(3,p)
d=F(3,1000)
bias=(1-p)*d/(2*p*(1-p))
assert 0<bias<F(1,2)
# inverse-weight mixture equalizes the two paid successes
a,b=(1-z for z in replay(ids[0]))
c,h=(1-z for z in replay(ids[1]))
m=((1-d)*h-(1+d)*c)/((1+d)*(a-c)-(1-d)*(b-h))
assert 0<m<1
value=(1+d)*(m*a+(1-m)*c)
assert value==(1-d)*(m*b+(1-m)*h)
assert (1-d)*(1-easy)>value>1-risk(H,D**n)
example=dict(p=float(p),tie=float(F(1,2)+bias),weight=float(m),separate=float(front*(1-p)*(1-risk(H,D**n))),joint=float(front*(1-p)*value))
print(json.dumps(dict(n=n,tieTest=example,even=float(easy),adaptive=str(g),open_loop=str(f),errors=[float(g),float(f)],nodes=nodes,roots=ids,first=str(mix)),indent=1))
