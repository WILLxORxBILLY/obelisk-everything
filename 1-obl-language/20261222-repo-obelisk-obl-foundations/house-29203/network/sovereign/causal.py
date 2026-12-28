"""Causal tests. Intervention means omitting one attempted contact and replaying later requests."""
from .kernel import D,run,col,synth,require,digest
from .runtime import PAIRS,config,junctions
import itertools,json
def joins():
 xs=list(itertools.product(range(2),repeat=8));ks='a b c d e f g h'.split()
 l=['model TwoCopies {',' case ['+','.join('c'+str(i)for i in range(256))+']','}']
 l.extend(col(k,v)for k,v in zip(ks,zip(*xs)))
 l.extend([col('unit',[1]*256),'read s = other(c,d)','read t = other(g,h)','read ga = change(t,other(f,h))','read gb = change(other(unit,s),other(a,d))','read aa = other(a,ga)','read ff = other(f,gb)','read record = [aa,b,c,d,e,ff,g,h]','read target = [a,b,c,d,e,f,g,h]','read repair = other(a,d)','read anew = other(repair,d)','read fnew = other(ff,change(other(unit,s),other(anew,d)))','read badA = other(anew,a)','read badF = other(fnew,f)','refute covers(record,target)','prove covers([record,repair],target)','prove force(unit,1,badA,0)','prove force(unit,1,badF,0)'])
 v,r=run('\n'.join(l)+'\n')
 def g(x):
  a,b,c,d=x;s=c^d
  return s&(b^d),(1-s)&(a^d),0,0
 cuts=list(itertools.product(range(2),repeat=4))
 for mask in cuts:
  def select(x):return tuple(a^(b&c) for a,b,c in zip(x,g(x),mask))
  require(all(select(select(x))==x for x in cuts),'Incomplete cut')
 records={};seen=set()
 for i,row in enumerate(xs):
  a,b,c,d,e,f,h,j=row
  out=(a^g(row[4:])[0],b,c,d,e,f^g(row[:4])[1],h,j)
  require((v['aa'][i],v['ff'][i],v['repair'][i])==(out[0],out[5],a^d),'Cross-copy mismatch')
  records.setdefault(out,[]).append(i)
  seen.add((out,a^d))
 require(len(seen)==256 and records[(0,0,0,0,0,0,1,0)]==[2,134],'Changed obstruction')
 return dict(source='\n'.join(l)+'\n',receipt=r,distinct=len(records),collisions=[a for a in records.values()if len(a)>1])
def cone(odd=0):
 # Reference is site 0. Arc signs are complemented by one external control.
 x=list(itertools.product(range(2),repeat=4))
 def step(row,k):
  vals=list(row);i,j,s=[(0,1,0),(1,2,0),(2,0,odd),(3,2,1)][k];vals[j]=row[i]^s
  return tuple(vals)
 def key(t):return tuple(z^t[0]for z in t[1:])
 words=[()];classes=[];labels=[(r[0]^r[1],)for r in x]
 while 1:
  letters={v:i for i,v in enumerate(dict.fromkeys(labels))}
  ids=[letters[v] for v in labels];classes.append(len(letters))
  newer=[(ids[i],*[ids[x.index(step(row,k))]for k in range(4)])for i,row in enumerate(x)]
  if len(set(newer))==len(letters):break
  labels=newer
 require(len(set(zip(ids,map(key,x))))==len(set(ids))==8,'Wrong future classes')
 # Compute the largest invariant subset of each reading fibre independently.
 stable=set(range(16))
 while True:
  subset={i for i in stable if all(x.index(step(x[i],k)) in stable and (step(x[i],k)[0]^step(x[i],k)[1])==(x[i][0]^x[i][1]) for k in range(4))}
  if subset==stable:break
  stable=subset
 fits={i for i,r in enumerate(x)if all(step(r,k)==r for k in range(4))}
 require(fits==stable and len(fits)==(0 if odd else 2),'Wrong invariant states')
 lines=['model Signed {',' case ['+','.join('q'+str(i)for i in range(16))+']','}']
 lines +=[col(k,c)for k,c in zip('abcd',zip(*x))]
 lines += ['read ab = other(a,b)','read ac = other(a,c)','read ad = other(a,d)','read relative = [ab,ac,ad]',col('future',ids),'prove covers(relative,future)','prove covers(future,relative)','refute covers(ab,future)','refute covers([ab,ac],future)','refute covers([ab,ad],future)']
 for k in range(4):
  lines.extend([col('next'+str(k),[ids[x.index(step(row,k))]for row in x]),f'prove covers(relative,next{k})'])
 source='\n'.join(lines)+'\n'
 lines.extend([col('unit',[1]*16),col('stable',[int(i in stable) for i in range(16)]),col('odd',[odd]*16),'read good = change(other(unit,ab),other(unit,other(b,c)))','read fits = change(good,change(other(unit,other(ac,odd)),other(c,d)))','read delta = other(stable,fits)','prove force(unit,1,delta,0)'])
 if odd:lines+=['prove force(unit,1,stable,0)']
 else:lines+=['refute covers(ab,stable)','prove force(stable,1,ab,0)']
 source='\n'.join(lines)+'\n'
 return dict(source=source,receipt=run(source)[1],classes=classes,ids=ids,stable=[format(i,'04b')for i in sorted(stable)])
