from base import *
def closure():
 U={1<<k for k in range(8)};sizes=[]
 while True:
  sizes.append(len(U))
  P=U|{x^y for x in U for y in U if B(x,y)}
  if P==U:break
  U=P
 assert sizes==[8,20,68,120]
 return sorted(U)
from functools import lru_cache
B=lru_cache(None)(B)
U=closure()
def far(x,y):return (x^y).bit_count()>=5
def build():
 for a in U:
  for y in U:
   if not B(a,y):continue
   for t in U:
    if not B(a,t) or not B(y,t):continue
    for x in U:
     if not far(x,y) or not far(x,y^a) or B(x,t) or B(x,y) or B(x,a):continue
     for b in U:
      if far(a,b) and far(0,b^y) and far(b^y,x) and not B(b,x) and B(b,y) and not B(b,t):
       if min(i.bit_count() for i in (a,b,x,y,y^a,y^b,t,t^y^b))>=3 and len(set([a,b,x,y,y^a,y^b,t,t^y^b]))==8:return (a,b),(x,y),(t,t^y^b)
A,R,T=build();roles=(A,R,T,(R[0],R[1]^A[0],R[1]^A[1]))
def noisy(x):return [x^i for i in range(256) if i.bit_count()<=2]
def audit():
 jobs=[(y,z) for c in roles for y in c for z in noisy(y)]
 for w in [0]+[j for j in range(1,256) if j not in U]:
  H=sorted(U+[w]);dist={}
  for y in set(sum(roles,())):
   D={y:[]}
   for k in range(4):
    for z,p in list(D.items()):
     if len(p)==k:
      for a in H:
       if B(z,a) and z^a not in D:D[z^a]=[a]+p
    if all(t in D for t in noisy(y)):break
   dist.update({(y,t):D.get(t) for t in noisy(y)})
  yield (max((len(dist[j]) if dist[j]!=None else 999) for j in jobs),w,dist)
edges=[(0,1),(1,0),(1,2),(2,1)]
rows=list(it.product([0,1],repeat=3))
def word(w,u):
 a,r,t=u;v=[A[a],R[r],T[t]];hits=[]
 for k in w:
  i,j=edges[k];hits.append(B(v[i],v[j]));v[j]^=v[i]*hits[-1]
 return v,hits
def formulas(w,u):
 a,r,t=u;v=[expr(A[a]),expr(R[r]),expr(T[t])]
 for k in w:
  i,j=edges[k];v[j]='turn('+v[i]+','+v[j]+')'
 return v
def target(u):
 a,r,t=u;return [A[a],R[r],T[t^(a*r)]]
def run():
 assert B(61,199) and not B(61^199,2) and B(61^199,197)
 assert all((x in U)==bool((x.bit_count()+sum(B(1<<i,x&((1<<i)-1)) for i in range(8) if x>>i&1))%2) for x in range(256))
 winners=[]
 for n in range(4):
  for w in it.product(range(4),repeat=n):
   if all(word(w,u)[0]==target(u) for u in rows):winners.append(w)
 print('shortest',winners)
 assert winners==[(0,2,0)]
 w=winners[0]
 # derive all shorter and shortest words, use real terms to prove every output coordinate.
 L=head+['read zero = '+vec([0]*8)]
 for j in range(3):
  L+=['case slot%d = '%j+vec(formulas(w,u)[j] for u in rows)]
  for i in range(8):
   L+=['read want%d%d = '%(j,i)+vec(B(1<<i,target(u)[j]) for u in rows),
    'read delta%d%d = other(want%d%d,compare(p%d,slot%d))'%(j,i,j,i,i,j),
    'prove force(zero,0,delta%d%d,0)'%(j,i)]
 P=next(p for p in U if B(p,T[0])!=B(p,T[1]))
 L+=['case old = '+vec(expr(T[u[2]]) for u in rows),'read beforebit = compare('+expr(P)+',old)',
     'read afterbit = compare('+expr(P)+',slot2)','read movebit = other(beforebit,afterbit)',
     'read availbit = '+vec(u[0] for u in rows),'read fitsbit = '+vec(u[1] for u in rows),
     'read gap = other(movebit,change(availbit,fitsbit))','prove force(zero,0,gap,0)',
     'refute covers([afterbit],movebit)','refute covers([availbit,beforebit],movebit)','refute covers([fitsbit,beforebit],movebit)',
     'prove derive([beforebit,afterbit],movebit)']
 call('Loop',L)
 cr=core('joint',[u[2] for u in rows],[u[0]*u[1] for u in rows],probes=[list(v) for v in list(zip(*rows))[:2]])
 assert cr['repair']['minimum']==2
 assert all(word(w,u)[1][1]==u[0]*u[1] for u in rows)
 assert all(word(w[:k]+w[k+1:],u)[0]!=target(u) if word(w,u)[1][k] else word(w[:k]+w[k+1:],u)[0]==target(u) for k in range(3) for u in rows)
 D=list(audit());assert Counter(x for x,y,z in D)=={999:1,3:135}
 _,w0,paths=min(D)
 for j,c in enumerate(roles):
  jobs=[(y,z,paths[y,z]) for y in c for z in noisy(y)]
  assert len(set(z for y,z,p in jobs))==len(jobs)
  def fixed(x,p):
   e=expr(x)
   for h in p:
    assert B(h,x)
    x^=h;e='turn('+expr(h)+','+e+')'
   return x,e
  assert all(fixed(z,p)[0]==y for y,z,p in jobs)
  L=head+['case corrected = '+vec(fixed(z,p)[1] for y,z,p in jobs),'read zero = '+vec([0]*len(jobs))]
  for i in range(8):
   L+=['read want%d = '%i+vec(B(1<<i,y) for y,z,p in jobs),
       'read diff%d = other(want%d,compare(p%d,corrected))'%(i,i,i),
       'prove force(zero,0,diff%d,0)'%i]
  call('Repair%d'%j,L)
  rec=core('role%d'%j,[0]*len(jobs),[y for y,z,p in jobs],probes=[[B(1<<i,z) for y,z,p in jobs] for i in range(8)])
  print(j,len(jobs),rec['repair']['minimum'])
 # Anonymous noisy observations even with all bits.
 def alias(tol):
  for u,v in it.combinations(rows,2):
   if u[2]==v[2]:continue
   a=word([],u)[0]
   for p in it.permutations(range(3)):
    b=[word([],v)[0][i] for i in p]
    if all((x^y).bit_count()<=2*tol for x,y in zip(a,b)):
     return [u,v,a,b,p,[next(z for z in noisy(x) if (z^x).bit_count()<=tol and (z^y).bit_count()<=tol) for x,y in zip(a,b)]]
 assert alias(0)==None
 print('alias',alias(1),alias(2))
 save('gate.json',dict(winners=winners,roles=roles,outputs=[word(w,u) for u in rows],tap=P,actor=w0,
  paths=[[y,z,p] for (y,z),p in sorted(paths.items())],alias=[alias(1),alias(2)]))
if __name__=='__main__':run()
