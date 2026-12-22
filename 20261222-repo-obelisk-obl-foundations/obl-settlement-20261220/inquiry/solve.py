"""Prospective finite synthesis. Never reads project data or calls a native evaluator."""
from itertools import combinations,product
from functools import lru_cache
from pathlib import Path
from collections import Counter
import json,sys,random,os,hashlib
D=Path(__file__).resolve().parent
pairs=list(combinations(range(5),2))
def bit(w,i,j):return (w>>pairs.index(tuple(sorted((i,j)))))&1
def pooled(w):return sum(bit(w,i,i+1)<<i for i in range(4))
def answer(w):return bit(w,0,3)
@lru_cache(None)
def contact(w,i):
 j=i+1
 if not bit(w,i,j):return 0,w
 t=w
 for k in range(5):
  if k in [i,j]:continue
  u=bit(w,i,k);v=bit(w,j,k)
  if v:t^=1<<pairs.index(tuple(sorted((i,k))))
  if u!=v:t^=1<<pairs.index(tuple(sorted((j,k))))
 return 1,t
def save(name,x):
 with (D/name).open('x') as f:json.dump(x,f,separators=(',',':'))
def generate(seed):
 rng=random.Random(seed);out=[]
 for obs in range(16):
  for _ in range(6):
   task=sum((rng.sample([w for w in range(1024) if pooled(w)==obs and answer(w)==t],4) for t in range(2)),[])
   rng.shuffle(task);out.append(task)
 return out

def regular(tasks):
 policies=[];audit=[]
 for num,task in enumerate(tasks):
  start=tuple((w,answer(w)) for w in task)
  @lru_cache(None)
  def branch(data,h):
   ys={y for w,y in data}
   if len(ys)==1:return min(ys)
   if not h:return None
   for i in range(4):
    b=[[],[]]
    for w,y in data:
     z,u=contact(w,i);b[z].append((u,y))
    if any(tuple(q)==data for q in b):continue
    # Off-menu reply leads to default zero. The eight declared worlds never use it.
    lo=branch(tuple(b[0]),h-1) if b[0] else 0
    if lo is None:continue
    hi=branch(tuple(b[1]),h-1) if b[1] else 0
    if hi is not None:return [i,lo,hi]
   return None
  for d in range(6):
   tr=branch(start,d)
   if tr is not None:break
  def obs(w,word):
   a=0
   for i in word:
    r,w=contact(w,i);a=a*2+r
   return a
  fixed=dec=None;tried=0
  for word in product(range(4),repeat=5):
   tried+=1
   decode={}
   for w,y in start:
    r=obs(w,word)
    if decode.setdefault(r,y)!=y:break
   else:fixed=word;dec=decode;break
  assert fixed is None or tr is not None
  policies.append(dict(tree=tr,fixed=fixed,decoder=dec))
  audit.append(dict(task=num,depth=d if tr is not None else None,nodes=branch.cache_info().misses,words=tried))
 save('policies.json',policies);save('cost.json',audit)

# Greatest equal-future partition independent of any task labels.
def partition():
 table=list(range(1024));cl=[0]*1024;hist=[cl]
 while True:
  k={};new=[]
  for w in table:
   v=tuple((a,cl[t]) for a,t in (contact(w,i) for i in range(4)))
   new.append(k.setdefault(v,len(k)))
  if new==cl:return hist
  hist.append(new);cl=new
def score():
 tasks=json.load(open(D/'tasks.json'));ps=json.load(open(D/'policies.json'));a=json.load(open(D/'cost.json'))
 hist=partition();agg=Counter();audit=[];depths=Counter()
 for num,(task,p) in enumerate(zip(tasks,ps)):
  r=dict(task=num,pooled=pooled(task[0]));t=p['tree']
  def ask(w,t,limit=5,passive=False):
   replies=[]
   while type(t)!=int:
    if len(replies)>=limit:return None,replies
    i=t[0];b,u=contact(w,i);replies.append([i,b])
    if not passive:w=u
    t=t[1+b]
   return t,replies
  if t is not None:
   agg['adaptive']+=1;depths[a[num]['depth']]+=1
   traces=[ask(w,t) for w in task]
   assert [x for x,y in traces]==[answer(w) for w in task]
   assert max(len(q) for x,q in traces)==a[num]['depth']
   assert len(set(ask(w,t,passive=True)[0] for w in task))==1
   assert len(set(ask(w,t,limit=1)[0] for w in task))==1
   if p['fixed'] is not None:agg['fixed']+=1
   r.update(traces=traces,depth=a[num]['depth'],adaptive_only=p['fixed'] is None)
  else:
   def collisions(h):return [(w,u) for w,u in combinations(task,2) if answer(w)!=answer(u) and h[w]==h[u]]
   # An adaptive budget can fail despite pairwise separability.
   if collisions(hist[-1]):agg['forever_pair']+=1;r['forever_pair']=collisions(hist[-1])[0]
   elif collisions(hist[5]):agg['only_horizon_pair']+=1;r['depth5_pair']=collisions(hist[5])[0]
   else:agg['no_common_policy']+=1;r['joint_obstruction']=True
  audit.append(r)
 report=dict(summary=agg,depths=depths,futureClassCounts=[len(set(h)) for h in hist],audit=audit)
 save('scores.json',report)
 print(agg,depths,report['futureClassCounts'])
if __name__=='__main__':
 if sys.argv[1]=='freeze':
  names=['Protocol.md','solve.py']
  save('freeze.json',{n:hashlib.sha256((D/n).read_bytes()).hexdigest() for n in names})
 elif sys.argv[1]=='draw':
  for n,h in json.load(open(D/'freeze.json')).items():assert hashlib.sha256((D/n).read_bytes()).hexdigest()==h
  seed=os.urandom(16).hex();save('seed.json',seed);tasks=generate(seed);save('tasks.json',tasks);regular(tasks)
 elif sys.argv[1]=='score':score()

