"""Second certificate reader: rational grid, exact inverse interpolation, dyadic blossoms.
No FLINT, generator import, numerical solver, or stored polynomial coefficients."""
from pathlib import Path
from math import comb,lcm
from itertools import product
import csv
from sympy import Matrix
import numpy as np
if not __debug__:raise SystemExit('enable assertions')
orders=(28,14,4)
def inverse(n):
    # Matrix for Bernstein coefficients -> values at k/n, multiplied by n^n
    X=Matrix([[comb(n,i)*k**i*(n-k)**(n-i) for i in range(n+1)] for k in range(n+1)])
    I=X.inv();s=lcm(*(int(v.q) for v in I))
    assert X*(I*s)==s*Matrix.eye(n+1)
    return np.array(I*s,dtype=object).astype(object,copy=False).tolist()
def ints(M):return np.array([[int(k) for k in v] for v in M],dtype=object)
maps=[ints(inverse(n)) for n in orders]
def features(x,b):
    # X=x/b. Common denominator for both numerators b^2+x^2
    D=b*b+x*x;t=D-2*x*(b+x);q=D+2*x*(b-x)
    w=t-D
    v=w*D*D;u=w*w*D;a=w**3
    f=[433*v+858*u+552*a,
       562*D**3+1159*v+113*u-542*a,
       1000*D**3+575*v-2390*u-1814*a,
       248*D**3-349*v-1037*u-341*a,
       671*v+524*u-296*a,1140*v-76*u-1366*a]
    return D,t,q,w,f
def grid(side,section,sign):
    ans=np.empty((29,15,5),dtype=object)
    b=500000*28*14
    L=lcm(200,10000,1000000,562000,248000)
    for i,j in product(range(29),range(15)):
        A,t,p,x,U=features(14*i*side*207107,b)
        B,s,q,y,V=features((2*j-14)*i*side*207107,b)
        D=2*A*B
        F=[0,side*(p*q-t*s),p*q+t*s,D]
        base=(L//50)*(7*p*p*q*q-47*t*t*s*s)-(L//10000)*4*(x*x*B*B+y*y*A*A)
        dot=[u*v*(L//den) for u,v,den in zip(U,V,[1000000,562000,1000000,248000,1000000,1000000])]
        for k in range(5):
            z=(4-k)*F[section]+k*F[section+1]
            d=4*D
            # Evaluate the indicated branches as polynomials through the outside strip.
            def raw(v):return (4*t*s+v)**2-16*p*p*q*q
            left=16*base
            if section or side<0:left+=(L//200)*(100+81*sign)*raw(z)
            if section==2 or (not section and side<0):left+=(L//200)*(100-81*sign)*raw(-z)
            v=sign*z
            # normalized Gegenbauer recurrence at v/d with common scale 120 d^4
            polys=[120*d**4,120*v*d**3]
            for n in (2,3,4):
                # homogeneous recurrence, lower terms have d^2 factor
                polys.append(((2*n+1)*v*(polys[-1]//d)-(n-1)*polys[-2])//(n+2))
            a,c,e,f,g=polys
            rhs=dot[0]*a+dot[1]*c+dot[2]*(e//5)*4+(dot[3]+dot[4])*f+dot[5]*g
            ans[i,j,k]=left*120*d*d*(A*B)**3-rhs
    for i,M in enumerate(maps):
        ans=np.moveaxis(np.tensordot(M,ans,axes=(1,i)),0,i)
    return ans
def child(table,axis,bit):
    vals=np.moveaxis(table,axis,0)
    if bit=='1':vals=vals[::-1]
    n=len(vals)-1
    out=[]
    for k in range(n+1):
        out.append(vals[0]*(1<<(n-k)))
        vals=vals[1:]+vals[:-1]
    return np.moveaxis(np.array(out[::-1] if bit=='1' else out,dtype=object),0,axis)
ledger={}
for side,k,s,path,n in csv.reader(Path(__file__).with_name('cells.csv').open()):
    key=(int(side),int(k),int(s),path)
    assert key not in ledger
    ledger[key]=int(n)
N=len(ledger)
def visit(key,word,table):
    if (*key,word) in ledger:
        assert table.min()>=0 and int((table==0).sum())==ledger.pop((*key,word))
        return
    assert len(word)<40
    axis=(2,1,0,2,0,1)[len(word)%6]
    for bit in '01':visit(key,word+bit,child(table,axis,bit))
for key in product([1,-1],range(3),[-1,1]):
    visit(key,'',grid(*key))
assert not ledger
print('PASS exact interpolation of 26100 rational samples, 12 root boxes')
print('PASS complete prefix partition of',N,'leaves, signs and all zero counts')
