"""Second reader using rational interpolation and exact comparisons before squaring."""
import csv
from fractions import Fraction as Q
if not __debug__:raise RuntimeError
def moment(x):return x*(377-104*x+27*x*x)/300
def target(tag,x):
 if tag=='curvature':
  z=x+Q(3,2);t=z*z-Q(5,4)
  k=(t+z-Q(61,50))/2; dk=Q(1,2)+1/(4*z);dd=-1/(8*z**3)
  return z**3*(2*t*k*dk+(t**2-1)*(k*dd-2*dk*dk))
 m=int(tag[1]);r=x if m else x*x
 T=Q(64,125)+Q(58,375)*(moment(x) if m else moment(x)**2)+m*Q(9,1000)
 A=(2-3*T)/2
 Y=Q(29,25)*T*(1-r)+Q(1,25)*A*(11-111*r)
 return Y if tag[0]=='y' else (-1)**m*((r*r-10*r+9)*A*A-Y*Y)
items=list(csv.reader(open('signs.csv')))[1:]
assert len(items)==6
counts={}
for tag,l,h,d,cs in items:
 l=Q(l);h=Q(h);d=int(d);vals=list(map(Q,cs.split()))
 assert d==dict(curvature=6,y0=8,p0=16,y1=4,p1=8)[tag]
 assert min(vals)>=0 and len(vals)==d+1 and l==counts.get(tag,0) and h>l
 counts[tag]=h
 for v in range(d+1):
  assert sum(c*v**i for i,c in enumerate(vals))==(1+v)**d*target(tag,(l+h*v)/(1+v))
 if tag=='curvature':
  # Interpolate the half-line monomials by Newton differences with rational spacing one.
  V=[target(tag,Q(i)) for i in range(7)];y=[Q(0)]*7;poly=[Q(1)]
  for j in range(7):
   for k,c in enumerate(poly):y[k]+=V[0]*c
   V=[b-a for a,b in zip(V,V[1:])]
   poly=[(a-j*b)/(j+1) for a,b in zip([0]+poly,poly+[0])]
  assert min(y)>0
assert len(counts)==5 and min(counts.values())==max(counts.values())==1
print('Polynomial charts and concavity independently interpolated.')
def root(r):
 a,b=Q(0),Q(4)
 for i in range(94):
  m=(a+b)/2
  if m*m<(9-r)*(1-r):a=m
  else:b=m
 def q(z):
  u=z+Q(1,25)*(111*r-11)
  return u/(Q(3,2)*u+Q(29,25)*(1-r))
 return q(a),q(b)
rows=list(csv.reader(open('bands.csv')))[1:]
assert len(rows)==404
for j,row in enumerate(rows):
 r,g,b,m,lo,hi,l,h=map(Q,row)
 assert r==Q(j%101,100) and g==Q([5,7,9,10][j//101],10)
 A=Q(7,50)*g*g;B=(17-5*g*g)/10
 assert b==A+B*Q(64,125) and m==b+B*Q(58,375)*moment(r)**2
 u=root(r);v=root(r*r)
 assert lo<=A+B*v[1] and hi>=A+B*v[0] and hi-lo<Q('1e-18') and lo<=hi
 def bound(f,i):return A+B*((1-f)**2*Q(2,3)+2*f*(1-f)*u[i]+f*f*v[i])
 if l==2:assert h==2 and lo>Q(47,50)
 elif h==0:assert l==0 and g==1
 else:
  assert 0<=l<=h<=1 and h-l<Q('1e-11') and bound(l,1)>=Q(47,50)>=bound(h,0)
v=root(Q(1,2))[0];w=root(Q(1,4))[1]
assert Q(64,125)*(Q(58,375)*(w-Q(64,125))-(v-Q(64,125))**2)<-Q(28,100000)
print('404 bounds and three-mark obstruction passed by independent bisection.')
for j in range(50,100):
 v=Q(j,100);r=1-2*(1-v)**2/v;t=(1+r)/(1-r)
 y=1-v*(1-r)
 # Root moduli 1,1,z,r²/z with z+r²/z=2y.
 q=(2+4*y*y-2*r*r)/4
 m=(1+y)/2
 d=2*m*m-q
 k=(t+1)/(2*v)-Q(34,25)
 assert (t+1)*(1-v)**2==v and (2*k-t+Q(61,50))**2==t+Q(5,4)
 assert 2*k-t+Q(61,50)>0 and d>r and 2*y>=1+r*r
 assert m*m-Q(43,50)*d-Q(7,50)*r==k*(d-r)
print('50 exact attaining matrix pairs independently replayed.')
