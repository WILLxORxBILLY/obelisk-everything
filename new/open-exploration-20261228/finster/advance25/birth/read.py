"""Integer verifier. Recover the middle coefficient by evaluation at 27/2."""
from itertools import combinations_with_replacement
from math import gcd
from functools import cache
import sys
assert __debug__
ray=(36,36,36,0,0,1)
axes=[tuple(int(i<=j) for i in range(6)) for j in range(5)]+[(0,0,0,0,0,1)]
stack=[]
for i in [5,2]:
    a=axes.copy();a[i]=ray
    stack.append((0,a))
def scale(x):return sum(x[:5])+13*x[5]
@cache
def rows(x):
    v=[0]
    for u in x[:5]:v=[r+s for r in v for s in [u,-u]]
    A=[max(0,k+13*x[-1]) for k in v];B=[max(0,k+14*x[-1]) for k in v]
    return A,[a+b for a,b in zip(A,B)],B
@cache
def base(x,y):
    h=sum(a*b for a,b in zip(x[:5],y[:5]));t=x[5]*y[5]
    vals=[]
    for j in range(3):
        z=26+j
        v=(4*(144+z)*h+(144*z*z+15552*z)*t)
        v-=(9 if j==1 else 36)*sum(a*b for a,b in zip(rows(x)[j],rows(y)[j]))
        vals.append(v)
    l,m,r=vals
    return [2*l,4*m-l-r,2*r],320*(2*x[0]*y[0]-h)
leaves=depth=hits=tests=visits=0
with open(sys.argv[1]) as f:
 while stack:
    d,a=stack.pop();depth=max(d,depth);visits+=1
    assert d<=60
    tag,m,n=f.readline().split();m,n=int(m),int(n)
    if tag=='S':
        assert 0<=m<n<6
        x,y=a[m],a[n]
        v=[scale(x)*b+scale(y)*c for b,c in zip(y,x)]
        k=gcd(*v)
        for j in [n,m]:
            b=a.copy();b[j]=tuple(z//k for z in v)
            stack.append((d+1,b))
    else:
        assert tag=='P' and 0<=m<=n and n>0
        leaves+=1
        for x,y in combinations_with_replacement(a,2):
            c,e=base(x,y)
            vals=[n*r+m*e for r in c];tests+=3
            assert min(vals)>=0
            if x==y:
                if x==ray:assert max(vals)==0;hits+=1
                else:assert min(vals)>0
 assert f.read()==''
assert hits and leaves==24976
print('nodes',visits,'leaves',leaves,'depth',depth,'Bernstein tests',tests,'leaves meeting equality',hits)
