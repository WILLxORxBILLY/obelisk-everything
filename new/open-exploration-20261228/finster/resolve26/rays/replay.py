"""Independent reader using direct Walsh components, extending the reader in Report 10."""
from fractions import Fraction as Q
from pathlib import Path
from csv import DictReader
from functools import cache
from itertools import product,combinations
from math import prod
import sys
assert __debug__
rows=[[Q(int(a),100000) for a in r.split()] for r in Path('matrices.txt').read_text().splitlines()]
assert len(rows)==32 and all(len(r)==4 for r in rows)
M=[rows[j:j+4] for j in range(0,32,4)]
def test(R):
    while R:
        assert list(zip(*R))==list(map(tuple,R)) and R[0][0]>0
        R=[[v-w*row[0]/R[0][0] for v,w in zip(row[1:],R[0][1:])] for row in R[1:]]
for m in M[:6]:test(m)
test([row[1:]for row in M[6][1:]])
assert not any(M[6][0]) and not any(row[0] for row in M[6])
test([[4*u for u in row]+t for row,t in zip(M[0],M[7])]+[list(t)+[Q(5,8)*u for u in row] for row,t in zip(M[2],zip(*M[7]))])
W=[tuple(s*int(i==j) for j in range(5)) for i in range(5) for s in (1,-1)]
D=list(product((-1,1),repeat=5))
dot=lambda a,b:sum(x*y for x,y in zip(a,b))
pairs={}
for u,v in product(W+D,repeat=2):
    if v in W and u in D:u,v=v,u
    c=dot(u,v)
    j=({1:0,-1:1,0:2}[c] if v in W else (3 if c==1 else 4) if u in W else 5+(5-c)//2)
    assert j not in pairs or dot(*pairs[j])==c
    pairs[j]=(u,v)
assert len(pairs)==11
print('exact pivots positive, 1764 ordered direction pairs')
def contact(j):return j in (0,1,2,5,7,9)
def radial(u,x):return (Q(2) if u in W else Q(5,2),)
def slope(j,x,y):
    assert j in (2,7)
    if j==2:return Q(17,40)+Q(365901,1000000)*(x+y-2)
    return Q(67,150)+Q(10455311,28800000)*(x+y-2)
@cache
def coefs(j):
    u,v=pairs[j]
    z=dot(u,v)
    if u in D:
        def wal(k):return sum(prod(u[i]*v[i] for i in s)for s in combinations(range(5),k))
        return [(i,Q(5,8)*wal(k))for i,k in enumerate([1,4,2,3],2)]+[(6,wal(5))]
    return [(7,z)] if v in D else [(0,4*z),(1,4*(z*z-Q(1,5)))]
@cache
def mat(j):
    return [[sum(w*M[k][i][l] for k,w in coefs(j)) for l in range(4)]for i in range(4)]
@cache
def values(j,x,y):
    u,v=pairs[j];a,b=radial(u,x)[0],radial(v,y)[0]
    c=dot(u,v)*(2 if v in W else Q(1,2) if u in D else 1)
    H=(x*y+c)**2-(a-x*x)*(b-y*y)
    K=Q(47,50)*x*x*y*y-Q(7,50)*(a-x*x)*(b-y*y)
    K+=sum((x-1)**i*(y-1)**k*mat(j)[i][k] for i,k in product(range(4),repeat=2))
    return K+(1 if not contact(j) else (x-1)**2+(y-1)**2)/Q(1000),H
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
for j in range(11):
    if not contact(j):continue
    mode={2:'slope',7:'slope',9:'zero'}.get(j,'H')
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

codes=[set() for _ in range(11)]
for row in DictReader(open(sys.argv[1] if len(sys.argv)>1 else 'ledger.csv')):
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
