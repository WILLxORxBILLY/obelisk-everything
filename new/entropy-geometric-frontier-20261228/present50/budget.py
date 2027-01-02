"""Price full public/private curve using ATLAS maximal subgroup lists."""
import sys,json
from pathlib import Path
sys.path.insert(0,'../floor48')
from charge import B,q,I,turn,M
assert __debug__
D=json.loads(Path('carry.json').read_text())
S=D['S'];P=D['spaces'];half=D['half'];L=D['spreads']
R=range(256)
C=[bytes(B(i,x)for x in R)for i in R]
F=[bytes(turn(i,x)for x in R)for i in I]
G=[f.translate(F[0])for f in F[1:]]
A=D['planeNext'];Y=[[i for i in range(270)if half[i]==j]for j in (0,1)]
def clique(seq,n,hit):
 if not n:return []
 for j,x in enumerate(seq):
  v=clique([y for y in seq[j+1:]if hit(x,y)],n-1,hit)
  if v is not None:return [x]+v
W=clique(S,9,lambda a,b:C[a][b])
print('ovoid',W)
def chart(y):
 d=next(v for v in L if v[0]in y)
 sig={tuple(C[x][a]for a in W):x for x in R}
 assert len(sig)==256
 g={i:sig[tuple(int(len(set(P[i])&set(P[j]))==1)for j in d)]for i in y}
 assert set(g.values())==set(S)
 return g
charts=[dict(zip(S,S)),*map(chart,Y)]
LB=[[frozenset(charts[j+1][i]for i in d)for d in L if d[0]in Y[j]]for j in range(2)]
assert all(len(v)==960 for v in LB)
def linear_extend(D):
 p={0:0}
 for a,b in D.items():
  if a not in p:p.update({a^x:b^y for x,y in p.items()})
 assert len(p)==256 and all(p[x]==y for x,y in D.items()) and all(q(i)==q(p[i])for i in R)
 return bytes(p[i]for i in R)
gens=[(g,*[linear_extend({y:chart[A[A[i][j]][0]]for i,y in chart.items()})for chart in charts[1:]])for j,g in enumerate(G,1)]
identity=(bytes(R),)*3
def mult(u,v):return tuple(a.translate(b)for a,b in zip(u,v))
def inv(u):return tuple(bytes(sorted(R,key=a.__getitem__))for a in u)
def stab(gen,key,action):
 rep={key:identity};q=[key]
 for x in q:
  for g in gen:
   z=action(x,g)
   if z not in rep:
    rep[z]=mult(rep[x],g);q.append(z)
 invs={x:inv(h)for x,h in rep.items()}
 out={mult(mult(rep[x],g),invs[action(x,g)])for x in rep for g in gen}
 out.discard(identity)
 return len(q),list(out)
def orbits(gen,j):
 avail=set(S);obs=[]
 while avail:
  todo=[min(avail)];avail.remove(todo[0])
  for x in todo:
   for g in gen:
    z=g[j][x]
    if z in avail:avail.remove(z);todo.append(z)
  obs.append(set(todo))
 return obs
def desc(s,n,m,target):
 assert n==target,(s,n,target)
 O=[orbits(m,j)for j in range(3)]
 f=lambda v:sorted([len(a)for a in v])
 sizes=[f(obs)for obs in O]
 costs=[min(sum(len(o)for o in O[j+1]if d&o)for d in LB[j])for j in range(2)]
 print(s,n,sizes,costs)
 observed[n].append((sizes,costs))
 return sizes,costs
observed={i:[] for i in (120,135,960,1080,1120,1575)}
for j in range(3):
 action=lambda p,g:tuple(sorted(g[j][x]for x in p))
 m={}
 for n,p in [(120,(1,)),(135,(6,)),(960,tuple(sorted(W))),(1120,(1,2,3)),(1575,(6,9,15))]:
  if n==1575 and j:continue
  nn,m[n]=stab(gens,p,action)
  desc(j,nn,m[n],n)
 # Orbit sizes on nonzero vectors in the six-dimensional point quotient.
 pts={x for x in R if x and x<(x^6)and not C[6][x]}
 lens=[]
 while pts:
  todo=[min(pts)];pts.remove(todo[0])
  for x in todo:
   for g in m[135]:
    y=min(g[j][x],g[j][x]^6)
    if y in pts:todo.append(y);pts.remove(y)
  lens.append(len(todo))
 assert sorted(lens)==[28,35]
 # Parabolic / radical A8 acts on 28 quotient nonsingular points as on edges K8.
 e=6
 U=[x for x in M if not C[e][x]and x<(x^e)]
 assert len(U)==28
 K=tuple(clique(U,7,lambda a,b:C[a][b]))
 nn,t=stab(m[135],K,lambda p,g:tuple(sorted(min(g[j][x],g[j][x]^e)for x in p)))
 desc(j,nn*135,t,1080)
assert all(len(rows)==(1 if i==1575 else 3) and len(set(str(t)for t,_ in rows))==len(rows)
           for i,rows in observed.items())
assert all(min(sum(pair)for _,pair in rows)>=135 for rows in observed.values())
assert {i:min(min(pair)for _,pair in rows)for i,rows in observed.items()}=={
 120:135,135:65,960:9,1080:65,1120:108,1575:99}
# Explicit witnesses for all four branches.
start=L[D['opening']]
x=start[0]
family={i for i in range(len(P))if i==x or len(set(P[i])&set(P[x]))==1}
assert set(start)<=family and len(family)==65
assert set(start)<=set(Y[0]) and len(Y[0])==135
for cap in (9,64,65,134,135,269,270):
 bounds=[1920]
 if cap>=135:bounds.append(2)
 if cap>=270:bounds.append(1)
 for i,rows in observed.items():
  for _,pair in rows:
   if min(pair)<=cap:bounds.append(2*i)
   if sum(pair)<=cap:bounds.append(i)
 best=min(bounds)
 assert best==(1920 if cap<65 else 270 if cap<135 else 2 if cap<270 else 1)
 print('Private labels',cap,'public states',best)
