"""Independent tensor interpolation using the product moments and adjugate diagonal."""
import csv,math,itertools,functools
from fractions import Fraction as Q
import sympy as s
assert __debug__
with open('width.csv') as f:rows=list(csv.DictReader(f))
assert len(rows)==41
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
for row,(L,branch,i) in zip(rows,itertools.product([5,3,2,Q(3,2),1],[0,1],range(4))):
 lo,hi={5:(0,Q(1,16)),3:(Q(1,16),Q(1,8)),2:(Q(1,8),Q(1,4)),Q(3,2):(Q(1,4),Q(1,2)),1:(Q(1,2),1)}[L]
 assert (Q(row['chart']),int(row['branch']),Q(row['left']),row['right'])==(L,branch,Q(i,4),str(Q(i+1,4))if i<3 else 'inf')
 grid={}
 for a,b,c in itertools.product(range(13),range(7),range(7)):
    t=(lo+a*hi)/(1+a)
    z=Q(3,4)+c if i==3 else Q(i+c*(i+1),4+4*c)
    P=Q(1);B=t*t
    X,Y=(P+b,B+b+z)if branch else (P+b+z,B+z)
    S=2*(X+Y);S2=S*S-8*X*Y-2*(P*P+B*B)
    f=(43*S2-9*S*S-28*B)/200
    d=(1-t)**2*(L+1)*(B*(X+P)+(Y+B)/L)/8
    grid[a,b,c]=(f*f*(B+Q(47,100)*f)-d*d)*(1+a)**12*(1 if i==3 else (1+c)**6)
 for j,n in enumerate([13,7,7]):grid=axis(grid,j,n)
 pos=[v for v in grid.values() if v>0]
 assert len(pos)==int(row['count']) and min(pos)==Q(row['leastPositive']) and min(grid.values())>=0
print('40 x 637 exact evaluations of sharper charge, all coefficients agree')
grid={}
for i,j in itertools.product(range(11),range(9)):
    t=Q(i,1+i)
    r=Q(700+791*j,500+500*j)
    a,b=r+1,r-1
    g=a*b*t
    n=b*b*t*t
    q2=b*b-n
    D=q2*(a*a+g)**2/2+(a*n+b*a*a-2*r*g)**2/4
    L=Q(21,10)*a*a+Q(18,25)*(r*r+1)-Q(129,50)*b*b
    H=(L+Q(134,25))*q2-q2*q2/4
    grid[i,j]=(D*D-(g*g+Q(7,25)*H)*H*H)*(1+i)**10*(1+j)**8/(1-t)**2/b**4
V=axis(axis(grid,0,11),1,9)
assert len(V)==99 and min(V.values())==Q(rows[-1]['leastPositive'])>242
print('99 exact spectral evaluations and positive interpolated coefficients')
