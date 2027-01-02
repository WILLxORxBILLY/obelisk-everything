"""Build a connected dependency tree by fresh positive products, without time coordinates."""
from swap import *
s=json.loads((data/'swaps.json').read_text())
rows=s['rows']
g=[rows[e]for e in E]
def meets(x,y):return (rows[x]&y).bit_count()%2
class Tree:
 def __init__(self,bank):
  self.A=bank
  self.used=set()
  self.parent={}
  self.child={}
  self.events=[]
  self.cases=Counter()
 def link(self,x,y):
  z=x^y
  assert meets(x,y) and z in self.A
  assert z not in self.parent and x not in self.child and y not in self.child
  self.used.update((x,y,z));self.parent[z]=[x,y]
  self.child[x]=self.child[y]=z
  self.events.append([x,y,z])
  return z
 def pick(self,x,allowed):
  # Enumerate all possible positive lines through x from learned native rows.
  for a in self.A:
   b=x^a
   if meets(x,a) and a not in self.used and b not in self.used and allowed(a,b):
    return a,b
  raise RuntimeError(('finite bank exhausted',len(self.used),x))
 def advance(self,x,u):
  assert x in self.used and u not in self.used and x^u not in self.used
  return self.link(x,u)
 def join(self,x,y):
  assert x!=y and x in self.used and y in self.used and x not in self.child and y not in self.child
  if not meets(x,y):
   c=next(z for z in self.A if meets(x,z)and meets(y,z))
   u,v=self.pick(c,lambda a,b: all(z^w not in self.used for z in (a,b)for w in (x,y)))
   if not meets(x,u):u,v=v,u
   x=self.advance(x,u)
   if not meets(u,y):
    self.cases['split']+=1
    y=self.advance(y,v)
   else:self.cases['shared']+=1
  assert meets(x,y)
  self.cases['blocked' if x^y in self.used else 'direct']+=1
  # Always take the detour, even when x+y itself is free.
  a,b=self.pick(x,lambda a,b:a^y not in self.used and b^y not in self.used)
  if not meets(b,y):a,b=b,a
  assert self.advance(x,a)==b
  assert b^y not in self.used
  return self.link(b,y)
 def stage(self,x):
  if not self.used:self.tip=x;self.used.add(x)
  if x not in self.used:
   self.used.add(x)
   self.tip=self.join(self.tip,x)
  if x not in self.parent:
   a,b=self.pick(x,lambda a,b:True);assert self.link(a,b)==x
  # Keep extending one end. No finite tip is permanent.
  u,v=self.pick(self.tip,lambda a,b:True)
  self.tip=self.advance(self.tip,u)
  assert x in self.parent and x in self.child
  assert len(self.used)==1+2*len(self.events)
  for z in self.used:
   seen=set()
   while z in self.child:
    assert z not in seen
    seen.add(z);z=self.child[z]
   assert z==self.tip
 def replay(self,name):
  tests=[];h=head(g)
  for a,b,c in self.events:
   tests.extend([(True,eq(f'produce(a{a},a{b})',f'a{c}')),
    (True,eq(f'turn(a{c},a{a})',f'a{b}')),(False,eq(f'turn(a{c},a{b})',f'a{b}'))])
  checks('Tree'+name,h,tests)
def main():
 res={}
 for name,n in [('Ports',12),('Full',16)]:
  A=s[name]['acts'];t=Tree(A);stages=[]
  for x in A[-1:-1-n:-1]:
   t.stage(x);stages.append([x,len(t.events),t.tip])
  res[name]=dict(nodes=len(t.used),stages=stages,joins=t.cases,events=t.events)
  print(name,len(t.used),len(t.events),t.cases)
  t.replay(name)
 # Directly challenge a blocked hot pair and both types of cold joining.
 controls={}
 for x,y in combinations(A,2):
  if len(controls)==3:break
  if meets(x,y) and 'blocked' in controls:continue
  tree=Tree(A)
  tree.used.update({x,y,x^y} if meets(x,y) else {x,y})
  end=tree.join(x,y)
  tag=next(iter(tree.cases))
  if tag not in controls:
   tree.replay('Control'+tag)
   controls[tag]=[x,y,tree.events,end]
 assert len(controls)==3,controls.keys()
 # Preserve a failure of greedy extension on a finite menu, without claiming optimality.
 probe=Tree(A)
 for x in reversed(A):
  before=len(probe.used)
  try:probe.stage(x)
  except RuntimeError as e:
   assert e.args[0][0]=='finite bank exhausted'
   failure=dict(next_requested=x,before=before,obstruction=e.args[0])
   print('Finite control',failure)
   break
 else:raise AssertionError('finite total extension is impossible')
 save('tree',dict(**res,controls=controls,failure=failure))
if __name__=='__main__':main()
