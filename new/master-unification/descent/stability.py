"""Select actors on exact real rays. Signs of basis representatives disappear in the squared predictions."""
import json
from pathlib import Path
from itertools import combinations as P
from fractions import Fraction as F
from math import sqrt
assert __debug__
def read(k):return json.loads(Path(k).read_text())
Y=read('data/bank.json')['Y']
L,R=read('data/orbit.json')['base']
pairs=read('relative/witness.json')['pairs']
def b(x,y):return (Y[x]&Y[y]).bit_count()%2
def v(x):return [sum(b(x,p[i])<<j for j,p in enumerate(pairs)) for i in [0,1]]
for H in (L,R):
    counts=[sum(b(x,y) for y in H) for x in H+[i^j for i,j in P(H,2)]]
    assert sorted(counts)==[2]*10+[4]*5
print('both Clifford gaps 8')
def action(x,u):
    p,c=v(x)
    return [(-1)**((i&c).bit_count())*u[i^p] for i in range(16)]
def norm(u):return sum(x*x for x in u)
def square(x,u):return F(sum(a*c for a,c in zip(u,action(x,u)))**2,norm(u)**2)
for j,u in enumerate(([1]+[0]*15,[int(i in (0,1,2,4,8,15)) for i in range(16)],
                       list(range(-7,9)),[3,7,-2,12]+[0]*12)):
    first={x^y:square(x^y,u) for x in L+[0] for y in R+[0]}
    t=sum(first[x] for x in L)
    options=[]
    for H,K in [(L,R),(R,L)]:
        for x,y in P(H,2):
            for z in K:
                a=x^y^z
                predict=t-first[x]-first[y]+first[x^z]+first[y^z]
                pulse=[l+r for l,r in zip(u,action(a,u))]
                assert norm(pulse)==2*norm(u)
                assert predict==sum(square(w,pulse) for w in L)==sum(square(w,pulse) for w in R)
                options.append((predict,a))
    assert sum(t0 for t0,a in options)==4*(7*t+10)
    assert min(options)[0]<=F(17,25)
    print('ray',j,'before',t,'best',*min(options))
for eps in (.00001,.0001,.001):
    alpha=(1-sqrt(17)/5-2*sqrt(5)*eps)/2
    delta=sqrt(12)*eps/alpha
    d=5*sqrt(2)*delta/2
    h=(sqrt(2)*delta+d)/2
    u=delta+sqrt(2)*h+d
    print('epsilon',eps,'trace bound',round(min(1,(h+2*sqrt(2.5)*u+d)/2),7))
