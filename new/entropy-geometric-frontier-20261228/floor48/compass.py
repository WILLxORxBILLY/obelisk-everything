"""Reconstruct the historical five velocities and the actual retained 20 rows
in the pinned column convention, then prove inverse and orientation bounds."""
from fractions import Fraction as F
from itertools import combinations_with_replacement
from pathlib import Path
import json
assert __debug__
def eye(i):return [F(i==j)for j in range(4)]
pairs=[(0,1),(0,2),(0,3),(2,3),(3,1),(1,2)]
cols=[v for v in combinations_with_replacement(range(6),2)if v!=(2,5)]
def wedge(u,v):return [u[i]*v[j]-v[i]*u[j]for i,j in pairs]
def tidal(u,v):
 w=lambda i,j:u[i]*v[j]+(u[j]*v[i]if i!=j else 0)
 return [w(i,j)-(w(2,5)if (i,j)in[(0,3),(1,4)]else 0)for i,j in cols]
def solve(A):
 n=len(A);m=len(A[0])
 a=[row[:]+[F(i==j)for j in range(n)]for i,row in enumerate(A)]
 det=F(1);p=0
 for j in range(m):
  i=next((i for i in range(p,n)if a[i][j]),None)
  if i is None:continue
  if p!=i:a[i],a[p]=a[p],a[i];det*=-1
  t=a[p][j];det*=t
  a[p]=[u/t for u in a[p]]
  for i in range(n):
   if p!=i and a[i][j]:a[i]=[x-a[i][j]*y for x,y in zip(a[i],a[p])]
  p+=1
 return p,det,[row[m:]for row in a]
rows=[];ranks=[];labels=[]
V=[]
for j in range(5):
 U=[eye(i)for i in range(4)]
 if j==4:U=[[F(2),F(1),F(1),F(1)]]+[[F(1)]+[F(i==k)+F(1,3)for i in range(3)] for k in range(3)]
 elif j:U[0][j]=U[j][0]=F(3,4);U[0][0]=U[j][j]=F(5,4)
 for i,x in enumerate(U):
  for l,y in enumerate(U):assert sum(x[k]*y[k]*(-1 if k==0 else 1)for k in range(4))==(-1 if i==0 else 1)*(i==l)
 V.append(U[0]);a,b,c=[wedge(z,U[0]) for z in U[1:]]
 off=[[-2*t for t in tidal(x,y)] for x,y in ((a,b),(a,c),(b,c))]
 off+=[[x-y for x,y in zip(tidal(t,t),tidal(a,a))]for t in (b,c)]
 if j==0:trace=[sum(s)for s in zip(*[tidal(t,t)for t in (a,b,c)])]
 for k in [[0,1,2,3,4],[0,1,2,3,4],[0,1,2,4],[0,1,2],[0,1]][j]:
  rows.append(off[k]);labels.append('U'+str(j)+' · '+str(k+1))
 ranks.append(solve(rows)[0])
rows.append(trace);labels.append('trace')
rank,det,inv=solve(rows);ranks.append(rank)
assert ranks==[5,10,14,17,19,20] and det==-F(9685512225,4194304)
for i,row in enumerate(inv):
 for j,col in enumerate(zip(*rows)):assert sum(x*y for x,y in zip(row,col))==(i==j)
norm=[sum(map(abs,row)) for row in inv]
u=norm.index(max(norm));adversary=[int(x>0)-int(x<0)for x in inv[u]]
assert sum(x*y for x,y in zip(inv[u],adversary))==max(norm)
print('Ranks',ranks,'determinant',det,'inverse infinity norm',max(norm),'attained on row',u)
Path('compass.json').write_text(json.dumps(dict(V=V,labels=labels,columns=cols,ranks=ranks,det=det,rows=rows,inv=inv,norm=norm,attack=adversary),default=str,separators=(',',':'))+'\n')
