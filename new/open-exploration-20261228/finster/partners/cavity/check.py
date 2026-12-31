"""Exact inversion on D with a raised target, then principal pivots."""
from sympy import Rational as Q,eye,ones
import csv,itertools
assert __debug__
out=[]
V=[v for v in itertools.product([-1,1],repeat=5) if v[0]*v[1]*v[2]*v[3]*v[4]==1]
for l in range(1,17):
 f=Q(l,16)
 target=Q(47,50)+f/24
 def entry(i,j):
    y=1+Q(sum(a*b for a,b in zip(V[i],V[j])),2)
    return (Q(14,100)*Q(9,4)+max(y*y-Q(9,4),0)-target)*Q(4,49)
 K=eye(16)
 for i in range(16):
    for j in range(16):K[i,j]=entry(i,j)
 R=-K.inv()
 for m in range(14):
    a=1/sum(R[:,m]);p=a*R[:,m];b=p[m]
    assert min(p)>=0 and K*p==-a*eye(16)[:,m]
    M=K-K[:,:m]*K[:m,:m].inv()*K[:m,:]
    r=M[m,m]
    W=sum(p[m+1:,0]);t=15-m
    x=a/r
    assert all(M[j,j]==r and (x+p[j]*M[j,m]/r)**2+x*b<=p[j]**2 for j in range(m+1,16))
    slack=W**2-((t-1)*x-b)**2-t**2*x*b
    assert slack>=0 and (slack==0)==(l==16)
    assert t==1 or (t-1)**2*x*(x+b)+2*b<=1
    out.append([l,m,t,target,r,x,b,W,slack])
with open('partners.csv','w') as h:
 w=csv.writer(h,lineterminator='\n')
 w.writerow('index,removed,tail,target,pivot2,x,b,W,slack'.split(','))
 w.writerows(out)
print(len(out),'inverse columns and face deletions, zero slacks',sum(v[-1]==0 for v in out))
