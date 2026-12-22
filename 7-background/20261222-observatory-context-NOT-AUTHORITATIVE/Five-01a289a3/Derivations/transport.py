from itertools import product
from collections import Counter,deque
from native import run
def lift(F,L,mods,root=0):
 start=(root,(0,)*len(mods))
 W=[start];seen={start};edges=[[] for a in F]
 for v,z in W:
  for a,f in enumerate(F):
   target=(f[v],tuple((x+y)%m for x,y,m in zip(z,L[a][v],mods)))
   if target not in seen:W.append(target);seen.add(target)
   edges[a].append(target)
 return W,[[W.index(w) for w in targets] for targets in edges]
steps=[];ans=[]
H=Counter()
for w,r in product([0,1],product(range(2),repeat=4)):
 p=next(i for i in [1,2,4] if all(r[j]==r[(j+i)%4] for j in range(4)))
 F=[[(j+1)%p for j in range(p)]]
 W,E=lift(F,[[(w,)]*p],[2]);n=len(W)
 assert n==max(1+w,p)
 H[w,p,n]+=1
 steps.extend([('finite',dict(records=[r[v] for v,z in W],actions=E,targets=[v for v,z in W])),('finite',dict(records=[[r[v],z[0]] for v,z in W],actions=E,targets=list(range(n))))])
 ans.extend([p,n])
print('bulk, period, sites, number of assignments',sorted(H.items()))
for i in range(0,len(steps),32):
 R=run('transport'+str(i),steps[i:i+32])
 assert [x['memory']['states'] for x in R]==ans[i:i+32]
# A positive path triangle with odd return voltage, and the two relative readouts.
F=[[1,2,0],[2,0,1]]
L=[[(0,),(0,),(1,)],[(1,),(0,),(0,)]]
W,E=lift(F,L,[2]);assert len(W)==6
for mode in ('same','independent','difference'):
 if mode=='same':A=[[v+v for v in a] for a in L];B=F
 if mode=='independent':A=[[(v[0],0) for v in a] for a in L]+[[(0,v[0]) for v in a] for a in L];B=F+F
 if mode=='difference':A=[[(0,) for v in a] for a in L];B=F
 U,J=lift(B,A,[2] if mode=='difference' else [2,2]);print(mode,len(U))
 assert len(U)=={'same':6,'independent':12,'difference':3}[mode]
# Same base graph with a nonpermutation command. Group translation does not alter growth degree.
from lift import solve
F=[[0,0],[1,0]];Z=[[(0,),(0,)],[(1,),(0,)]]
W,E=lift(F,Z,[2]);assert len(W)==4
for t in range(16):
 m=solve([0,1],F,t,False)['D']
 n=solve(list(range(4)),E,t,False)['D']
 assert n==2*m
print('Fibonacci cost at 15',m,n)
