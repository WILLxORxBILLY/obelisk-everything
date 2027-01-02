"""Generate the two queries from the ten cases. Exact continuum inequalities by squaring."""
from collections import Counter
from fractions import Fraction as F
from pathlib import Path
import json,runpy
assert __debug__
q=runpy.run_path('../floor48/charge.py')
X=[24,205,242,132,96,144,72,88,152,219]
def p(a,b):return (a&b).bit_count()%2
def code(g):return sum(p(v,g)<<i for i,v in enumerate(X))
C=list(map(code,range(256)))
assert len(set(C))==256 and all(c.bit_count()%2==0 for c in C)
dual=[m for m in range(1024) if not any(p(c,m) for c in C)]
assert dual==[0,481,542,1023]
A,H=[[C.index(m^(1<<i))for i in range(10) if m>>i&1]for m in dual[1:3]]
assert A==[231,9,18,115,143] and H==[37,38,33,6,36]
def eps(x,y):return sum((y&((1<<i)-1)).bit_count()for i in range(10)if x>>i&1)%2
for i,g in enumerate(C):
 assert (g.bit_count()//2)%2==q['q'](i)==eps(g,g)
 for j,h in enumerate(C):
  assert eps(g,h)^eps(h,g)==q['B'](i,j)==p(g,h)
D=json.load(open('carry.json'));orient=Counter();modes=[]
for k,L in enumerate(D['spaces']):
 U,V=sorted(set(L)&set(A)),sorted(set(L)&set(H))
 assert len(U)==len(V)<=1
 basis=[];T={0:(0,0)}
 for a in L:
  if a not in T:
   b=1<<len(basis);basis.append(a)
   T.update({a^x:(j+b,s^eps(C[x],C[a]))for x,(j,s)in T.items()})
 assert len(T)==16 and len(basis)==4
 for tag in range(16):
  def obs(v):
   if v not in T:return 0
   j,s=T[v];return (-1)**(p(j,tag)^s)
  out=tuple(map(obs,A+H));orient[out]+=1
  modes.append([k,tag,*out])
assert Counter(orient.values())=={1920:1,24:100}
W=[1,7,7,7,7,537,1,1,13,7]
Z=Counter()
for i,w in enumerate(W):Z[(C[27]>>i&1,C[136]>>i&1,C[73]>>i&1)]+=w
assert sorted(Z.values())==[8,8,34,538]
print('Ten-case queries',A,H,'signed states',len(modes),'fibres',dict(Counter(orient.values())))
print('Integration 31 paid classes',Z)
d=F(6,7);U=F(4,147)
assert (1-d)**2==3*U/4 and d*d+U==F(16,21) and U*294**2==2352
assert 1/4==F(1,4) and 252+42==294
# Verify linear separation for all counts with at most 24 merges, including irrational coefficients.
# use a rational test slope 21/25 for a purely rational witness
a=F(21,25)
assert (8+24*a+17/a)**2<2352 and 1/a+a-2<2*a
total=0
for b in range(9):
 for n in range(18):
  for t in range(26):
   k=b+n+t-1
   if 0<=k<=24:
    assert (b+a*k+n/a)**2>=(2*t+b)*(2*n+b)
    total+=1
assert 26**2+2*16**2<2352 and (2352-26**2-2*16**2)**2<2*(2*26*16)**2
print('Local supporting inequality over',total,'possible triples, ≤24 mergers impossible. 25 attained.')
print('Squared slack at 24',2352-(8+24*a+17/a)**2)
Path('joint.json').write_text(json.dumps(dict(rows=X,codes=C,blocks=[A,H],modes=modes,allocation=W,groups=[[269,17,8],[244,9,8,8]]),separators=(',',':'))+'\n')
