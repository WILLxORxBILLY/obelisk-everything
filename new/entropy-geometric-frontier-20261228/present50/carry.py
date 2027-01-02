"""Transport a blind return address, using the eight original actors. No solver or floats."""
from collections import Counter
from itertools import product
from pathlib import Path
import json,sys
sys.path.insert(0,'../floor48')
from charge import B,q,I,turn
assert __debug__
D=json.loads(Path('../signal49/panels.json').read_text())
V=range(256); S=sorted(x for x in V if x and not q(x))
H=set(map(int,json.loads(Path('../signal49/hidden.json').read_text())['hidden']))
assert len(H)==100 and H<=set(S)
C=[bytes(B(i,x)for x in V)for i in V]
F=[bytes(turn(i,x)for x in V)for i in I]
def span(p):
 r={0}
 for x in p:r|={y^x for y in r}
 return tuple(sorted(r))
def generate():
 A=[[(0,)]]
 for d in range(4):
  L=set()
  for p in A[-1]:
   for x in S:
    if x not in p and all(not C[x][y]for y in p):
     L.add(tuple(sorted((*p,*(x^y for y in p)))))
  A.append(sorted(L))
 return A
def transport(objects,images):
 ix={x:i for i,x in enumerate(objects)}
 return [[ix[tuple(sorted(g[y]for y in x))]for g in images]for x in objects]
def bfs(T,v):
 dis={v:0};todo=[v]
 for x in todo:
  for i,y in enumerate(T[x]):
   assert T[y][i]==x
   if y not in dis:todo.append(y);dis[y]=dis[x]+1
 assert len(todo)==len(T)
 return [dis[j]for j in range(len(T))]
spaces=generate()
assert [len(a)for a in spaces]==[1,135,1575,2025,270]
for rank,a in enumerate(spaces[1:],1):
 PT=transport(a,F)
 print('Singular dimension',rank,'single orbit',len(a),'diameter from first',max(bfs(PT,0)))
P=spaces[-1]
masks=[sum(1<<x for x in p if x)for p in P]
def cover(R,rem,r=()):
 if not rem:yield tuple(sorted(r));return
 bit=rem&-rem
 for i in R:
  if masks[i]&bit:yield from cover([j for j in R if not masks[i]&masks[j]],rem^masks[i],r+(i,))
L=sorted(cover(range(len(P)),sum(1<<x for x in S)))
assert len(set(L))==len(L)==1920
start=tuple(sorted(P.index(tuple(p))for p in D['spread']))
basis=L.index(start)
LT=transport(L,list(zip(*PT)))
LD=bfs(LT,basis);PD=bfs(PT,start[0])
tag={x:i for i,j in enumerate(start)for x in P[j] if x}
assert set(tag)==set(S)
colors=[PD[i]%2 for i in range(len(P))]
assert sum(colors)==135
assert all(colors[i]!=colors[j]for i,row in enumerate(PT)for j in row)
assert all(len({colors[j]for j in row})==1 for row in L)
inter=Counter(len(set(start).intersection(row))for row in L)
assert inter==Counter({0:1520,1:315,3:84,9:1})
print('Plane halves',sum(colors),len(colors)-sum(colors),'spread intersection sizes and counts',sorted(inter.items()))
for k in V[1:]:
 assert any(x^k in tag and tag[x]!=tag[x^k]for x in S)
print('Spreads',len(L),'single orbit, distances from Report 49',sorted(Counter(LD).items()))
print('Opening labels',start,'hidden slice sizes',[len(H.intersection(P[j]))for j in start])
def frame(U):
 # First two original actors hit. Pair their functionals on U to derive k1,k2.
 w1,w2=I[:2]
 assert C[w1][w2]
 U0=[x for x in U if not C[w1][x]and not C[w2][x]]
 r=U0[1:3]
 assert span(r)==tuple(U0)
 k1=w1^next(x for x in U if not C[w1][x]and C[w2][x])
 k2=w2^next(x for x in U if C[w1][x]and not C[w2][x])
 t=[w1,w2,k1,k2,k1^r[0],k1^r[1]]
 assert all(q(x) for x in t) and len(span(t))==64
 assert span([w1^k1,w2^k2,*r])==U
 return t
def prod(a,b):
 assert q(a) and q(b) and C[a][b]
 return a^b
def branch(t,b):
 w1,w2,k1,k2,e,f=t
 if not b&1:return [k1,e,f],0
 k3=prod(k1,k2)
 if not b&2:return [k2,prod(k3,e),prod(k3,f)],3
 return [k3,prod(k2,e),prod(k2,f)],3
def check(t,U):
 w1,w2,k1,k2,e,f=t
 table=[branch(t,i)for i in range(4)]
 assert span([w1^k1,w2^k2,k1^e,k1^f])==U
 for z in S:
  b=C[w1][z]+2*C[w2][z]
  r,hits=table[b]
  assert len(r)==3 and hits<=3
  assert (not any(C[x][z]for x in r))==(z in U)
 return table
frames=[frame(p)for p in P]
menus=[]
for i,t in enumerate(frames):
 menus.append(check(t,P[i]))
 for j,f in enumerate(F):
  check([f[x]for x in t],P[PT[i][j]])
print('All',len(P)*len(S),'adaptive decisions plus',8*len(P)*len(S),'after one transported turn. Six registers, five reads, at most three extra hits.')
def chain(base):
 # Current subgroup generators. Permutations act on all 256 grade values.
 gen=F;id=bytes(V);out=[]
 for a in base:
  reps={a:id};todo=[a]
  for x in todo:
   for g in gen:
    y=g[x]
    if y not in reps:todo.append(y);reps[y]=reps[x].translate(g)
  inv={y:bytes(sorted(V,key=t.__getitem__))for y,t in reps.items()}
  gen=sorted({reps[x].translate(g).translate(inv[g[x]])for x in reps for g in gen}-{id})
  out.append(len(reps))
 assert not gen
 return out
order=chain(I)
raw=chain(frames[start[0]]+I)
assert order==[120,56,27,10,8,4,3,2]
from math import prod as mul
assert mul(order)==mul(raw)==348364800 and mul(raw[:6])==174182400
print('Group order',order,mul(order),'ordered charged registers',raw[:6],mul(raw[:6]))
data=dict(actors=I,S=S,hidden=sorted(H),spaces=P,planeNext=PT,planeDistance=PD,
 spreads=L,opening=basis,spreadNext=LT,spreadDistance=LD,tags=tag,half=colors,frames=frames,menus=menus,chain=order,rawChain=raw)
Path('carry.json').write_text(json.dumps(data,separators=(',',':'))+'\n')