from .expression import Expression,initial,extend
from functools import lru_cache
def replay(events,omit,gates,evaluate=None):
 # Omission changes the expression prefix. Re-evaluate force on that prefix.
 if evaluate is None:evaluate=lru_cache(maxsize=256)(Expression)
 pairs,_=junctions((D/'Junctions.obl').read_text())
 bank=[evaluate(initial()) for _ in PAIRS];out=[]
 for e in events:
  if e['seq'] in omit:out.append(None);continue
  op=e['op'];i=e['i'];k=e['key'];here=bank[i];result='refused'
  if op=='observe':
   proposed=evaluate(extend(here.source,op,k,e['bit']))
   if not proposed.empty:bank[i]=proposed;result='ok'
  elif op in ('share','exchange'):
   j=e['j'];links=[(i,j,k)]+([(j,i,e['reply'])]if op=='exchange'else [])
   if (i,j) in pairs:
    vals=[(x,y,l,bank[x].at(l)) for x,y,l in links]
    if all(b is not None for *_,b in vals):
     staged={y:evaluate(extend(bank[y].source,'receive',l,b)) for x,y,l,b in vals}
     if gates[1+2+4+8*int(all(not m.empty for m in staged.values()))]:
      for y,m in staged.items():bank[y]=m
      result=[list(z)for z in vals]
  elif op=='probe':result=['read',here.at(k)]
  elif op=='publish':
   bits=[here.at(j) for j in range(4)]
   if None not in bits:result=bits
  elif op=='proposal':result='external'
  out.append(result)
 return out
