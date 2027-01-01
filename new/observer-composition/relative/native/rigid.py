"""Independent reconstruction and unrestricted fixed-contact certification."""
from witness import *
from collections import Counter
from sympy import Matrix, eye,zeros
BB=[[B(x,y)for y in range(256)]for x in range(256)]
def B(x,y):return BB[x][y]
choices=[i*10+j for i,j in product(range(8),repeat=2) if i!=j]
pairs=[i*10+j for i,j in combinations(range(8),2)]
def init(b):return tuple(tuple(v)for v in zip(*(load(b,*u)for u in domain)))
def step(r,p):
 i,j=divmod(p,10)
 return r[:j]+(tuple(y^x*B(x,y)for x,y in zip(r[i],r[j])),)+r[j+1:]
def run(r,w):
 for p in w:r=step(r,p)
 return r
def read(r,p):
 i,j=divmod(p,10)
 return tuple(B(x,y)for x,y in zip(r[i],r[j]))
def diff(t):return tuple(x-y for x,y in zip(t,t[4:8]))
def mounts(key):
 r=init(banks[key]);w,taps,weights,goal=common[key]
 target=run(r,w);raw=[read(target,p)for p in taps];odd=list(map(diff,raw))
 candidates=Counter(); decoded=[];maxrank=0;count=[0]*9
 for single in [r]+[step(r,p)for p in choices]:
  m=Matrix([diff(read(single,p)) for p in pairs])
  maxrank=max(maxrank,m.rank())
  assert m.rank()<m.col_join(Matrix([s,C(s)])).rank()
 assert maxrank==3
 for moves in product(choices,repeat=2):
  out=run(r,moves)
  for j in range(9):
   if all(z[j]==v[j] for z,v in zip(out,target)):count[j]+=1
  ix={}
  for p in pairs:ix.setdefault(diff(read(out,p)),[]).append(p)
  # Solve the two decoded column equalities for the last two rows given the first (E)
  # or the first and last given the second (U). Includes repeated contacts.
  for x in ix:
   if key=='E':
    a=x;c=tuple(i+j-k for i,j,k in zip(x,s,C(s)));b=tuple(2*i+2*j-k for i,j,k in zip(a,c,s))
   else:
    b=x;a=tuple(-i-2*j for i,j in zip(C(s),x));c=tuple(i+j-k for i,j,k in zip(C(s),x,s))
   if a in ix and b in ix and c in ix:
    assert Matrix(weights)*Matrix([a,b,c])==Matrix([s,C(s)])
    decoded.extend([list(moves),list(t)] for t in product(ix[a],ix[b],ix[c]))
  # Histogram of Cartesian triples by which complete launch columns survive, in raw odd rows.
  sig=[Counter(sum((u==v)<<j for j,(u,v) in enumerate(zip(vv,x))) for vv in (diff(read(out,p)) for p in pairs))for x in odd]
  for i,j,k in product(*sig):candidates[i&j&k]+=sig[0][i]*sig[1][j]*sig[2][k]
 assert decoded==[[w,taps]],decoded
 assert sum(candidates.values())==56**2*28**3
 remaining=[sum(c for x,c in candidates.items() if x&i==i)for i in range(16)]
 assert remaining[15]==1
 sm=next(l for l in sorted(range(16),key=lambda a:a.bit_count())if remaining[l]==1)
 print(key,'decoded unique',decoded,'one-write max rank',maxrank,'full roster per launch',count,'shortest full-response odd panel mask',sm,'numbers',remaining)
 return dict(solution=decoded[0],full=count,raw_odd_remaining=remaining,maxrank=maxrank)
def classify():
 # Orthogonal odd-sector projection onto a signed deterministic partition.
 J=Matrix([C(v)for v in eye(4).tolist()]).T
 assert J.T==-J and J*J==-2*eye(4)
 K=Matrix.diag(1,1,-1,-1)
 vec=[Matrix(a)for a in product([-1,0,1],repeat=4)if next((x for x in a if x),0)==1]
 Q=Matrix([s,C(s)]);P=Q.T*Matrix.diag(2,1)*Q/6
 assert P*P==P and J*P==P*J and P*K!=K*P
 assert [list(v) for v in vec if P*v==v]==[s]
 good=[];count=0
 for x,y in combinations(vec,2):
  if any(a*b for a,b in zip(x,y)): continue
  count+=1;A=x*x.T/x.dot(x)+y*y.T/y.dot(y)
  if J*A!=A*J:continue
  assert K*A==A*K
  good.append([list(x),list(y)])
 assert len(good)==4
 print('Disjoint signed pairs',count,'preserving C',good)
 return dict(tested=count,real=good)
def group():
 # Act on the four primitive odd columns in oriented line order.
 def odd(m):
  out=zeros(4,4)
  for i,v in enumerate(basis):
   q=tuple(int(r%3) for r in m*Matrix(v))
   if q in basis:out[basis.index(q),i]=1
   else:out[basis.index(neg(q)),i]=-1
  return out
 H=odd(Matrix([[1,1],[1,-1]])); Z=odd(Matrix.diag(1,-1));S=odd(Matrix([[1,1],[0,1]]));R=H*Z
 J=R+R**3
 assert J==Matrix([C(v)for v in eye(4).tolist()]).T
 gl=[odd(m)for m in (Matrix(2,2,q) for q in product(range(3),repeat=4)) if m.det()%3]
 def gen(m):
  a={tuple(eye(4))};b=list(a)
  while b:
   t=Matrix(4,4,b.pop())
   for h in m:
    z=tuple(h*t)
    if z not in a:a.add(z);b.append(z)
  return a
 g=gen([H,Z,S]);h=gen([H,Z])
 assert len(g)==48 and g==set(map(tuple,gl)) and len(h)==16
 assert h=={tuple(m)for m in gl if m*J==J*m}
 assert not any(m*J==-J*m for m in gl)
 roots=[S**i*J*S**(-i)for i in range(3)]
 assert sum(roots,zeros(4))==zeros(4)
 assert all(x*y+y*x==2*eye(4)for x,y in combinations(roots,2))
 K=[m for m in gl if all(m*j==j*m for j in roots)]
 assert len(K)==8 and sum(m*m==-eye(4)for m in K)==6
 assert {tuple(m*J*m.T)for m in gl}==set(map(tuple,roots))
 print('Signed odd GL2(3) orbit 3, stabilizer 16, simultaneous kernel Q8')
 # BFS in all nine clean-tail maps through the last excluded radius.
 labels=[(0,2),(1,2),(0,3),(1,3),(3,2),(2,3)]
 def letter(i,j,u):
  t=[1,2,u>>4,u&15]
  if t[i]%4!=t[j]%4:t[j]^=t[i]
  return 16*t[2]+t[3]
 perms=[bytes(letter(i,j,u)for u in range(256))for i,j in labels]
 start,goal=[bytes((x+5)*16+(y+9)for x,y in arr)for arr in [domain,[((x+y)%3,y)for x,y in domain]]]
 def ball(s,n):
  reached=front={s}
  for i in range(n):
   front={t.translate(g)for t in front for g in perms}-reached
   reached=reached|front
  return reached
 assert not ball(start,4)&ball(goal,3)
 print('No clean shear of length 7 in six-letter menu')
if __name__=='__main__':
 group()
 store('custody.json',json.dumps({k:mounts(k)for k in banks}|{'disjoint':classify()},sort_keys=True,indent=2,default=int)+'\n')
