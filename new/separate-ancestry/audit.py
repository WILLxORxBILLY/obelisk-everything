"""Acquire from native turn, and ask covers on each separate ancestral cone."""
from pathlib import Path
from swap import *
from collections import deque
def cone(p,x):
 return [x]+[v for child in p.get(x,[])for v in cone(p,child)]
def minimum(bank,z):
 # Shortest XOR expression on the learned profile rows (BFS).
 plans={0:[]};q=deque([0])
 while q:
  a=q.popleft()
  if a==z:return plans[a]
  for b in bank:
   if a^b not in plans:
    plans[a^b]=plans[a]+[b];q.append(a^b)
def setup(g):
 return head(g)+['case probes = '+vec(f'a{x}'for x in range(256))]+[
  f'read q{x} = compare(a{x},probes)'for x in range(256)]
def main():
 g,r=acquire()
 t=json.loads(Path('../intrinsic-order/data/tree.json').read_text())
 summary={}
 for name in ['Ports','Full']:
  h=setup(g)
  events=t[name]['events']
  p={z:(a,b)for a,b,z in events}
  xs=[];qs=[];ts=[]
  for z,(a,b) in p.items():
   ts.extend([(True,eq(f'produce(a{a},a{b})',f'a{z}')),
       (True,f'derive([q{a},q{b}],q{z})')])
   for u in a,b:
    L=cone(p,u)
    xs.append(dict(z=z,side=u,cone=L))
    qs.append(f'covers({vec(f"q{x}" for x in L)},q{z})')
    ts.append((False,f'covers([q{u}],q{z})'))
  raw=run('Ask'+name,h+['prove '+q for q in qs],2)
  assert len(raw)==len(xs)
  for item,j,q in zip(xs,raw,qs):
   z,L=item['z'],item['cone']
   ok=j['satisfied'];ts.append((ok,q))
   plan=minimum([r[x]for x in L],r[z])
   assert bool(plan)==ok
   if ok:
    item['shortcut']=[r.index(v) for v in plan]
    ts.append((True,'derive('+vec('q'+str(u)for u in item['shortcut'])+f',q{z})'))
   else:
    v,w=j['evidence']['collision'];d=v^w
    assert (r[z]&d).bit_count()%2 and all((r[u]&d).bit_count()%2==0 for u in L)
    item.update(collision=[v,w],flip=d)
  checks('Local'+name,h,ts)
  counts=Counter(len(x.get('shortcut',[]))for x in xs)
  amb=sum(all('flip'in x for x in xs[i:i+2])for i in range(0,len(xs),2))
  print(name,'productions',len(events),'no shortcut either side',amb,'minimum histogram (0 means no solution)',counts)
  summary[name]=dict(tests=xs,events=events,blindBoth=amb)
 save('audit',dict(rows=r,**summary))
if __name__=='__main__':main()
