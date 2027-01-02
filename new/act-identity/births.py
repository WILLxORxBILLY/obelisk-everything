"""Use native covers failure to find a missing distinction. Test earlier-parent explanations."""
from actions import *
spec=json.loads((data/'actions.json').read_text())
g=spec['g']
# Reconstruct all comparisons from the 2048 full action observations by linearity in the target.
obs=[sum((col[x]!=p)<<i for i,(p,col)in enumerate(zip(E,spec['outputs'])))for x in range(256)]
hot=lambda a,b:(obs[a]&b).bit_count()%2
assert all(hot(x,y)==B(g,x,y) for x in X for y in X)
def blind():
 edges=[(u,v)for u,v in combinations(E,2)if hot(u,v)]
 labels=['d'+str(i)for i in range(len(edges))]
 h=head(g)+['case bank = '+vec('a'+str(i)for i in range(256))]
 h+= [f'read {k} = compare(produce(a{u},a{v}),bank)'for k,(u,v) in zip(labels,edges)]
 h+= ['read live = '+vec([0]+[1]*255)]
 result=checks('Blind',h,[(False,f'covers({vec(labels)},live)')])
 u,v=result[0]['evidence']['collision']
 assert u==0 and [a for a in X if all(not hot(a,x^y)for x,y in edges)]==[v]
 return v
def grow(initial):
 known=set(initial);done=set();layers=[list(initial)];parents={}
 while True:
  added={}
  for a,b in combinations(sorted(known),2):
   if (a,b) in done:continue
   done.add((a,b))
   if hot(a,b) and (a^b)not in known:added.setdefault(a^b,[a,b])
  if not added:break
  parents.update(added);layers.append(list(added));known.update(added)
 return dict(layers=layers,parents=parents)
def certify(tag,c):
 h=head(g);tests=[]
 for x in c['layers'][0]:h.append(f'u{x} = a{x}')
 for y,(a,b) in c['parents'].items():
  h+=[f'u{y} = produce(u{a},u{b})',f'case e{y} = [u{a}]']
  tests.extend([(True,eq(f'u{y}',f'a{y}')),(True,f'force(nil,0,compare(u{b},e{y}),1)'),
    (True,eq(f'turn(u{y},u{a})',f'u{b}')),(True,eq(f'turn(u{a},u{b})',f'u{y}'))])
 # Reconstruct the exact opportunity set at every position, including products not in the chosen plan.
 seen=set();roots=[]
 for layer in c['layers']:
  for x in layer:
   if not any(x^y in seen and hot(x,y) for y in seen):roots.append(x)
   seen.add(x)
 assert roots==c['layers'][0]
 checks(tag,h,tests)
def main():
 v=blind();assert v==255
 original=grow(E);full=grow([v]+E)
 certify('Original',original);certify('Full',full)
 A=set(sum(original['layers'],[]));C=set(sum(full['layers'],[]))
 assert len(A)==120 and C==set(X)
 # Quadratic refinement is a derived obstruction, not used by grow.
 q=[(x.bit_count()+sum(hot(a,b) for a,b in combinations(E,2) if x&a and x&b))%2 for x in range(256)]
 assert all(q[x^y]==q[x]^q[y]^hot(x,y) for x in X for y in X)
 assert A=={x for x in X if q[x]}
 # Distinguish supplying a ninth root from forming it by other.
 h=head(g)+['case bank = '+vec('a'+str(i)for i in range(256))]
 h+=['read r'+str(i)+' = compare(p'+str(i)+',bank)'for i in range(8)]
 h+=['read charge = '+vec(q)]
 checks('Boundary',h,[(True,'derive([r0,r1,r2,r3,r4,r5,r6,r7],charge)'),
   (True,eq('a255',term(255))),(False,eq('a255','a0')),(True,eq('produce(p0,p3)','a0')),
   (False,eq('other(p0,p3)','a0'))])
 # Every nonzero missing vector suffices. Explicit witnesses for two-step transport.
 miss=sorted(set(X)-A)
 nei={x:[y for y in miss if hot(x,y)]for x in miss}
 assert all(x^y in A for x in miss for y in nei[x])
 assert all(hot(x,y) or set(nei[x])&set(nei[y]) for x,y in combinations(miss,2))
 assert all(len(nei[x])==64 for x in miss)
 # Check the full conjugation identity for all pairs on a basis.
 T=lambda a,x: x^a if hot(a,x) else x
 assert all(T(T(a,b),x)==T(a,T(b,T(a,x)))for a in X for b in X for x in E)
 print('Collision',v,'original layers',list(map(len,original['layers'])),'full',list(map(len,full['layers'])),
       'single repairs',len(miss))
 save('births',dict(blind=v,original=original,full=full,missing=miss))
if __name__=='__main__':main()
