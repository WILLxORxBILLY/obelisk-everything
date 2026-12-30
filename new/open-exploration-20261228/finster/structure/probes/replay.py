"""Stand-alone exact reconstruction by sampling bicubics at unisolvent nodes."""
from csv import DictReader
from fractions import Fraction as Q
from functools import cache
from itertools import product
from math import prod

import sys
if not __debug__: raise RuntimeError('Run without -O')
assert sys.argv[1:] in ([], ['--neighbor'])
neighbor = bool(sys.argv[1:])
q=Q(5,36) if neighbor else Q(7,50)
A=Q(15,16) if neighbor else Q(47,50)
assert A==Q(5,8)+Q(9,4)*q
reserve=Q(1,10000) if neighbor else Q(1,1000)
def contact(j):
    return j in (3,4,5) or (not neighbor and j in (0,1,2))

W=[tuple(s*int(i==j) for j in range(5)) for i in range(5) for s in (1,-1)]
D=[v for v in product((-1,1),repeat=5) if prod(v)==1]
assert len(D)==16
dot=lambda a,b:sum(x*y for x,y in zip(a,b))
for block in (W,D):
    costs=[]
    for a,b in product(block,repeat=2):
        r=Q(2) if block==W else Q(5,2)
        inner=dot(a,b)*r/dot(a,a)
        g=max((1+inner)**2-(r-1)**2,Q(0))
        assert (g!=0)==(a==b)
        costs.append((4*g,16*((r-1)**2+g)))
    S,T=[sum(row)/len(costs) for row in zip(*costs)]
    print('S T',S/256,T/256)
    assert S+T*Q(7,172)==Q(188,43)
assert Q(4,1)*(Q(5,124) if neighbor else Q(7,172))==q/(1-q)
assert 4*Q(5,8)-Q(82,100)**2-Q(135,100)**2==Q(51,10000)

# One pair realizing each relation
pairs={}
for L,R,base in [(W,W,0),(D,D,3),(W,D,6)]:
    for s,t in product(L,R):
        k=base+({1:0,-1:1,0:2} if base==0 else
                {5:0,1:1,-3:2} if base==3 else {1:0,-1:1})[dot(s,t)]
        pairs[k]=(s,t)

@cache
def radial(u,z):
    r=z-1
    if u in D:
        return (Q(5,2),1+(Q(23,15) if neighbor else Q(192,125))*r+(Q(769,1000) if neighbor else Q(77189,100000))*r**2-Q(3393,100000)*r**3,
                Q(102418,100000)*r+Q(90463,100000)*r**2+Q(14711,100000)*r**3,
                1+(Q(7,15) if neighbor else Q(58,125))*r-Q(142715,100000)*r**2-Q(111723,100000)*r**3)
    return (Q(2),z-Q(6664,100000)*r**2-Q(20158,100000)*r**3,
            -Q(132215,100000)*r-Q(88895,100000)*r**2+Q(34357,100000)*r**3,
            1+Q(23,40)*r-Q(153783,100000)*r**2-Q(112509,100000)*r**3)

def slope(j,x,y):
    assert j in (2,4)
    return (Q(17,40) if j==2 else Q(4,9) if neighbor else Q(67,150))+x+y-2

@cache
def values(j,x,y):
    u,v=pairs[j]
    a,f,t,g=radial(u,x)
    b,m,w,n=radial(v,y)
    z=dot(u,v)
    c=z*(2 if v in W else Q(1,2) if u in D else 1)
    H=a*y*y+b*x*x+2*c*x*y-a*b+c*c
    K=A*x*x*y*y-q*(a-x*x)*(b-y*y)
    if u in W and v in D:
        K+=z*(82*(f*m+t*w)+135*(f*w-t*m))/100
    else:
        if u in W:
            K+=4*(z*(f*m+t*w)+(z*z-Q(1,5))*g*n)
        else:
            K+=Q(5,8)*(z*(f*m+t*w)+Q(z*z-5,2)*g*n)
    K+=reserve*(((x-1)**2+(y-1)**2) if contact(j) else 1)
    return K,H

def diff(j,mode,x,y):
    K,H=values(j,x,y)
    if mode=='zero':return -K
    if mode=='H':return H-K
    assert mode=='slope'
    return slope(j,x,y)*H-K

def bern(row):
    a,p,r,d=row
    return a,(18*p-9*r-5*a+2*d)/6,(18*r-9*p-5*d+2*a)/6,d

def power(row):
    a,b,c,d=bern(row)
    return a,3*(b-a),3*(a+c-2*b),d-3*c+3*b-a

def table(j,mode,transform,X,Y):
    return [transform(col) for col in zip(*(transform([diff(j,mode,x,y) for y in Y]) for x in X))]

delta=Q(1,4096)
for j in range(6):
    if not contact(j):continue
    mode=['H','H','slope','H','slope','zero'][j]
    nodes=[1+Q(i,3) for i in range(4)]
    B=table(j,mode,power,nodes,nodes)
    assert B[0][0]==B[0][1]==B[1][0]==0
    if mode=='slope':
        assert 0<slope(j,1-delta,1-delta)<slope(j,1+delta,1+delta)<1
    assert min(B[0][2],B[2][0])>abs(B[1][1])/2+sum(abs(B[i][k])*delta**(i+k-2)
        for i,k in product(range(4),repeat=2) if i+k>2)

def nodes(u,i,n):
    h=Q(141422 if u in W else 158114,100000)
    assert h*h>=radial(u,Q(1))[0]
    return [(3*i+k)*h/(3*n) for k in range(4)]

codes=[set() for _ in range(8)]
for row in DictReader(open('neighbor.csv' if neighbor else 'ledger.csv')):
    j=int(row['relation'])
    path=row['path']
    assert j in pairs and set(path)<=set('0123') and path not in codes[j]
    codes[j].add(path)
    n=2**len(path)
    u,v=pairs[j]
    X=nodes(u,sum((int(c)%2)*2**i for i,c in enumerate(reversed(path))),n)
    Y=nodes(v,sum((int(c)//2)*2**i for i,c in enumerate(reversed(path))),n)
    mode=row['method']
    if mode=='local':
        assert contact(j) and max(abs(z-1) for z in X+Y)<=delta
    else:
        if mode=='slope':assert 0<=slope(j,X[0],Y[0])<=slope(j,X[-1],Y[-1])<=1
        assert min(map(min,table(j,mode,bern,X,Y)))>=0
for j,paths in enumerate(codes):
    assert all(p[:i] not in paths for p in paths for i in range(len(p)))
    assert sum(Q(1,4**len(p)) for p in paths)==1
    print('complete, prefix-free',j,len(paths))
print('PASS',sum(map(len,codes)),'rectangles')
