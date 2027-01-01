"""Finite reductions and generating reader for Report 128."""
import csv,json
from fractions import Fraction as Q
from pathlib import Path
from itertools import combinations
from sympy import Matrix
assert __debug__
d=json.loads(Path('../../closure20/lower/dual.json').read_text())
a,c=map(lambda t:Q(t[0]),d['types'])
A,B,_,G,P,*_=[(Q(r[6])-1)/(a if r[1]==0 else c if r[0]==1 else 1) for r in d['cuts']]
g=G*G/(a*c)
eps=Q(1,15000)
def part(n,k=1,m=4):
 if n==0:yield ();return
 if m:
    for i in range(k,n+1):
        for r in part(n-i,i,m-1):yield (i,)+r
assert 1+4*(A+eps)<0
assert 1+2*(A+eps)*(B-eps)**2-(A+eps)**2-2*(B-eps)**2<0
rows=[]
def charge(p,j,h):
    return (g*j/(h+(j-1)*P)-A)*sum(i/(h-B+i*(B-A)) for i in p)
with open('cut.csv','w') as f:
 out=csv.writer(f,lineterminator='\n')
 out.writerow(['id','ones','k1','k2','k3','k4','nominal','margin','positive'])
 for j in range(17):
    for p in part(16-j):
        lo=1-charge(p,j,1-15*eps)
        hi=charge(p,j,1+15*eps)-1
        assert min(lo,hi)<0<max(lo,hi)
        row=(len(rows),j,*p,*([0]*(4-len(p))),charge(p,j,1),max(lo,hi),int(lo>0))
        out.writerow(row);rows.append(row)
print('16-site templates',len(rows),'PD',sum(x[-1] for x in rows),'least',min(rows,key=lambda v:v[-2])[:6],min(v[-2] for v in rows))
prototypes=[([1,1,2],11,0,0),([1,2,5],7,1,0),([5,5],5,0,1),([5,5],5,1,0),([5,6],4,0,0),([5,5,5],0,1,0),([],15,0,0)]
cols=[]
for i,(p,j,zero,one) in enumerate(prototypes):
 h=sum(p); assert h+j==15
 q=p.copy()
 if zero:q[-2]-=1
 if i<6:assert charge(q,j-one,1)<1
 cols.append([1,h,h*(h-1),sum(z*(z-1) for z in p),2*zero,2*one if i<6 else 98,0 if i<6 else 112])
w=[Q(r[2]) for r in d['cuts']]
target=Matrix([1,10,*[210*v for v in [Q(4,9),w[1]+w[2],w[2],w[6],w[5]]]])
weights=Matrix(cols).T.inv()*target
assert min(weights)>0 and sum(weights)==1
Path('mixture.txt').write_text(''.join(str(z)+'\n' for z in weights))
eq=w[2]+w[6]
assert 16*15*eq<2
print('exchangeable extension',len(weights),'positive prototypes, n=15. Repeats at 16',240*eq)
print('escaped mass witness',eq+w[5],'< 1/15')
q=Q(3,14)
def curve(s,split):
    t=max(s**3 if s>=Q(1,2) else (3*s-1)/4,0)
    u=min(t,max(0,(t-q*(s-split/2))/(1-q)))
    return 2*u*t-u*u+q*max(0,s-u-split/2)**2
nu=Q(d['types'][1][1])/c
with open('curve.csv','w') as f:
 out=csv.writer(f,lineterminator='\n')
 out.writerow(['s','sphere','bivector','simpleAxis','split','bivectorSharp'])
 for i in range(201):
    s=Q(i,200);t=s**3 if s>=Q(1,2) else (3*s-1)/4
    sph=Q(3,17)*s*s+Q(17,14)*max(0,t-Q(3,17)*s)**2
    b=curve(s,Q(0))
    v=b if 7*s<=4 else s**6+Q(3,2)*s**4*(1-s)**2+s*s*(1-s)**4
    out.writerow([s,sph,b,v,curve(s,nu),int(s<=Q(4,7))])
M=sum(9*w[i]*(Q(d['cuts'][i][6])-1)/c for i in [4,5,6])
T=sum(9*w[i]*((Q(d['cuts'][i][6])-1)/c)**3 for i in [4,5,6])
for J in [M,M+3*(1-M)/83]:
    h=Q(1,87)
    assert nu**2<=4*h*h*J
    l=(1-J-h)/(1-q);u=1-h-l
    slope=4*u*J-u*u+q*l*(2*(1-u)-l-h)
    intercept=-2*u*J*J-q*l*h*J
    gap=slope*M+intercept-T
    diag=1-slope-intercept
    print('gap floor 1e-6',gap*c**3*10**6//1,'extension floor',(1+3*diag/gap)//1)
    assert gap*c**3>(Q(148,100) if J==M else Q(143,100))
assert 1+3*diag/gap<81
# Cubic contractions across all 15 edge coordinates, count pairwise disjoint tensor entries.
edges=list(combinations(range(6),2));used=set()
for i,j in edges:
 def add(e):
    k=tuple(sorted(e))
    assert k not in used
    used.add(k)
 for uv in edges:add([(i,j),uv,uv])
 for p,z in combinations(sorted(set(range(6))-{i,j}),2):
    for r,s in [(p,z),(z,p)]:add([tuple(sorted((i,r))),tuple(sorted((j,s))),(p,z)])
assert len(used)==405
print('orthogonal symmetric tensor entries',len(used))
