"""Reconstruct a coherent probe at every label from one arbitrary reference value."""
from probe import *
def extend(p,tip,v):
 values={tip:v};path=[];q=deque([tip]);active={}
 while q:
  z=q.popleft()
  if z not in p:continue
  a,b=p[z];u=values[z]
  for r,s in [(a,b),(b,a)]:
   t=transform([s],u);values[r]=t
   assert transform([s],t)==u
   assert B(s,t)==B(s,u)
   if B(s,t):
    active.setdefault(z,[]).append(r)
    assert B(z,t)!=B(z,u) and B(r,t)!=B(r,u)
   q.append(r)
 c=B(tip,v)
 assert all(B(r,t)==c for r,t in values.items())
 assert all(len(active.get(z,[]))%2==c for z in p)
 if c:
  x=tip;path=[x]
  while x in p:
   assert len(active[x])==1
   x=active[x][0];path.append(x)
 return dict(states=values,path=path,active=active,bit=c)
def main():
 old=json.loads(Path('../intrinsic-order/data/tree.json').read_text())['Full']
 tip=old['stages'][-1][-1];p={z:(a,b)for a,b,z in old['events']}
 solutions=[extend(p,tip,u)for u in range(256)]
 assert len(solutions[0]['active'])==0
 hist=Counter(len(s['path'])-1 for s in solutions if s['bit'])
 assert sum(hist.values())==128
 v=max(range(256),key=lambda j:len(solutions[j]['path']))
 sample=solutions[v]
 # The diagonal field needs no reference input. Test that it is the only fully active lift.
 keys=lambda s:tuple(tuple(s['active'].get(z,[]))for z in p)
 assert all(k==t for k,t in solutions[tip]['states'].items())
 assert len({keys(s)for s in solutions})==256
 assert [i for i,s in enumerate(solutions) if all(len(s['active'].get(z,[]))==2 for z in p)]==[tip]
 assert [i for i,s in enumerate(solutions) if not s['active']]==[0]
 h=head(G);ts=[]
 for z,(a,b)in p.items():
  for i,(x,y) in enumerate([(a,b),(b,a)]):
   # On a separating basis for the arbitrary reference probe, verify both laws at every input.
   label=f'z{z}_{i}';u=sample['states']
   h+=['case '+label+' = '+vec('a'+str(solutions[j]['states'][x])for j in E),
       'case m'+label+' = '+vec(f"turn(a{y},a{solutions[j]['states'][x]})"for j in E)]
   ts+=[(True,eq(f'turn(a{y},a{x})',f'a{z}')),
       (False,eq(f'turn(a{y},a{x})',f'a{x}')),
       (True,eq(f'turn(a{y},a0)','a0')),
       (True,eq(f'turn(a{y},a{u[x]})',f'a{u[z]}')),
       (True,f'force(zero,0,other(compare(a{x},{label}),compare(a{tip},basis)),0)'),
       (True,f'force(zero,0,other(compare(a{z},m{label}),compare(a{tip},basis)),0)')]
   for j in range(8):
    ts.append((True,f'force(zero,0,other(compare(p{j},m{label}),compare(p{j},z{z}out)),0)'))
  h+=['case z'+str(z)+'out = '+vec('a'+str(solutions[j]['states'][z])for j in E)]
 checks('Coherent',h,ts)
 # F16 force controls on every sector for the root.
 s=[d['bit']for d in solutions]
 t=[len(d['active'].get(tip,[]))for d in solutions]
 h=['model Sectors { case 256 }','read bitout = '+vec(s),'read one = '+vec(int(j==1)for j in t),
    'read allcases = '+vec([0]*256),'read anymove = '+vec(int(j>0)for j in t)]
 checks('Sectors',h,[(True,'force(bitout,1,one,1)'),(True,'force(bitout,0,one,0)'),
   (False,'force(allcases,0,anymove,1)'),(False,'force(allcases,0,anymove,0)'),
   (False,'force(bitout,0,anymove,1)'),(False,'force(bitout,0,anymove,0)')])
 # Ask for every local movement bit as a function of the hidden reference value.
 ids=list(range(256))
 h=['model Patterns { case 256 }','read reference = '+vec(ids)]
 basis={};labels=[]
 for z,(a,b)in p.items():
  for x in [a,b]:
   label=f'r{z}_{x}'
   col=[int(x in s['active'].get(z,[])) for s in solutions]
   row=sum(col[i]<<j for j,i in enumerate(E))
   while row:
    k=row.bit_length()
    if k in basis:row^=basis[k]
    else:
     basis[k]=row;labels.append(label);h.append('read '+label+' = '+vec(col));break
 assert len(labels)==8
 checks('Pattern',h,[(True,f'covers({vec(labels)},reference)')]+[(False,f'covers({vec(sub)},reference)')for sub in combinations(labels,7)])
 print('Carrier',len(p),'splits',dict(Counter(t)),'reference mask',v,'longest tested active past',max(hist))
 save('carrier',dict(root=tip,reference=v,hist=dict(sorted(hist.items())),sample=sample,basis=labels,
                     rootCounts=dict(sorted(Counter(t).items()))))
if __name__=='__main__':main()
