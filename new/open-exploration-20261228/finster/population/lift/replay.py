"""Independent modular minors and exact algebraic overlaps."""
import csv,itertools as it
from fractions import Fraction as F
from flint import nmod_mat
import sympy as S
if not __debug__:raise RuntimeError
p=1009
ii=max(x for x in range(p)if x*x%p==p-1)
A=[];B=[]
for j,row in enumerate(list(csv.reader(open('basis.csv')))[1:]):
    h,*v=map(int,row);assert h==j and len(v)==16
    assert all(abs(x-y)<=4 for x,y in zip(v[:4],[64,64,-32,-32]))
    assert max(map(abs,v[4:]))<=4
    M=[[0]*4 for _ in range(4)]
    for k in range(4):M[k][k]=v[k]
    for l,(a,b) in enumerate(it.combinations(range(4),2)):
        y,z=v[4+2*l:6+2*l]
        M[a][b]=y+ii*z;M[b][a]=y-ii*z
    M=[[x*pow(sum(v[:4]),-1,p)*4%p for x in w]for w in M]
    flat=sum(M,[])
    q=[a*b%p for a,b in it.combinations_with_replacement(flat,2)]
    for k,V in [(2,A),(3,B)]:
        L=list(it.combinations(range(4),k))
        minors=[int(nmod_mat([[M[r][c]for c in cols]for r in rows],p).det())for rows in L for cols in L]
        V.append(q+[a*b%p for a,b in it.product(flat,minors)])
assert len(A)==540 and nmod_mat(A,p).rank()==516 and nmod_mat(B,p).rank()==362
print('Both spanning lower bounds checked from 540 rational complex Hermitian inputs.')
a=S.sqrt(2+S.sqrt(5));b=(1+S.I)/S.sqrt(2)
v=[a+b,b+1,a-b,b-1]
bank=S.Matrix([[v[(k+s)%4]*S.I**(t*k) for k in range(4)]for s,t in it.product(range(4),repeat=2)])
gram=(bank*bank.H).applyfunc(S.expand)
for i,j in it.product(range(16),repeat=2):
    assert S.expand((1 if i==j else 5)*gram[i,j]*gram[j,i]-gram[0,0]**2)==0
print('256 exact overlaps checked.')
rows=list(csv.reader(open('phantom.csv')))[1:]
assert len(rows)==17
for j,row in enumerate(rows,1):
    n,h,c,d,ok=map(F,row)
    assert n==j and h==1-(n-1)/5 and n*c==F('8.14')+(n-1)*F('.14') and d==n*(c-F('.94')) and bool(ok)==(h>=0)
print('17 price and obstruction rows checked.')
