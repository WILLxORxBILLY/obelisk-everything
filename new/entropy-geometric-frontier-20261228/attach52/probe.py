"""Legal same-contact continuations on all three mixed pairs."""
from fractions import Fraction as F
from itertools import product
from pathlib import Path
import json
assert __debug__
D=json.load(open('../contact51/wires.json'))
V={a:tuple(map(F,v.split(',')))for a,v in D['leaves'].items()}
G=D['gates']
V.update({r['id']:tuple(map(F,r['value'].split(',')))for r in G})
def K(x,y):
 a,b=([sum(z)-v for v in z]for z in(x,y))
 return tuple(2*(a[i]*b[j]-a[j]*b[i])for i,j in ((1,2),(2,0),(0,1)))
def r(x):return sum(v*v for v in x)-sum(x[i-1]*v for i,v in enumerate(x))
def test(z):
 if not (sum(z)>0 and sum(z)**2<=r(z)<=1):return 0
 if r(z)<=F(1,64):return -1
 return 1
def check(short,u,v,t):
 # Every legal fixed-depth branch until the first different reply is common.
 if not t:return
 for i,j in product(range(len(u)),repeat=2):
  a,b=K(u[i],u[j]),K(v[i],v[j]);c,d=test(a),test(b)
  if min(c,d)<0:continue
  short[t]+=1
  assert c==d
  if t>1 and c:check(short,u+[a],v+[b],t-1)
H=V['A'][0]
assert F(1,2)<4*H*H<1
results=[]
for X,Y in [(0,13),(12,25),(24,1)]:
 assert V[X]==V[Y]
 l,t=G[X]['args']
 hi=V[t.upper()]
 assert l==G[Y]['args'][0].upper() and t.upper()==G[Y]['args'][1]
 def tup(i):return [V[v] for v in G[i]['args']]+[V[i]]
 cert=[0]*3
 check(cert,tup(X)+list(V[a]for a in 'ABCabc'),tup(Y)+list(V[a]for a in 'ABCabc'),2)
 for g in (X,Y):
  a,b,z=tup(g)
  assert K(a,b)==z
  m=K(a,hi);n=K(a,m);o=K(n,m)
  assert [test(u)for u in (m,n,o)]==[1,1,int(g==Y)]
  assert all(F(14,100)**2<r(u)<F(9,10)**2 for u in (m,n))
  assert (r(o)>F(12,10)**2 if g==X else F(15,100)**2<r(o)<F(16,100)**2)
  # Retain a drive-search probe at radius 8H^3 on the right axis.
  p=K(K(V[l],hi),hi)
  assert r(p)==(8*H**3)**2 and test(p)==1
  w=K(a,p)
  assert test(w)==int(g==Y)
  results.append(dict(gate=g,roles=G[g]['args'],ref=t.upper(),squares=list(map(lambda v:str(r(v)),[m,n,o,p,w])),verdict=test(o),counts=cert[1:]))
  print(g,G[g]['args'],[round(float(r(u))**.5,6) for u in(m,n,o,p,w)],test(o),cert[1:])
# The six orders of T and N test the exact positive ray identities in the text.
for i,j in [('C','A'),('A','B'),('B','C')]:
 a,b=V[i],V[j.lower()];v=K(a,b)
 assert K(a,v)==tuple(4*H*H*x for x in a)
 assert K(v,b)==tuple(4*H*H*x for x in b)
 assert K(v,v)==(0,0,0)
Path('probe.json').write_text(json.dumps(results,separators=(',',':'))+'\n')
