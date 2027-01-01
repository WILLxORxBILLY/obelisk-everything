"""Six projective phases from the actual signed triples. All cap decisions rational."""
from fractions import Fraction as F
from pathlib import Path
import json
assert __debug__
def times(q,x):return tuple(q*v for v in x)
def rot(x):return x[1:]+x[:1]
def M(x):return tuple(sum(x)-a for a in x)
def K(x,y):
 a,b=M(x),M(y)
 return tuple(2*(a[i]*b[j]-a[j]*b[i]) for i,j in [(1,2),(2,0),(0,1)])
def r2(x):
 a,b,c=x
 return a*a+b*b+c*c-a*b-b*c-c*a
def legal(x):return 0<sum(x) and sum(x)**2<=r2(x)<=1
def gate(x,y):
 v=K(x,y)
 assert legal(v)
 return v
p=(1,0,0);q=times(F(1,21),(20,5,-4))
b=F(8,21)
S=[None]*6
for i in range(0,6,2):
 u=gate(p,q)
 for _ in range(2):
  w=gate(p,gate(u,q))
  assert w==times(b,u)
  u=w
 S[i]=u
 p,q=rot(p),rot(q)
for i in range(1,6,2):S[i]=gate(S[(i+1)%6],S[i-1])
g=32*F(16,21)*F(6,7)*b**6
assert 0<g<1<g/b**3
peer=json.loads(Path('hex-peer.log').read_text())
rows=[];hit=[]
for i,x in enumerate(S):
 out=[]
 for j,y in enumerate(S):
  z=K(x,y)
  k=(i-1)%6 if legal(z) else -1
  assert (k>=0)==((i-j)%6==2)==peer['rows'][6*i+j]['legal']
  if k>=0:assert z==times(g**(i%2),S[k])
  else:assert sum(z)<=0 or sum(z)**2>r2(z)
  out.append(int(k>=0))
  rows.append([i,j,str(sum(z)),str(r2(z)),k])
 hit.append(out)
print('36 pairs agree with real peer guards and six exact outputs modulo scale')
print('g',g,'r^2',r2(S[0]),r2(S[1]))
# First 20 feedback steps also computed with actual fractions.
def walk(n):
 phase=[(-i)%6 for i in range(5)]
 e=[0]*5
 for i in range(5,n):
  j=phase[-1]
  assert hit[j][phase[-5]]
  phase.append((j-1)%6)
  e.append(e[-1]+e[-5]+j%2)
  assert phase[-1]==(-i)%6
  if i>=10:assert e[i]>e[i-6]
 return e
e=walk(513)
xs=[S[-i%6] for i in range(5)]
for i in range(5,25):
 xs.append(gate(xs[-1],xs[-5]))
 assert xs[-1]==times(g**e[i],S[-i%6])
print('Direct chronological products',len(xs)-5,'initial exponents',e[:16])
print('Exponent at index 512',e[512])
L=['model Hex { case 6 }']
def read(label,values):L.append('read '+label+' = ['+','.join(map(str,values))+']')
for j in range(2):read('g'+str(j),[(i%3>>j)&1 for i in range(6)])
read('sheet',[i//3 for i in range(6)])
for j in range(6):read('p'+str(j),[x[j]for x in hit])
L.extend(['refute covers([g0,g1],sheet)','refute derive([g0,g1],sheet)',
 'prove covers([g0,g1,p0,p1,p2],sheet)','prove derive([g0,g1,p0,p1,p2],sheet)',
 'refute covers([g0,g1,p0,p1],sheet)'])
for i in range(3):L.append(f'prove force([g0,g1],{i},sheet,"free")')
Path('Hex.obl').write_text('\n'.join(L)+'\n')
Path('hex.json').write_text(json.dumps(dict(stock=[list(map(str,x)) for x in S],g=str(g),pairs=rows,exponents=list(map(str,e))),separators=(',',':'))+'\n')
