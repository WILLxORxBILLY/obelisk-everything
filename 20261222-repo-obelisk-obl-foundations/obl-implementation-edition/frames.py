"""Independent finite lower bounds by search on a common symbolic frame and a mask of preparations."""
from pathlib import Path
import itertools,json,functools,collections
here=Path(__file__).resolve().parent
base=here.parent/'obl-final-20261220'
def get(f,p=base):return json.loads((p/(f+'.json')).read_bytes())
worlds=get('public')
origin=1,2,4,8,16
@functools.lru_cache(None)
def cross(x,y):
 return sum((((x>>i & y>>j)^(y>>i & x>>j))&1)<<k for k,(i,j) in enumerate(itertools.combinations(range(5),2)))
def test(w,u):return bin(w&u).count('1')&1
def advance(F,j):return F[:j]+(F[j]^F[j+1],F[j])+F[j+2:]
def ask(w,F,path):
 R=[]
 for j in path:
  b=test(w,cross(F[j],F[j+1]));R.append(b)
  if b:F=advance(F,j)
 return R,F
def gram(w,F):
 return sum(test(w,cross(x,y))<<k for k,(x,y) in enumerate(itertools.combinations(F,2)))
def lower(W,M,F,d):
 @functools.lru_cache(None)
 def can(m,f,k):
  if m&(m-1)==0:return True
  if not k:return False
  for j in range(4):
   yes=sum(1<<i for i,w in enumerate(W) if m>>i&1 and test(w,cross(f[j],f[j+1])))
   if can(m^yes,f,k-1) and can(yes,advance(f,j),k-1):return True
  return False
 return can(M,F,d)
def same(w,v,F):
 # Compare all reachable pairs by joint bisimulation, memoized by pair of Gram tables.
 seen=set();Q=[F]
 while Q:
  G=Q.pop();k=gram(w,G),gram(v,G)
  if k in seen:continue
  seen.add(k)
  for j in range(4):
   u=cross(G[j],G[j+1])
   if test(w,u)!=test(v,u):return False
   if test(w,u):Q.append(advance(G,j))
 return True
def main():
 packets=[];prices=collections.defaultdict(set);checks=0
 for r in get('custody',here)['rows']:
  i=r['task'];W=worlds[i]['menu'];word=r['public'];q=[test(w,cross(1,8)) for w in W]
  assert q==r['answers']
  public=[ask(w,origin,word) for w in W]
  count=0
  for b,d in enumerate(r['depths']):
   idx=[a for a,y in enumerate(q) if y==b];M=sum(1<<a for a in idx)
   frames={public[a][1] for a in idx};assert len(frames)==1
   F=frames.pop()
   reps=[]
   for a in idx:
    if not any(same(W[a],W[z],F) for z in reps):reps.append(a)
   count+=len(reps);M=sum(1<<a for a in reps)
   assert lower(W,M,F,d) and (d==0 or not lower(W,M,F,d-1));checks+=1
  prices[i].add(max(r['depths']))
  assert count==r["profileCount"]
  for n,(w,(pub,F),y,v,t) in enumerate(zip(W,public,q,r['checkpoints'],r['traces'])):
   assert gram(w,F)==v and ask(w,F,t['steps'])[0]==t['replies']
   if i!=85:continue
   path=r['fixedByAnswer'][y];private,end=ask(w,F,path)
   k=q[:n].count(y);record=[y,k%2,k//2]
   after=[]
   for j in range(4):
    reply,f=ask(w,F,[j]);after.append([reply[0],gram(w,f)])
   if word==[1,2]:assert record==get('handoff85')['records'][n] and after==t['future']
   packets.append(dict(order=''.join(map(str,word)),index=n,world=w,public=pub,answer=y,diagnostic=path,replies=private,record=record,spent=gram(w,end),checkpoint=v,successors=after))
 for order in ('12','21'):
  rows=[p for p in packets if p['order']==order]
  assert len({(p['answer'],tuple(p['replies'])) for p in rows})==len({tuple(p['record']) for p in rows})==8
  assert len({tuple(p['public']) for p in rows})==2
 print('Independent branch optima',checks,'orders',checks//2,'changed costs',[(k,sorted(v)) for k,v in prices.items() if len(v)>1])
 print('behavioral checkpoints, costs per order',sorted(collections.Counter(r['worst'] for r in get('custody',here)['rows']).items()))
 print('task 85 fixed-schedule rows',len(packets),'successors',4*len(packets))
 (here/'successors.json').write_text(json.dumps(packets,indent=1)+'\n')
if __name__=='__main__':main()
