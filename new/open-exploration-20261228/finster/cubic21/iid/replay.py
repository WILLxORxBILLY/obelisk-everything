"""Second reader. Evaluate on a tensor grid, recover homogeneous coefficients
by finite differences, then translate each cell independently."""
from fractions import Fraction as Q
from math import comb,lcm
import csv,json,itertools
import numpy as np
assert __debug__
G=json.load(open('gram.json'))
for m in G:
 # Independent rational pivot check.
 assert list(map(list,zip(*m)))==m
 B=[[Q(v) for v in r] for r in m]
 while B:
    assert B[0][0]>0
    B=[[v-r[0]*w/B[0][0] for v,w in zip(r[1:],B[0][1:])] for r in B[1:]]
def read(i,j,k):
    x,y,t=Q(i),Q(j),Q(k)
    m=2*t-1
    r=m+x*y
    q=(2-x*x-y*y)/2
    base=(7*r*r-47*(x*y)**2)/50-Q(1,1000)
    angular=[1,m,m*m-Q(10,31),m**3-Q(3,17)*m]
    for A,w in zip(G,angular):
        base-=w*sum(v*(2*x-1)**i*(2*y-1)**j for i,row in enumerate(A) for j,v in enumerate(row))/10**6
    return [base+Q(43,50)*v for v in [0,4*r*q-3*q*q-r*r,-4*r*q-3*q*q-r*r,r*r-2*q*q]]
def mul(a,j,b):
 return np.moveaxis(np.tensordot(a,b,axes=(j,0)),-1,j)
def interpol(d):
 R=np.zeros((d+1,d+1),object)
 for i in range(d+1):
    P=np.array([Q(1)],object)
    for j in range(d+1):
        if i!=j:P=np.convolve(P,[Q(-j,i-j),Q(1,i-j)])
    R[i]=P
 return R
degrees=[4,4,3]
samples=np.array([read(*t) for t in itertools.product(range(5),range(5),range(4))],object).reshape(5,5,4,4)
for i,n in enumerate(degrees):samples=mul(samples,i,interpol(n))
scale=lcm(*(v.denominator for v in samples.flat))
A=np.vectorize(lambda t:int(t*scale),otypes=[object])(samples)
from functools import lru_cache
@lru_cache(None)
def translate(d,path):
 # Homogenize f((p+q Z)/(N(1+Z))) multiplied by N^d (1+Z)^d.
 p,N=int('0'+path,2),2**len(path)
 def c(i,j):
    return N**(d-i)*sum(comb(i,k)*p**(i-k)*(p+1)**k*comb(d-i,j-k)
        for k in range(min(i,j)+1))
 return np.array([[c(i,j) for j in range(d+1)] for i in range(d+1)],object)
pos=Q(0)
least=1
for count,r in enumerate(csv.DictReader(open('cells.csv')),1):
 path=r['path']
 assert pos==Q(int(path,2),2**len(path)) and set(path)<={'0','1'}
 pos+=Q(1,2**len(path))
 i,j,w=map(int,[r['first'],r['second'],r['part256']])
 assert 0<=i<=3 and 0<=j<=3 and 0<=w<=256
 B=A[:,:,:,i]*(256-w)+A[:,:,:,j]*w
 mult=scale*256
 for k,d in enumerate(degrees):
    u=path[k::3]
    B=mul(B,k,translate(d,u))
    mult*=2**(d*len(u))*comb(d,d//2)
 assert min(B.flat)>0
 least=min(least,Q(min(B.flat),mult))
assert pos==1
print('verified leaves',count,'positive coefficients',count*A[:,:,:,0].size)
print('extra margin at least',least)
# Weights are verified again by a finer independent degree-six interpolation.
def weight(j,x):
    return sum(Q(e,10**6)*(2*x-1)**(k+l) for k,row in enumerate(G[j]) for l,e in enumerate(row))
T=np.array([Q(121,100)-weight(2,Q(j)) for j in range(7)],object)@interpol(6)
assert all(min(T@translate(6,format(i,'04b')))>0 for i in range(16))
def rows(name):
 with open(name+'.csv') as f:
    return [list(map(Q,r)) for r in list(csv.reader(f))[1:]]
u,p,lo,hi=zip(*rows('witness'))
ip=lambda a,b:sum(i*j for i,j in zip(a,b))
assert sorted(u)==list(u) and sum(p)==1 and min(p)>0
assert ip(p,lo)==Q(6453,7000) and ip(p,hi)==Q(481,350)
print('angular test low, true balanced',ip(p,lo),ip(p,hi))
from itertools import combinations,permutations
prob=[0]*4
for z,e in [(645,[-4,-4,2,6,-4,-4]),(608,[-4,-1,-1,-1,-1,-1]),(1334,[-4,2,2,2,2,2]),(73,[6]*6)]:
    D={(i,j):Q(v,6) for (i,j),v in zip(combinations(range(4),2),e)}
    def get(i,j):return D[min(i,j),max(i,j)] if i!=j else 1
    for loc in permutations(range(4)):prob[u.index(get(*loc[:2]))]+=Q(z,2660*24)
    d=[[get(i,j) for i in range(4)] for j in range(4)]
    while d:
        assert d[0][0]>=0
        if d[0][0]==0:
            assert not any(d[0])
            d=[r[1:] for r in d[1:]]
        else:d=[[i0-r[0]*Q(j0,d[0][0]) for i0,j0 in zip(r[1:],d[0][1:])] for r in d[1:]]
assert prob==list(p)
assert all((6*t)%3==2 for t in u[:-1]) and (1-5)%3 and p[-1]<Q(1,10)
j0,j1=[0]*4,[1]*4
for k,(n,w,f) in enumerate(rows('harmonics')):
    assert n==k and ip(j1,p)/(k+1)==w>=0 and f==p[-1]-Q(3,2)*(1-p[-1])/(k+1)
    if k>=20:assert f>0
    j0,j1=j1,[2*t*a-b for t,a,b in zip(u,j1,j0)]
def floors(x,t):
    P=t+x*x;r=1-x*x
    a=Q(7,50)
    return a*P**2+(1-a)*max(0,4*r*abs(P)-P**2-3*r**2,P**2-2*r**2),a*r*r+max(0,P*P-r*r)
for j,(x,f,g,h,c,r,w) in enumerate(rows('ribbon')):
    assert x==Q(j,100)
    assert r==Q(1,1000)+weight(0,x)+w/93 and w==weight(2,x)
    assert ip(p,[floors(x,t)[0] for t in u])==f and ip(p,[floors(x,t)[1] for t in u])==g
    assert ip([Q(1,8),Q(3,4),Q(1,8)],[floors(x,t)[1] for t in [-1,0,1]])==h and c==Q(47,50)*x**4
assert j==100
print('independent four-site, harmonic, weight and radial controls passed')
