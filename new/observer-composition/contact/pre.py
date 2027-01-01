import sys
sys.path.insert(0,'../continuity')
from screen import *
g=Gate(8);B,T,q=g.B,g.T,g.q
H=[36,96,67,99,100];z=63
W=sorted(set(add(x)for i in range(6)for x in itertools.combinations(H,i)))
U=sorted(set(x^y for x in W for y in (0,128,16,144)))
O=[128];p={128:0}
for x in O:
 for h in H:
  y=T(h,x)
  if y not in O:p[y]=1^p[x];O.append(y)
words={}
def go(x,w):
 if len(w)==4:
  if B(x,H[4]):return
  w+=(4,)
 if len(w)==9:
  assert x==128
  words[w]=sum(a>b for j,a in enumerate(w)for b in w[j+1:] if 4 not in [a,b])%2;return
 for a in range(4):
  if w.count(a)<2 and B(x,H[a]):go(x^H[a],w+(a,))
go(128,())
def walk(w):
 x=128
 for a in w:yield x,a;x=T(H[a],x)
orig=set(pair for w in words for pair in walk(w))
my=lambda x:x^p[x]*z
def f(x,y):
 return add(((x>>i)&1)*((y>>i&1)^B(1<<i,y&((1<<i)-1))) for i in range(8))
def mul(a,b):
 r=Counter()
 for x,c in a.items():
  for y,d in b.items():r[x^y]+=c*d*(-1)**f(x,y)
 return {x:y for x,y in r.items()if y}
def norm(a):return tuple(sorted(a.items()))
def adj(a):return {x:(-1)**q(x)*y for x,y in a.items()}
def gate(z=63,P=100):
 return [mul({P:1},{0:1,h^z:(-1)**f(h,z)}) for h in H[:4]]
def product(w,Z=None):
 a={0:1}
 if Z is None:Z=gate()
 for i in w:
  if i!=4:a=mul(Z[i],a)
 return a
def proj(a):return norm({x:y*(1 if a[min(a)]>0 else -1)for x,y in a.items()})
