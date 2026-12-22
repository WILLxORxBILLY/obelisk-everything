"""Exact partial-readout reversible simulation, with executable attaining machines."""
from itertools import product,permutations
from collections import Counter
import json
def ids(xs):
 d={}
 return [d.setdefault(x,len(d)) for x in xs]
def layers(h,F,T):
 q=[ids(h)]
 for _ in range(T):
  y=q[-1];q.append(ids((y[i],*(y[f[i]] for f in F)) for i in range(len(h))))
 return q
def solve(h,F,T,construct=True):
 q=layers(h,F,T)[::-1];n=max(q[0])+1
 masses=[[1]*n];details=[]
 if construct:slots=list(range(n));perms=[{} for f in F]
 for i in range(T):
  old=q[i];new=q[i+1];m=masses[-1];N=max(new)+1
  reps=[old.index(j) for j in range(len(m))]
  rows=[[new[u] for u in reps]]+[[new[f[u]] for u in reps] for f in F]
  for k,f in enumerate([list(range(len(h)))]+list(F)):
   assert [rows[k][x] for x in old]==[new[f[u]] for u in range(len(h))]
  demand=[[0]*N for row in rows]
  for r,v in zip(rows,demand):
   for a,b in enumerate(r):v[b]+=m[a]
  m2=list(map(max,zip(*demand)));masses.append(m2);details.append(demand)
  if construct:
   ss=[rows[0][x] for x in slots]
   for j in range(N):ss.extend([j]*(m2[j]-demand[0][j]))
   for pi,r in zip(perms,rows[1:]):
    free=[[] for _ in range(N)];taken=set(pi.values())
    for u,b in enumerate(ss):
     if u not in taken:free[b].append(u)
    for u,x in enumerate(slots):
     if u not in pi:pi[u]=free[r[x]].pop()
     assert ss[pi[u]]==r[x]
   slots=ss
 result=dict(T=T,initial=n,D=sum(masses[-1]),sizes=list(map(sum,masses)),masses=masses,demands=details)
 if not construct:return result
 d=len(slots)
 for pi in perms:
  pi.update(zip(sorted(set(range(d))-set(pi)),sorted(set(range(d))-set(pi.values()))))
  assert sorted(pi.values())==list(range(d))
 out=[h[q[-1].index(x)] for x in slots];reached=set(enumerate(q[0]))
 for depth in range(T+1):
  assert all(h[x]==out[z] for x,z in reached)
  if depth<T:reached|={(f[x],p[z]) for x,z in reached for f,p in zip(F,perms)}
 result.update(output=out,init=q[0],actions=[[p[i] for i in range(d)] for p in perms])
 return result
def possible(h,F,t,d):
 def prof(y,m):
  z=list(y)
  for _ in range(t):z=[(y[i],*(z[f[i]] for f in m)) for i in range(len(y))]
  return set(z)
 need=prof(h,F)
 if len(need)>d:return False
 for split in range(d+1):
  out=[0]*split+[1]*(d-split)
  if not set(h)<=set(out):continue
  for actions in product(permutations(range(d)),repeat=len(F)):
   if need<=prof(out,actions):return True
 return False
def exhaustive():
 count=Counter()
 for n,letters,depth in [(2,2,4),(3,1,4),(3,2,3)]:
  for F in product(product(range(n),repeat=n),repeat=letters):
   for h in product(range(2),repeat=n):
    for t in range(depth+1):
     d=solve(h,F,t)['D']
     if d>1:assert not possible(h,F,t,min(4,d-1))
     count['complete' if d<=5 else 'through4']+=1
 print('exhaustive',count,flush=True)
 return count
def wheel(n,gate='0000',mode='front'):
 p=len(gate);N=2**n
 h=[];F=[[],[]]
 for j in range(p):
  for x in range(N):
   h.append((j,x if mode=='full' else x>>(n-1)))
   for b in range(2):
    w=b if gate[j]=='1' else (j%4)//2
    F[b].append(((j+1)%p)*N+((2*x+w)%N))
 return h,F
if __name__=='__main__':
 examples={}
 for gate in ['0000','1000','1010','1100','1110','1111']:
  for n in [1,2,3,4]:
   for mode in ['front','full']:
    h,F=wheel(n,gate,mode)
    v=[solve(h,F,t,t<=7) for t in range(13)]
    seq=[r['D'] for r in v]
    examples[f'{gate}-{n}-{mode}']=seq
    if n==2:print(gate,mode,seq,flush=True)
    if mode=='front' and n==2 and gate in ['0000','1000','1111']:
     json.dump(v[4],open('machine-'+gate+'.json','w'))
    if gate=='1111':assert seq==[4*2**(t+(1 if mode=='front' else n)) for t in range(13)]
 json.dump(examples,open('costs.json','w'),indent=1)
 json.dump(exhaustive(),open('exhaustive.json','w'))
