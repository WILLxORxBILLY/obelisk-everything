"""Rational LP replay, independent of the discovery scripts."""
from flint import fmpq as Q
from math import isqrt
from pathlib import Path
from itertools import product
from collections import Counter
import json
assert __debug__
H=10**15
def rt(x):return Q(isqrt(int(x*H**2)),H)
bounds=[Q(v,100) for v in (264,265,267,275,300,350)]+[None]
D=10**8
lam=Q(10**7-1,10**7)
counts=Counter()
best=Q(9)
peak=0
path=''
def leaf(tree,lo,hi,a,b,tag):
 global best,peak,path
 u,g,t=lo
 v,h,y=hi
 if tree==0:
    assert Q(14,100)*(1+u*u/5)>Q(941,1000)
    counts['H']+=1;return
 if tree==1:
    assert 640-256*v*v+384*(1+2*rt(t+g))+64*t-116*h>941
    counts['P']+=1;return
 if len(tree)==3:
    i,L,R=tree
    assert i in range(3)
    z=list(lo);w=list(hi)
    z[i]=w[i]=(lo[i]+hi[i])/2
    leaf(L,lo,w,a,b,tag+'L')
    leaf(R,z,hi,a,b,tag+'R')
    return
 n,row=tree
 assert n>=1 and len(row)==41+3*(n+1) and all(type(z)==int for z in row)
 assert max(abs(z) for z in row[5:41])<=1000*D
 def L(x):
    if x<=(a-1)**2:return a+a*x/(a-1)
    if b and x>=(b-1)**2:return b+b*x/(b-1)
    return (1+rt(x))**2
 LD=L(g+t);Ls=(L(h+y)-LD)/(h+y-g-t)
 x=g/(2*(g+y))
 w=4*(1-x)/(rt((9-x)*(1-x))+Q(444,100)*x-Q(44,100))
 c=2/(2+Q(72,100)*w);e=1/(1+Q(86,100)*w)
 d=a*(rt(1+(h+y)/(a-1))+Q(1,H)-1)/(10*u*(a-1)) if u else 0
 vars=[Q(j,D) for j in row]
 _,l0,l1,th,psi=vars[:5]
 assert l1>=th>=0 and psi>=0 and (u or th==l1)
 peak=max(peak,l0,l1,th,psi)
 l0=l0*lam+Q(3,D)
 l1*=lam;th*=lam;psi*=lam
 assert l0>=psi and 9*a*(l0-psi)**2>=th**2
 m=[Q(2*i-n,n) for i in range(n+1)]
 W=[]
 for i,x in enumerate(m):
    r,s,f=[lam*z for z in vars[41+3*i:44+3*i]]
    f+=Q(8,D)
    assert min(r,s,f)>=0 and r+s+f<=1
    assert c*s+f>=l0+x*l1
    W.append((e*r+c*s+f,c*s/2+Q(86,100)*f))
 i=0
 for (x1,x2),G,T in product([(u,u),(u,v),(v,v)],(g,h),(t,y)):
    B=(x1+x2)/2;J=x1*x2
    p1,p2,p3=vars[5+3*i:8+3*i];i+=1
    E=Q(14,100)*G+psi*Q(3,5)*(LD+Ls*(G+T-g-t)-J)-d*(l1-th)*T+p2/5
    def val(x,y,z,k,j):
        F,Z=W[k];U,V=W[j]
        return E-p1*(x+y+z)/3-p2*(x*y+y*z+z*x)/3-p3*x*y*z+(F*(1+B*(y+z)+J*y*z-G)+U*(1+B*(x+y)+J*x*y-G)+U*(1+B*(x+z)+J*x*z-G)-(Z+2*V)*T)/3
    margins=[val(m[-1],m[-1],m[-1],n,n)]
    for k in range(n):
        x=m[k];z=m[k+1]
        margins.extend([val(x,x,x,k,k),val(z,x,x,k+1,k),val(x,z,z,k,k+1)])
    s=min(margins)
    if s<best:
        best=s;path=tag
    assert s>Q(94001,100000),(tag,float(s))
    counts['polars']+=len(margins)
 counts['LP']+=1
if __name__=='__main__':
 dat=json.loads(Path("cells.json").read_text())
 assert len(dat)==6
 for j,(a,b) in enumerate(zip(bounds,bounds[1:])):
    assert len(dat[j])==2
    for i in range(2):
        leaf(dat[j][i],list(map(Q,[3*i,0,0])),list(map(Q,[3*(i+1),7,64])),a,b,str(j)+str(i))
 print('Closed cover',sorted(counts.items()),'smallest bound',best,'at',path,'maximum multiplier',peak)
 assert peak<=1
