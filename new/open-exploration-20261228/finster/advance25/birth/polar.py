"""Universal positive-part certificate, including every 13 <= z <= 14."""
from itertools import product,combinations_with_replacement as pairs
from fractions import Fraction as Q
from functools import cache
from math import gcd
import sys
assert __debug__
E=list(product([1,-1],repeat=5))
W=(36,36,36,0,0,1)
B=[(1,)*i+(0,)*(6-i) for i in range(1,6)]+[(0,)*5+(1,)]
def dot(x,y):return sum(i*j for i,j in zip(x,y))
@cache
def V(x,z):return tuple(max(0,dot(e,x)+z*x[5]) for e in E)
@cache
def mat(x,y):
 t=x[-1]*y[-1];h=dot(x,y)-t
 def val(u,v):
    return (144+u+v)*h+(144*u*v+3888*(u+v))*t-9*dot(V(x,u),V(y,v))
 return min(2*val(13,13),2*val(14,14),val(13,14)+val(14,13)),80*(2*x[0]*y[0]-h)
def norm(x):return sum(x)+12*x[-1]
def plus(x,y):
 a,b=norm(y),norm(x)
 z=[a*u+b*v for u,v in zip(x,y)]
 d=gcd(*z)
 return tuple(i//d for i in z)
n=dep=0
stream=open(sys.argv[1],'w')
def f(r,d=0):
 global n,dep
 n+=1;dep=max(d,dep)
 assert d<=60 and n<=400000
 l,u=Q(0),Q(1);off=[]
 for i,j in pairs(range(6),2):
    x,y=r[i],r[j];a,b=mat(x,y)
    if b>0:l=max(l,Q(-a,b))
    elif b<0:u=min(u,Q(a,-b))
    elif a<0:l=Q(2)
    if i!=j and min(a,a+b)<0:off.append((i,j))
    if i==j:assert max(a,a+b)>0 or x==W,(x,a,b)
 if l<=u:
    w=(l+u)/2
    if all(x==W or (lambda a,b:a+w*b>0)(*mat(x,x)) for x in r):
        print('P',w.numerator,w.denominator,file=stream);return
 def score(p):
    i,j=p;x,y=r[i],r[j];a,b=mat(x,y)
    k=max(Q(0),min(Q(1),(l+u)/2))
    return (a+b*k<0,sum(abs(X*norm(y)-Y*norm(x)) for X,Y in zip(x,y))*Q(1,norm(x)*norm(y)))
 assert off,(r,l,u)
 i,j=max(off,key=score)
 z=plus(r[i],r[j])
 print('S',i,j,file=stream)
 for k in (i,j):
    s=r.copy();s[k]=z;f(s,d+1)
for k in (2,5):
 r=B.copy();r[k]=W;f(r)
stream.close()
print('visits',n,'leaves',n//2+1,'depth',dep)
