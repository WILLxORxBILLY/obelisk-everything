"""Independent tensor interpolation using the product moments and adjugate diagonal."""
import csv,math,itertools,functools
from fractions import Fraction as Q
import sympy as s
assert __debug__
with open('charts.csv') as f:rows=list(csv.DictReader(f))
assert len(rows)==20
@functools.lru_cache(None)
def inv(n):
 A=s.Matrix([[i**j for j in range(n)]for i in range(n)]).inv()
 return [list(map(Q,A.row(i))) for i in range(n)]
def axis(T,j,n):
 I=inv(n)
 out={}
 for p in T:
    if p[j]:continue
    block=[T[p[:j]+(k,)+p[j+1:]]for k in range(n)]
    for k,row in enumerate(I):
        out[p[:j]+(k,)+p[j+1:]]=sum(a*b for a,b in zip(row,block))
 return out
for row,(L,branch,i) in zip(rows,itertools.product([2,1],[0,1],range(4))):
 lo,hi=Q(2-L,2),Q(3-L,2)
 assert (int(row['chart']),int(row['branch']),Q(row['left']),row['right'])==(L,branch,Q(i,4),str(Q(i+1,4))if i<3 else 'inf')
 grid={}
 for a,b,c in itertools.product(range(13),range(7),range(7)):
    t=(lo+a*hi)/(1+a)
    z=Q(3,4)+c if i==3 else Q(i+c*(i+1),4+4*c)
    P=Q(1);B=t*t
    X,Y=(P+b,B+b+z)if branch else (P+b+z,B+z)
    S=2*(X+Y);S2=S*S-8*X*Y-2*(P*P+B*B)
    f=(43*S2-9*S*S-28*B)/200
    d=(1-t)**2*(L+1)*(B*(X+P)+(Y+B)/L)/8
    grid[a,b,c]=(f*f*(B+Q(2,3)*f)-d*d)*(1+a)**12*(1 if i==3 else (1+c)**6)
 for j,n in enumerate([13,7,7]):grid=axis(grid,j,n)
 pos=[v for v in grid.values() if v>0]
 assert len(pos)==int(row['count']) and min(pos)==Q(row['leastPositive']) and min(grid.values())>=0
print('16 x 637 exact product evaluations, all interpolated coefficients agree')
R=s.sqrt(10)/2
for i,row in enumerate(rows[16:]):
 vals=[]
 for j in range(11):
    t=s.Rational(i+j*(i+1),4*(1+j))
    a,b=R+1,R-1
    q=b*s.sqrt(1-t*t)
    v=[a,a,-b+q,-b-q]
    adj=[math.prod(v[:k]+v[k+1:]) for k in range(4)]
    g=a*b*t
    x=[s.expand(y-g*z)for y,z in zip(adj,v)]
    D=s.expand(sum(z*z for z in x)/4-(sum(x)/4)**2)
    H=s.expand(s.Rational(16*47,50)-(43*sum(z**4 for z in v)-9*sum(z*z for z in v)**2)/200-s.Rational(21,10)*g*g)
    v=s.expand((D**2-(g*g+2*H/3)*H**2)*(1+j)**10/(1-t)**2)
    vals.append(v)
 coeff=[s.expand(sum(a*b for a,b in zip(vals,r))) for r in inv(11)]
 assert all(c>20 for c in coeff) and int(row['count'])==11
print('44 spectral evaluations via raw four-slot data, each interpolated coefficient > 20')
