import sys,shutil,tempfile,json,hashlib,itertools,collections
from pathlib import Path as P
sys.path.insert(0,str(P('../house-29203/network').resolve()))
from sovereign import runtime as r, expression as e
from sovereign.kernel import digest
def snapshot(d):
 return {str(f.relative_to(d)):hashlib.sha256(f.read_bytes()).hexdigest() for f in sorted(d.rglob('*')) if f.is_file()}
def live(folder):
 d=folder/'prior'
 state=r.call(dict(op='new'),d)
 for n,(i,key,b) in enumerate([(0,0,1),(1,1,0),(0,2,1),(1,2,1),(0,3,0),(1,3,1)]):
  state=r.call(dict(op='observe',room=state['room'],nonce='prep'+str(n),version=n,i=i,key=key,bit=b),d)
  assert state['events'][-1]['status']=='committed'
 assert r.call(dict(op='audit',room=state['room']),d)==state
 common=snapshot(d)
 events=[]
 for k,i in itertools.product(range(4),range(2)):
  b=shutil.copytree(d,folder/f'branch{k}{i}')
  assert common==snapshot(b)
  assert all((b/name).read_bytes()==(d/name).read_bytes() for name in common)
  req=dict(room=state['room'],nonce='trial',version=6,op='share',i=i,j=1-i,key=k)
  after=r.call(req,b)
  assert r.call(dict(op='audit',room=state['room']),b)==after
  event=after['events'][-1]
  assert (event['status']=='committed')==((k==i) or k==2)
  print(k,i,event['status'],event.get('transfers'))
  events.append([req,event])
 return dict(common=common,prior=state,trials=events)
with tempfile.TemporaryDirectory(dir=P('controls').resolve()) as d:
 result=live(P(d))
P('run.json').write_text(json.dumps(result,indent=1))
gates,_=r.config()
states={}
for v in itertools.product([None,0,1],repeat=4):
 s=e.initial()
 for k,b in enumerate(v):
  if b!=None:s=e.extend(s,'observe',k,b)
 a=e.Expression(s)
 assert tuple(a.at(k) for k in range(4))==v
 states[v]=(a.fibre,a.receipt)
P('states.json').write_text(json.dumps([[k,*v] for k,v in states.items()]))
def dirs(u,v,k):
 if u[k] is None:return False,False
 old=states[v][0]
 new=[b and (i>>k)&1==u[k] for i,b in enumerate(old)]
 ok=bool(gates[7+8*int(any(new))])
 assert ok==(v[k] in (None,u[k]))
 return ok,ok and new!=old
counts=collections.Counter()
for a,b in itertools.product(states,repeat=2):
 acts=[[dirs(u,v,k) for u,v in [(a,b),(b,a)]] for k in range(4)]
 for ind,name in enumerate(['ordinary','strict']):
  modes=[sum(1<<i for i,p in enumerate(pair) if p[ind]) for pair in acts]
  for m in modes:counts[name+' key '+str(m)]+=1
  m=sum(1<<i for i in range(2) if any(s>>i&1 for s in modes))
  counts[name+' pair '+str(m)]+=1
  x,y=[{k for k in range(4) if z[k]!=None}for z in (a,b)]
  equal=any(a[k]==b[k] for k in x&y) and not ind
  assert m==int(bool(x-y) or equal)+2*int(bool(y-x) or equal)
print(counts)
P('counts.json').write_text(json.dumps(counts,indent=1))
