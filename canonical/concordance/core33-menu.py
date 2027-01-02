from itertools import combinations
from math import comb
E=[22,41,73,134,97,146,148,104];U=[230,217,185,118,110,157,155,103]
AXES=[31295,1343,17669,64700,14911,34492,13637,36025,13616,14982,37992,64616,28739,14652,7237,17887]
def p(n):return n.bit_count()&1
def mv(rows,x):
 out=0
 for i,r in enumerate(rows):
  if x>>i&1:out^=r
 return out
def solve(rows,y,n):
 a=[r|((y>>i&1)<<n) for i,r in enumerate(rows)]
 for i in range(n):
  j=next(j for j in range(i,n) if a[j]>>i&1)
  a[i],a[j]=a[j],a[i]
  for j in range(n):
   if i!=j and a[j]>>i&1:a[j]^=a[i]
 return sum((r>>n&1)<<i for i,r in enumerate(a))
dual=[solve(AXES,1<<i,16) for i in range(16)]
def inv(rows,z):
 return solve(rows,z>>8,8)|(solve(rows,z&255,8)<<8)
ps=list(combinations(range(16),2));J=[];A=B=0
for rows in (E,U):J.append(sum(p(dual[i]&inv(rows,dual[j]))<<k for k,(i,j) in enumerate(ps)))
common=J[0]&J[1];assert common.bit_count()==43
for k,(i,j) in enumerate(ps):
 e=J[0]>>k&1;u=J[1]>>k&1
 if e and u:
  c=4-(i^j).bit_length();v=c&1;w=c>>1
 elif e:v=0;w=1
 else:v=1;w=0
 A|=v<<k;B|=w<<k
print('A,B,J_E,J_U',*[hex(x) for x in [A,B,*J]])
assert [hex(x)[2:] for x in [A,B,*J]]==["a7fff79e527f8ca374d0a4d8cb6c09","5800086000000204c02c0320349076","58840861ad80735ccb2f5b673e93fe","588409f3ad99797bcb03d8c70a038b"]
for f in range(4):
 a=A^(J[0] if f&1 else 0);b=B^(J[1] if f&2 else 0)
 zero={pair for k,pair in enumerate(ps) if not (a|b)>>k&1}
 t=sum(all(e in zero for e in combinations(x,2)) for x in combinations(range(16),3))
 assert t==0
 print('shift',f,'zero edges',len(zero),'zero triangles',t)
for t in range(8,15):
 d=120-comb(16-t,2);e=max(0,238-2*d);m=t
 while comb(m,t)<2**e:m+=1
 assert m==t or comb(m-1,t)<2**e
 print(t,d,e,m)
