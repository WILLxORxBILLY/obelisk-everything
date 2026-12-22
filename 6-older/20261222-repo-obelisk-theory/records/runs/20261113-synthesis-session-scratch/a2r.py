from fractions import Fraction as F
n=6;beta=2
w=lambda i:F(2*n-2*i-1,2*n)**beta
P=[(i,j) for i in range(n) for j in range(i+1)]
pD=lambda i:w(i)*F(2*(i+1),2*i+1); qD=lambda i:w(i+1)*F(2*(i+1),2*i+3)
k={}
for (i,j) in P:
  a=F(1,2) if i==j else F(1)
  for y,r in [((i+1,j),pD(i) if i+1<n else 0),((i-1,j),qD(i-1) if i>0 else 0),((i,j+1),F(1)),((i,j-1),F(1))]:
    if y in P: k[((i,j),y)]=r/a
cnt={x:(F(1,2) if x[0]==x[1] else 1)*F(2*x[0]+1,2) for x in P}
pi={x:cnt[x]/w(x[0]) for x in P}
print(all(k[(x,y)]*pi[x]==k[(y,x)]*pi[y] for (x,y) in k))
