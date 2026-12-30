"""Exact map from six clipped cosine intervals on two triangles to cubes."""
from flint import fmpz_mpoly_ctx
from math import comb,lcm
from itertools import product
import numpy as np
import sys
from pathlib import Path
from collections import Counter
if not __debug__:raise SystemExit('assertions required')
rows=[(0,1000,[0,433,858,552]),(1,562,[562,1159,113,-542]),
 (2,1000,[1000,575,-2390,-1814]),(3,248,[248,-349,-1037,-341]),
 (3,1000,[0,671,524,-296]),(4,1000,[0,1140,-76,-1366])]
den=[1,1,5,4,8]
scale=lcm(200,10000,*(1000*m*den[n] for n,m,_ in rows))
r,h,z=fmpz_mpoly_ctx.get(['r','h','z']).gens()
deg=(28,14,4)
def coeff(side,sector,sign):
    # x = side r, y=x(2h-1), r varies from 0 to 207107/500000
    b=500000
    x=207107*side*r;y=x*(2*h-1)
    def angle(u):return (b*b+u*u,b*b-2*b*u-u*u,b*b+2*b*u-u*u)
    A,T,P=angle(x);B,S,Q=angle(y)
    D=2*A*B
    ell=P*Q-T*S;w=P*Q+T*S
    ends=[0,side*ell,w,D]
    c=(1-z)*ends[sector]+z*ends[sector+1]
    F=(scale//50)*(7*(P*Q)**2-47*(T*S)**2)
    if sector>=1 or side<0:F+=(scale//200)*(100+81*sign)*(c-ell)*(c+w)
    if sector==2 or (sector==0 and side<0):F+=(scale//200)*(100-81*sign)*(c+ell)*(c-w)
    F-=(scale//10000)*4*((T-A)**2*B**2+(S-B)**2*A**2)
    F*=D**5
    c*=sign
    ps=[D**4,c*D**3,(5*c**2-D**2)*D**2,(7*c**3-3*c*D**2)*D,
        21*c**4-14*c**2*D**2+D**4]
    for n,m,v in rows:
        def feature(t,a):return sum(g*(t-a)**j*a**(3-j) for j,g in enumerate(v))
        F-=8*(scale//(1000*m*den[n]))*ps[n]*feature(T,A)*feature(S,B)
    a=np.zeros(tuple(d+1 for d in deg),dtype=object)
    for key,g in F.terms():a[tuple(map(int,key))]=int(g)
    return a
def apply(A,M,i):
    return np.moveaxis(np.tensordot(M,A,(1,i)),0,i)
def matrix(d,k):
    if k==0:
        l=lcm(*(comb(d,i) for i in range(d+1)))
        return np.array([[comb(i,j)*(l//comb(d,j)) for j in range(d+1)] for i in range(d+1)],dtype=object)
    m=np.array([[comb(i,j)*(1<<(d-i)) for j in range(d+1)] for i in range(d+1)],dtype=object)
    return m if k==1 else m[::-1,::-1]
mat=[[matrix(d,k) for k in range(3)] for d in deg]
def start(root):
    a=coeff(*root)
    for i in range(3):a=apply(a,mat[i][0],i)
    return a
def walk(A,word,root):
    if A.min()>=0:
        lines.append(','.join(map(str,(*root,word,int((A==0).sum()))))+'\n')
        return
    if max(A[::28,::14,::4].flatten())<0 or min(A[::28,::14,::4].flatten())<0:
        raise ValueError((root,word,'negative corner'))
    assert len(word)<40,(root,word)
    i=[2,1,0,2,0,1][len(word)%6]
    for k in [1,2]:walk(apply(A,mat[i][k],i),word+str(k-1),root)
if __name__=='__main__':
    lines=[]
    for root in product((1,-1),range(3),(1,-1)):
        j=len(lines)
        walk(start(root),'',root)
        print(root,len(lines)-j)
    file=Path(__file__).with_name('cells.csv')
    if sys.argv[1:]==['--generate']:file.write_text(''.join(lines))
    else:assert len(sys.argv)==1 and ''.join(lines)==file.read_text()
    print('PASS',len(lines),'cells,',len(lines)*29*15*5,'integer coefficients')
