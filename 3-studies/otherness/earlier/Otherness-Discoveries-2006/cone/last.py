"""Find an exact integer pair invisible up to order n+1. Only standard Python."""
from math import lcm,gcd
import json,os
from pathlib import Path
os.chdir(Path(__file__).resolve().parent)
def primitive(row):
 g=gcd(*row)
 return [a//g for a in row] if g>1 else row
def build(n):
 sites=[(s,i,j) for s in (0,1) for i in range(n) for j in range(n) if (j<=i if s==0 else i<=j)]
 N=len(sites)
 assert N==n*(n+1)
 D=lcm(*range(1,2*n,2))
 edges=[]
 for u,(s,i,j) in enumerate(sites):
  for a,b,c in [(i-1,j,2*i*D//(2*i+1)),(i+1,j,(2*i+2)*D//(2*i+1)),(i,j+1,D),(i,j-1,D)]:
   if (s,a,b) in sites:edges.append((u,sites.index((s,a,b)),(1+(i==j))*c))
 # Integer matrices M=D L and P=2 R
 def adj(z):
  out=[0]*N
  for i,j,r in edges:out[i]+=r*(z[j]-z[i])
  return out
 def fwd(z):
  out=[0]*N
  for i,j,r in edges:out[i]-=r*z[i];out[j]+=r*z[i]
  return out
 P=[[int(i==k)+int(j==k) for _,i,j in sites] for k in range(n)]
 A=P
 piv={};ranks=[]
 for k in range(n+3):
  for a in A:
   u=a.copy()
   for i in range(N):
    if u[i]==0:continue
    if i not in piv:piv[i]=u;break
    b=piv[i];g=gcd(u[i],b[i]);x=b[i]//g;y=u[i]//g
    u=primitive([x*s-y*t for s,t in zip(u,b)])
  ranks.append(len(piv));assert len(piv)==min(N,n+k*(n-1))
  if k==n+1:
   free,=set(range(N))-set(piv);v=[0]*N;v[free]=1
   for i in sorted(piv,reverse=True):
    b=piv[i];a=-sum(x*y for x,y in zip(b,v));c=b[i]
    v=[t*c for t in v];v[i]=a;v=primitive(v)
  A=[primitive(adj(a)) for a in A]
 frames=[]
 def sense(row):return [sum(a*b for a,b in zip(m,row)) for m in P]
 for k in range(n+3):
  z=sense(v)
  assert (not any(z))==(k<n+2)
  frames.append({'v':list(map(str,v)),'probe':list(map(str,z))})
  v=primitive(fwd(v))
 print(n,N,ranks,'max digits',max(len(t) for u in frames for t in u['v']),flush=True)
 return dict(n=n,D=D,sites=sites,ranks=ranks,frames=frames)
data=[]
for n in range(2,11):
 data.append(build(n))
 Path('exact.json').write_text(json.dumps(data,separators=(',',':'))+'\n')