def interventions(events):
 require(1<=len(events)<=256,'Select a run of 1 to 256 events')
 gates,_=config()
 # Project each public transcript to the deterministic requests. Model suggestions cannot update facts.
 evaluate=lru_cache(maxsize=256)(Expression)
 baseline=replay(events,set(),gates,evaluate)
 for e,v in zip(events,baseline):
  op=e['op']
  if op=='proposal':continue
  require((e['status']=='refused')==(v=='refused'),'Replay status disagrees')
  if v=='refused':continue
  if op in ('share','exchange'):require(v==e['transfers'],'Exchange disagrees')
  if op=='publish':require(synth(v)==e['program'],'Publication disagrees')
  if op=='probe':require(v[1]==e['value'],'Probe disagrees')
 n=len(events);affect=[]
 for i in range(n):
  cf=replay(events,{i+1},gates,evaluate)
  affect.append([j+1 for j in range(i+1,n)if cf[j]!=baseline[j]])
 # The record is the set of attempted events. Effects are for the final deterministic readout.
 possible=[i+1 for i,e in enumerate(events[:-1])if e['op'] in ('observe','share','exchange')]
 final=events[-1]['op']
 minimum=None
 if final in ('probe','publish') and len(possible)<=12:
  masks=list(itertools.product([0,1],repeat=len(possible)))
  works=[int(replay(events,{i for i,b in zip(possible,mask) if not b},gates,evaluate)[-1]==baseline[-1])for mask in masks]
  best=min(sum(m) for m,ok in zip(masks,works) if ok)
  solutions=[[i for i,b in zip(possible,m) if b] for m,ok in zip(masks,works)if ok and sum(m)==best]
  lines=['model Interventions {',' case ['+','.join('w'+str(i)for i in range(len(masks)))+']','}',col('keeps',works),col('cheap',[int(sum(m)<best) for m in masks]),col('selected',[int(sum(m)==best and ok) for m,ok in zip(masks,works)]),'prove force(selected,1,keeps,1)']
  for j,i in enumerate(possible):
   lines.append(col('event'+str(i),[m[j] for m in masks]))
  if best:lines+=['prove force(cheap,1,keeps,0)']
  if possible:lines+=['prove covers(['+','.join('event'+str(i)for i in possible)+'],keeps)']
  code='\n'.join(lines)+'\n'
  minimum=dict(inputEvents=possible,worlds=len(masks),best=best,solutions=solutions,receipt=run(code)[1],source=code)
 return dict(affect=affect,minimum=minimum,active=possible,target=final,values=baseline)
if __name__=='__main__':
 for name,obj in [('TwoCopies',joins()),('Signed',cone())]:
  (D/(name+'.obl')).write_text(obj.pop('source'))
  print(name,obj)


def fresh():
 # Transcribe only the initial preparation and local selection law. Recompute every contact.
 nodes=range(7)
 rows=[8,48,88,101,102,90,60];steps=[];allcases=[]
 for phase in range(3):
  edges=lambda x,y: (rows[x]>>y)&1
  admissible=[]
  for a,b in itertools.permutations(nodes,2):
   leaf=any(edges(b,z) and rows[z].bit_count()==1 for z in nodes)
   lower=[z for z in nodes if edges(a,z) and edges(b,z) and rows[z].bit_count()<rows[a].bit_count()]
   ok=edges(a,b) and leaf and len(lower)==1
   allcases.append([phase,a,b,edges(a,b),int(leaf),int(len(lower)==1),int(ok)])
   if ok:admissible.append((a,b,lower[0]))
  require(len(admissible)==1,'Ambiguous selection')
  a,b,z=admissible[0]
  steps.append(dict(rows=rows[:],sender=a,receiver=b,witness=z))
  for x in nodes:
   if x not in (a,b) and edges(a,x):
    rows[b]^=1<<x;rows[x]^=1<<b
 require(rows==steps[0]['rows'],'No return')
 for step,nxt in zip(steps,steps[1:]+steps[:1]):
  a,b=nxt['sender'],nxt['receiver']
  require(not (step['rows'][a]>>b)&1 and (nxt['rows'][a]>>b)&1,'Pre-existing contact')
  step['created']=[a,b]
 lines=['model Fresh {',' case ['+','.join('m'+str(i)for i in range(len(allcases)))+']','}']
 lines.extend(col(name,c)for name,c in zip(['phase','sender','receiver','edge','leaf','unique','expected'],zip(*allcases)))
 lines+=['read admitted = change(edge,change(leaf,unique))','read error = other(admitted,expected)',col('unit',[1]*len(allcases)),'prove force(unit,1,error,0)','prove force(admitted,1,edge,1)','prove force(admitted,1,leaf,1)','prove force(admitted,1,unique,1)','refute covers([phase,receiver],admitted)']
 code='\n'.join(lines)+'\n'
 return dict(steps=steps,source=code,receipt=run(code)[1])
