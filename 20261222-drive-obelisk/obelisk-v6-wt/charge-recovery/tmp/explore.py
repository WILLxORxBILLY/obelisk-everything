from itertools import product
def m(u,v):
 s,z,x=u;t,w,y=v
 return (s^t^(z&y)^(x&y)^(z&w),z^w,x^y)
X=(0,0,1);Z=(0,1,0);Y=(0,1,1)
elts=list(product(range(2),repeat=3))
def auto(x,z):
 vals=[(0,0,0),x,z,m(x,z)]
 return dict(zip(elts,vals+[(a^1,b,c) for a,b,c in vals]))
def comp(f,g):return {u:f[g[u]] for u in elts}
for i,j,k,b in product(range(2),repeat=4):
 f=auto(X,(b,1,1));g=auto((i,1,k),(j,0,1))
 words={'':auto(X,Z)}
 for depth in range(1,12):
  words={w+c:comp(u,v) for w,u in words.items() for c,v in zip('FG',[f,g])}
  H=[w for w,h in words.items() if h[Z]==Z and h[X][1:]==Y[1:]]
  if H:
   print(i,j,k,b,depth,' '.join(H[:4]));break
