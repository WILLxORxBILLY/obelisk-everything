from fractions import Fraction as F
for n in (6,12,24):
  tot=F(0);last=F(0)
  for i in range(n):
    w=F(2*n-2*i-1,2*n)**2
    for j in range(i+1):
      a=F(1,2) if j==i else F(1)
      v=a*F(2*i+1,2)/n**3/w
      tot+=v
      if i==n-1: last+=v
  print(n,float(last/tot))
# A1/A2 balance check on small lattice with link factor w and place factor
def rates(n,mode,beta=2):
  P=[(i,j) for i in range(n) for j in range(i+1)]
  pD=lambda i:F(2*(i+1),2*i+1); qD=lambda i:F(2*(i+1),2*i+3)
  k={}
  for (i,j) in P:
    a=F(1,2) if i==j else F(1)
    nb=[]
    if (i+1,j) in P: nb.append(((i+1,j),pD(i),i))   # link index i
    if (i-1,j) in P: nb.append(((i-1,j),qD(i-1),i-1))
    if (i,j+1) in P: nb.append(((i,j+1),F(1),None))
    if (i,j-1) in P: nb.append(((i,j-1),F(1),None))
    for y,r,li in nb:
      r=r/a
      if mode=='A1' and li is not None:
        rf=F(li+1,n); r*= (1-rf)**beta
      if mode=='A2':
        r*=F(2*n-2*i-1,2*n)**beta
      k[((i,j),y)]=r
  return P,k
for mode in ('A1','A2'):
  n=5;P,k=rates(n,mode)
  cnt={x:(F(1,2) if x[0]==x[1] else 1)*F(2*x[0]+1,2) for x in P}
  pi=dict(cnt) if mode=='A1' else {x:cnt[x]/F(2*n-2*x[0]-1,2*n)**2 for x in P}
  ok=all(k[(x,y)]*pi[x]==k[(y,x)]*pi[y] for (x,y) in k)
  print(mode,ok)
