"""Authenticate the six product laws and startup by literal signed K multiplication."""
from fractions import Fraction as F
from pathlib import Path
import sys,json
sys.path.insert(0,str(Path(__file__).resolve().parent))
from closure import choices,menu,N,T
assert __debug__
def M(x):return [sum(x)-a for a in x]
def K(u,v):
 x,y=M(u),M(v)
 return tuple(2*(x[i]*y[j]-x[j]*y[i])for i,j in [(1,2),(2,0),(0,1)])
def r(x):
 a,b,c=x
 return a*a+b*b+c*c-a*b-b*c-c*a
def scale(z,u):return tuple(a*z for a in u)
def rot(x):return x[1:]+x[:1]
def orient(x,y):
 z=K(x,y);assert sum(z)
 return (z,0) if sum(z)>0 else (K(y,x),1)
rays={i:tuple(F(i==j)for j in N)for i in N}
for i in T:
 x,y=choices(i)[0];rays[i]=orient(rays[x],rays[y])[0]
assert all((sum(v),r(v))==((1,1)if i in N else(2,16))for i,v in rays.items())
rules={}
for i in N+T:
 for a,b in choices(i):
  x,y=rays[a],rays[b];z,swap=orient(x,y)
  assert z==scale(32 if a in T and b in T else 8 if i in N else 1,rays[i])
  assert K(y,x)==scale(-1,K(x,y))
  rules[a+b]=[i,swap]
print('Raw K orientation and gain rules',rules)
def trial(s,X):
 q=[]
 for c in s:
  if c!='*':q.append(X[c]);continue
  b=q.pop();a=q.pop();v,sw=orient(a,b)
  assert F(7,50)**2 < r(v) < F(9,10)**2
  assert 0<sum(v)**2<=r(v)<=1 and 64*r(v)>1
  q.append(v)
 assert len(q)==1
 return q[0]
def init():
 b=F(8,21);Q=tuple(F(x,21)for x in(20,5,-4))
 X={}
 for i in N:
  p=rays[i];z=orient(p,Q)[0]
  h=orient(p,z)[0];l=orient(h,z)[0]
  assert all(0<sum(v)**2<=r(v)<=1 and 64*r(v)>1 for v in(z,h,l))
  assert all(F(7,50)**2 < r(v) < F(9,10)**2 for v in(z,h,l))
  assert h==scale(b,p) and l==scale(b*b,p)
  X[i]=h;X[i.lower()]=l
  Q=rot(rot(Q))
 for s,rows in menu(1,2):
  try:h=trial(s,X)
  except AssertionError:continue
  break
 else:raise ValueError
 for t,rows in menu(1,0):
  try:l=trial(t,X)
  except AssertionError:continue
  break
 else:raise ValueError
 assert h==scale(2,l)==scale(1024*b**8,rays['A'])
 assert s=="AC*aBC*AB****" and t=="aACBAB**C****"
 assert 1<8*r(h)<2
 print('Initial scripts, top radius and low radius',s,t,h[0],l[0])
 return dict(high=s,low=t,rules=rules,top=str(h[0]))
if __name__=='__main__':Path('boot.json').write_text(json.dumps(init(),separators=(',',':'))+'\n')
