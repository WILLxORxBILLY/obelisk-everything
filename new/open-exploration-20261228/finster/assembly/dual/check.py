"""Five-sector scaled completion and three scalar covering witnesses."""
from fractions import Fraction as Q
from itertools import combinations, product
import csv
if not __debug__: raise SystemExit(2)
V=range(5)
pairs=list(combinations(V,2))
H=[[249,-35,37,181,-432],[-35,9,13,13,0],[37,13,45,121,-216],
   [181,13,121,333,-648],[-432,0,-216,-648,1296]]
b=dict(zip(pairs,[105,33,1,433,57,57,1,1,216,648],strict=True))
def degree(w):return [sum(w[e] for e in pairs if i in e)for i in V]
r=[x-H[i][i]for i,x in enumerate(degree(b))]
assert r==[323,211,262,374,2] and all(sum(l)==0 for l in H)
assert all(H[i][j]>=-b[i,j] and H[i][i]*H[j][j]>H[i][j]**2 for i,j in pairs)
assert sum((15,3,6,18))>36
a=[12,0,6,18,-36]
t=[[Q(int(s),2) for s in row] for row in [(1,1,-1,-1,0),(1,-1,1,-1,0),(1,-1,-1,1,0)]]
for j in range(3):
 h={(i,k):210*int(k<4 and t[j][i]==t[j][k])+{(0,3):112,(0,4):1,(1,4):1,(2,3):52}.get((i,k),0)for i,k in pairs}
 assert degree(h)==r
 for i,k in product(V,repeat=2):
    lhs=degree(b)[i]-r[i] if i==k else (h[tuple(sorted((i,k)))]-b[tuple(sorted((i,k)))])
    rhs=a[i]*a[k]-144*sum(z[i]*z[k]for z in t)+48*sum(z[i]for z in t)*sum(z[k]for z in t)+420*t[j][i]*t[j][k]
    assert lhs==rhs
assert max(3*sum(v*v for v in x)-sum(x)**2 for x in product([-1,1],repeat=3))==8
assert 420>144*Q(8,3)
f=[Q(i,2)for i in [-1,3,3,3,-4]]
u=[(0,0),(-6,-6),(6,0),(0,6),(1,3)]
def dist(i,j):
 x,y=[a-b for a,b in zip(u[i],u[j])]
 return Q(x*x+y*y-x*y,36)
assert all(f[i]+f[j]<=dist(i,j) for i,j in pairs)
left=sum(x*y for x,y in zip(f,r))
right=sum(b[i,j]*dist(i,j)for i,j in pairs)
assert left==1105 and right==Q(19765,18)
print('All scalar directions covered by three degree assignments. Planar gap',left-right)
s=1+Q(1,10**12)
l=1+2*s**2
A=8*s*s/l**2
B=(Q(14,100)*(2*s*s-1)**2-Q(94,100))/l**2
d=((1-3/l)*(2-7/l))**2
assert d>Q(1,10**1028)
t=-B/A
w=[(1-2*t)/8]*8+[t,t]
e=B+A*sum(x*x for x in w)
assert A>Q(4,5) and A+10*B>0 and 0<e<Q(1,10**10)
assert sum(w)==1 and min(w)>Q(9,100) and B+A*w[-1]==0
k=[[25*Q(i,10**8)-e for i in row]for row in H]
assert all(0<k[i][i]<A*Q(9,10000)for i in V)
assert min(k[i][i]*k[j][j]-k[i][j]**2 for i,j in pairs)>Q(1,10**12)
print('All ten compact pair profiles realizable, common probe row zero, spectral order and strict support positivity checked.')
with open('edges.csv','w')as f0:
 writer=csv.writer(f0,lineterminator='\n')
 writer.writerow('i j d_i d_j H b h r_i r_j f_i f_j dist2'.split())
 for i,j in pairs:writer.writerow([i+1,j+1,H[i][i],H[j][j],H[i][j],b[i,j],H[i][j]+b[i,j],r[i],r[j],f[i],f[j],dist(i,j)])
theta=[Q((5*x-1)**2+(5*y-3)**2-(5*x-1)*(5*y-3),900)-z for (x,y),z in zip(u,f)]
mean=sum(theta)/5
var=sum((x-mean)**2 for x in theta)/5
assert (mean,var,max(theta)-mean)==(Q(52,225),Q(23749,22500),Q(142,75))
print('Descent mean',mean,'variance',var,'maximum drift',max(theta)-mean)
