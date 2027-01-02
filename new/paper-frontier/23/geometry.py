"""Independent E8 lift and exact exterior character, no character-table library."""
import json,math
from functools import reduce
from operator import xor
assert __debug__
I=range(8)
e=[1<<i for i in I]
rows=[22,41,73,134,97,146,148,104]
def dot(a,b):return (a&b).bit_count()%2
def act(M,x):return reduce(xor,(M[i] for i in I if x&e[i]),0)
def B(x,y):return dot(act(rows,x),y)
def q(x):return (x.bit_count()+sum(dot(x,rows[i]&(e[i]-1)) for i in I if x&e[i]))%2
X=range(256)
A=list(filter(q,X))
assert len(A)==120 and all(act(rows,rows[i])==e[i] for i in I)
parent=[-1,0,0,2,0,4,5,6]
C=[[2*(i==j)-int(i==parent[j] or j==parent[i]) for j in I] for i in I]
def basis(v):
 if len(v)==8:return v
 for x in A:
  if all(B(x,a)==-C[len(v)][j] for j,a in enumerate(v)):
   out=basis(v+[x])
   if out:return out
def pair(x,y):return sum(a*b for a,b in zip(x,y))
def dual(x):return [pair(x,y) for y in C]
def det(m):
 a=[list(row) for row in m];s=t=1
 for i in range(len(m)):
  k=next(k for k in range(i,len(m)) if a[k][i])
  a[i],a[k]=a[k],a[i]
  if k!=i:s=-s
  for j in range(i+1,len(m)):
   for l in range(i+1,len(m)):
    v=a[j][l]*a[i][i]-a[j][i]*a[i][l]
    assert v%t==0
    a[j][l]=v//t
  t=a[i][i]
 return s*t
v=basis([])
assert all(det([r[:i] for r in C[:i]])>0 for i in range(1,9)) and det(C)==1
roots=[tuple(int(i==j) for j in I) for i in I]
for x in roots:
 for i,a in enumerate(dual(x)):
  y=tuple(b-a*(i==j) for j,b in enumerate(x))
  if y not in roots:roots.append(y)
def neg(x):return tuple(-a for a in x)
def mask(x):return act(v,sum(e[i]*(x[i]%2) for i in I))
r={mask(x):x for x in roots if min(x)>=0}
assert len(roots)==240 and sorted(r)==A and all(r[mask(x)] in (x,neg(x)) for x in roots)
def lift(M):
 L=[]
 for j,a in enumerate(v):
  x=r[act(M,a)]
  if j and pair(dual(x),L[parent[j]])==1:x=neg(x)
  assert [pair(dual(x),y) for y in L]==C[j][:j]
  L.append(x)
 return L
def exterior(M):
 L=lift(M)
 s=det(L)
 assert abs(s)==1
 return s,sum(L[i][i]*L[j][j]-L[i][j]*L[j][i] for i in I for j in range(i))
def compute():
 masses={};sizes={};cc=[];muls={}
 for line in open('counts.txt'):
  if line.startswith('sector'):
   _,a,b,c=line.split()
   sizes[int(a)]=int(b)
  if line.startswith('class'):
   _,n,f,M=line.split(maxsplit=3)
   M=json.loads(M);f=int(f)
   assert f==sum(act(M,x)==x for x in X)
   s,w=exterior(M)
   cc.append([int(n),f,s,w])
  if line.startswith('row'):
   _,z,j,m,d=line.split(maxsplit=4)
   z=int(z);j=int(j);d=json.loads(d)
   assert sum(x*x for x,y in d)==sizes[z] and sum(x*y for x,y in d)==256**j
   assert sum(x*x for x,y in d if y)==int(m)
   masses[z,j]=int(m);muls[z,j]=d
 N=sizes[0];E=256*N
 assert N==348364800 and sum(n for n,*_ in cc)==N
 print('basis',v,'orientation',N,'signed',E)
 for a in e:
  assert exterior([b^a*B(a,b) for b in e])==(-1,14)
 polys=[]
 for t in [0,1]:
  assert sum(n*w*w for n,f,s,w in cc)==N
  p=[sum(n*s**t*w for n,f,s,w in cc if f==2**i) for i in range(9)]
  u=[sum(b*(2**j)**i for i,b in enumerate(p)) for j in range(8)]
  assert all(b%N==0 for b in u)
  print('twist',t,'coefficients',p,'multiplicities',[b//N for b in u])
  polys.append(p)
 coeff=[28]
 for root in (-2,-1,1,2,4,8,16,32):
  coeff=[a-root*b for a,b in zip([0]+coeff,coeff+[0])]
 assert polys[1]==coeff
 assert sum(x*4**i for i,x in enumerate(polys[0]))==N
 assert all(sizes[z]==h for z,h in [(0,N),(1,2903040),(9,2580480)])
 table=[]
 for k in range(16):
  j=(k-1)//2
  if k==0:g=h=1
  elif k%2:g=masses[0,j];h=g*256
  else:
   g=max(N//sizes[z]*masses[z,j] for z in sizes)
   h=sum((N//sizes[z])**2*masses[z,j] for z in sizes)
  table.append([k,N-g,E-h])
  print('calls',k,'grade deficit',N-g,'signed deficit',E-h)
 assert table[11:14]==[[11,784,256*784],[12,0,784],[13,0,0]]
 for z,j in [(0,5),(0,6),(1,5),(9,5)]:
  print('regular copies on support',z,j,min(y//x for x,y in muls[z,j] if y))
  assert all(y>=max(N//sizes[z],16)*x for x,y in muls[z,j] if y)
 return dict(basis=v,roots=r,polys=polys,table=table,mass=[[masses[z,j] for j in range(8)] for z in sizes])
if __name__=='__main__':compute()
