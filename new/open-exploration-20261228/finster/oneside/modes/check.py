from math import comb
from fractions import Fraction as Q
import itertools,csv
if not __debug__:raise SystemExit(2)
l=Q(3,20);v=(1+l)/(1+5*l);x=(1-5*l*l)/(10*(1-l)*(1+3*l));y=(1+5*l)**3/(10*(1+3*l)*(1+2*l+5*l*l));z=1-x-y
price=lambda t: (1+t)*max(0,t-l)-(10*l*l-27*l+10)/50
save=-4/(1-l)**2*(x*price(1)+z*price(l)+y*price(-v))
A=[tuple((r*3 if j==a else s if j==b else 0) for j in range(5)) for a,b in itertools.permutations(range(5),2) for r,s in itertools.product([-1,1],repeat=2)]
orbit=[Q(sum(j*k for j,k in zip(i,A[0])),10) for i in A]
assert len(A)==len(set(A))==80 and sum(map(price,orbit))>0
def P(t):
 p,q=1,t
 yield Q(1);yield t
 for n in range(1,48):
    p,q=q,((2*n+3)*t*q-n*p)/(n+3)
    yield q
ps={t:list(P(t)) for t in set(orbit+[-v,l,Q(0)])}
M=[x+y*r+z*s for r,s in zip(ps[-v],ps[l])]
W=[(1+(-1)**n+8*t)/10 for n,t in enumerate(ps[Q(0)])]
O=[sum(ps[t][n] for t in orbit)/80 for n in range(49)]
den=W[4]*O[6]-W[6]*O[4]
a=(M[4]*O[6]-M[6]*O[4])/den;b=(W[4]*M[6]-W[6]*M[4])/den
print('Fake law',x,y,z,'price deficit',save)
print('Orbit moments',O[4],O[6],'Weights',a,b,1-a-b)
assert 0<a and 0<b and a+b<1
def H(t,k=24):
 return sum(comb(k,i)*t**(2*(k-i))*(1-t*t)**i*Q(comb(2*i,i),4**i*(i+1)) for i in range(k+1))
low=x-y*H(v)-z*H(l)-a*(1+4*H(Q(0)))/5-b*sum(map(H,orbit))/80
hi=x+y*H(v)+z*H(l)
print('Tail',float(low),float(hi),'Max',M[5],float(M[5]))
assert low>0 and hi<M[5]
with open('angular.csv','w') as f:
 w=csv.writer(f,lineterminator='\n');w.writerow(['n','fake','axes','orbit','mix','diff'])
 for n in range(49):
    r=a*W[n]+b*O[n] if n else Q(1)
    g=M[n]-r
    assert g==0 if n in [0,1,2,3,4,6] else 0<g<=M[5]
    w.writerow([n,M[n],W[n],O[n],r,g])
print('Negative average squared radius at least',save/M[5])
small=[]
for i,j,k in itertools.product(range(20),repeat=3):
    d=(i+1)*(j+1)*(k+1)*(i+j+2)*(j+k+2)*(i+j+k+3)//12
    if (i+2*j+3*k)%4==0 and i+2*j+k>=10 and (1+(i!=k))*d<=735:
        small.append((d,i,j,k))
assert sorted(small)==[(336,0,6,0),(735,1,4,1)]
print('Real cost at most 735, high frequencies:',small)
print('Raw actual orbit price',Q(47,50)+4/(1-l)**2*sum(map(price,orbit))/80)
