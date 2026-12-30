"""No generator import. Use direct Pauli lifts, Hamming distances and linear equations."""
from itertools import combinations,product
import csv
from fractions import Fraction as Q
import sympy as S
if not __debug__:raise SystemExit('enable checks')
X=S.Matrix([[0,1],[1,0]]);Y=S.Matrix([[0,-S.I],[S.I,0]]);Z=S.diag(1,-1);I=S.eye(2)
H=[S.kronecker_product(u,v) for u,v in [(X,I),(Y,I),(Z,X),(Z,Y),(Z,Z)]]
for j,u in enumerate(H):
 assert all(u*v+v*u==2*int(k==j)*S.eye(4) for k,v in enumerate(H))
for D in [False,True]:
 law=[sum((q*x for q,x in zip(t,H)),S.zeros(4)) for t in product([-1,1],repeat=5) if sum(t)%4==1] if D else [2*u*s for u in H for s in [1,-1]]
 assert len(law)==(16 if D else 10)
 for u in law:
  ys=[y for y in law if S.expand(S.trace(u*y))<0]
  assert len(ys)==(5 if D else 1)
  assert sum(ys,S.zeros(4))==(-3 if D else -1)*u
  for y,z in combinations(ys,2):assert (y*z+z*y).expand()==2*S.eye(4)
 print(len(law),'Clifford anchors verified')
with open('rows.csv') as file:
 rows=list(csv.DictReader(file))
assert len(rows)==201
for n,r in enumerate(rows):
 t,v,m,c,d,e=map(Q,(r[k] for k in ('i','v','proposed','limit','deficit','slack')))
 assert int(r['index'])==n and t==Q(n,1000)
 a=(Q(1,5)-t*v)/((1-t)*(1+v))
 assert [a+(1-m-a)*t**j+m*(-v)**j for j in (1,2,3)]==[0,Q(1,5),0]
 assert min(a,m,1-a-m)>0
 F=2*(1-t)*a
 S2=v**4+(1-v*v)**2/4
 cost=S2+(1-t)*v*v-t
 assert c*cost==F and d==m-c and e==d*cost
 # The rational identity in §4 has numerator of degree below 20 after clearing denominators.
 assert e*5*(3*t+1)*(5*t+1)*(5*t*t+2*t+1)==8*t*t*(1-5*t)*(5*t*t+4*t+1)
print('201 exact moment and cap rows reconstructed')
for R,p,q in product(range(1,7),range(6),range(6)):
 r=[(R+1+p)**2,(R+1-p)**2,(R-1+q)**2,(R-1-q)**2]
 M=Q(sum(r),4);Q2=Q(sum(x*x for x in r),4)
 power=Q(sum(r[i]*r[j] for i in range(4) for j in range(i,4)),12)
 a,b=(R+1+p)*(R-1+q),(R+1-p)*(R-1-q)
 assert Q(43,50)*Q2-Q(18,25)*M*M-power+Q(26,75)*(a*a+b*b)==Q(104,75)*((R+1)*p+(R-1)*q)**2
print('216 tensor nodes prove diagonal polynomial by degree four')
