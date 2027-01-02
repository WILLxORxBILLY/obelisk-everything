"""Count effective words lifting a complete change-only record, endpoints retained."""
from layers import *
from itertools import product
from math import comb
import subprocess,os
def formula(z,x,y,c,B,N):
 # z lists arbitrary representatives of the recorded quotient classes.
 # Return total and number starting with c. N is the number of invisible hits.
 p=[B(c,w)for w in z];s=sum(p);m=len(z)-1
 bad=(0,0)
 if x^z[0]not in (0,c)or y^z[-1]not in (0,c)or (not s and N):return bad
 pin={};flip=0
 def fix(i,b):
  if i in pin and pin[i]!=b:return False
  pin[i]=b;return True
 if not p[0] and not fix(0,int(x!=z[0])):return bad
 if not p[m] and not fix(m,int(y!=z[-1])):return bad
 for i,(a,b)in enumerate(zip(z,z[1:])):
  assert a^b not in (0,c)
  rhs=1^B(a,b)
  if p[i] and p[i+1]:flip^=rhs
  elif p[i] or p[i+1]:
   if not fix(i+p[i],rhs):return bad
  elif rhs:return bad
 if s==len(z)and flip^int(x!=z[0])^int(y!=z[-1])^(N&1):return bad
 run=sum(v and (i==0 or not p[i-1])for i,v in enumerate(p))
 free=len(p)-s-len(pin)+run-p[0]-p[-1]+int(s==len(z))
 assert free>=0
 total=(1<<free)*(comb(N+s-1,s-1)if s else 1)
 first=(1<<free)*comb(N+s-2,s-1)if N and p[0]else 0
 return total,first
def brute(z,x,y,c,B,limit):
 # Direct words from actual states, no parity recurrence or algebraic shortcuts.
 counts=Counter()
 def visit(i,u,hidden,word):
  if i==len(z)-1 and u==y:
   counts[hidden,bool(word and word[0]==c)]+=1
  if hidden<limit and B(c,u):visit(i,u^c,hidden+1,word+[c])
  if i+1<len(z):
   for v in (z[i+1],z[i+1]^c):
    a=u^v
    if B(a,u):visit(i+1,v,hidden,word+[a])
 visit(0,x,0,[])
 return [(counts[n,True]+counts[n,False],counts[n,True])for n in range(limit+1)]
def main():
 D,c,B=load();r=D['rows'];P=D['record']
 small=[0,1,2,3,4,6,8,15]
 stats=Counter();samples=[]
 for m in range(5):
  for z in product(small,repeat=m+1):
   if any(a==b for a,b in zip(z,z[1:])):continue
   for i,j in product([0,c],repeat=2):
    x=z[0]^i;y=z[-1]^j
    obs=brute(z,x,y,c,B,3)
    for N,pair in enumerate(obs):
     assert pair==formula(z,x,y,c,B,N)
     t,u=pair
     stats['empty' if not t else 'never' if not u else 'forced' if u==t else 'mixed']+=1
 print('direct path checks',sum(stats.values()),dict(stats))
 # Select actual examples in the historical cube through an exhaustive two-step search.
 x=1;events={}
 for a in X:
  if not B(a,x):continue
  z=x^a
  for b in X:
   if not B(b,z):continue
   y=z^b
   if not a==c or P[x]==P[y]:continue
   events.setdefault(B(c,y),y)
 odd=events[1];even=events[0]
 # Keep first and last profiles as complete anchors. Adjacent equal edge records are compressed.
 pairs=[('Single',[[],[c],[c,c],[c,c,c]]),
        ('Slide',[[c,x^c^odd],[x^c^odd,c]]),
        ('Erase',[[c,x^c^even],[x^even]])]
 for tag,words in pairs:
  cases=[action(w,x,B)for w in words];assert all(t==w for (v,t),w in zip(cases,words))
  streams=[]
  for path,_ in cases:
   S=[]
   for a in path:
    if not S or P[a]!=S[-1]:S.append(P[a])
   streams.append(S)
  assert all(S==streams[0]for S in streams)
  ys=[path[-1]for path,t in cases]
  target=[int(bool(w)and w[0]==c)for w in words]
  h=head([r[e]for e in E])+['case ends = '+vec(termword(w,f'a{x}')for w in words),
     'read firstC = '+vec(target),'read cost = '+vec(map(len,words)),
     f'read cross = compare(a{x},ends)']
  names=[f'edge{i}'for i in range(12)]
  h+=[f'read {k} = compare(produce(a{a},a{b}),ends)'for k,(a,b)in zip(names,D['edges'])]
  for idx,w in enumerate(words):
   h.append(f'case path{idx} = '+vec(termword(w[:j],f'a{x}')for j in range(len(w)+1)))
  ts=[(False,'covers('+vec(names)+',firstC)'),(tag!='Slide','covers([cost],firstC)')]
  if tag=='Single':ts.extend([(True,'force(cross,1,firstC,1)'),(False,'force(cross,0,firstC,0)')])
  else:ts.extend([(False,'covers([cross],firstC)'),(True,eq(termword(words[0],f'a{x}'),termword(words[1],f'a{x}')))])
  if tag=='Slide':
   ts.extend((True,eq(termword(words[0],f'a{e}'),termword(words[1],f'a{e}')))for e in E)
  checks(tag,h,ts)
  samples.append(dict(tag=tag,words=words,paths=[v for v,t in cases],stream=streams[0],first=target))
 print('clockless examples',[(r['tag'],r['words'])for r in samples])
 # Supplementing end anchors by clock or intermediate evidence on each displayed pair.
 for u in samples:
  record=[v[-1]for v in u['paths']]
  count=list(map(len,u['words']));middle=[B(c,v[1]) if len(v)>1 else 0 for v in u['paths']]
  hit=[B(1,v[1])if len(v)>1 else 0 for v in u['paths']]
  cols=[[n>>j&1 for n in count]for j in (0,1)]+[middle,hit]
  req=dict(op='finite',input=dict(records=record,targets=u['first'],probes=cols))
  reply=json.loads(subprocess.check_output([os.environ['FINITE']],input=json.dumps(req).encode()))
  assert reply['repair'].get('minimum')==(None if u['tag']=='Slide' else 1)
  firstEdge=next(a^b for a,b in D['edges'] if B(a^b,3))
  req2=dict(op='finite',input=dict(records=record,targets=u['first'],probes=cols+[[B(firstEdge,v[1] if len(v)>1 else v[0])for v in u['paths']]]))
  reply2=json.loads(subprocess.check_output([os.environ['FINITE']],input=json.dumps(req2).encode()))
  assert reply2['repair']['minimum']==1
  print('Core',u['tag'],reply['repair'].get('minimum'),'with intermediate edge',reply2['repair']['minimum'])
  u['core']=[req,reply,firstEdge,req2,reply2]
 save('lifts',dict(samples=samples,stats=stats))
if __name__=='__main__':main()
