"""Compile a positive tree to one travelling probe. The stored word is in probe travel order."""
from fork import *
def transform(w,x):return reduce(lambda s,a:s^a if B(s,a)else s,w,x)
def plan(tree,x,leaf):
 def append(z,t):
  assert B(z,t)
  if t not in tree:return [t]
  a,b=tree[t]
  if not B(z,a):a,b=b,a
  return append(z,a)+append(z^a,b)
 def start(t):
  if t not in tree:
   assert t==leaf
   return [],0
  a,b=tree[t]
  if leaf not in cone(tree,a):a,b=b,a
  pre,dep=start(a)
  return pre+append(a,b),dep+1
 word,d=start(x)
 assert transform(word,leaf)==x
 return word[::-1],d
def shortest(leaves,leaf,x):
 prev={leaf:[]};q=deque(prev)
 while q:
  u=q.popleft()
  if u==x:return prev[u][::-1]
  for a in leaves:
   if not B(u,a):continue
   z=u^a
   if z not in prev:q.append(z);prev[z]=prev[u]+[a]
 raise AssertionError('target unreachable')
def expression(word,initial):
 return reduce(lambda s,a:f'turn(a{a},{s})',word,initial)
def case(h,tests,name,w,leaf,x):
 h += ['case '+name+' = '+vec(expression(w,f'p{i}')for i in range(8))]
 tests.append((True,f'force(zero,0,other(compare(a{leaf},{name}),compare(a{x},basis)),0)'))
def evaluate(name,p,root):
 h=head(G);tests=[];results=[]
 Q={};level=[root];i=0
 while any(x in p for x in level):
  i+=1
  Q.update({t:p[t]for t in level if t in p})
  level=[y for x in level for y in p.get(x,[x])]
  assert len(level)==len(set(level))
  routes=[]
  for j,leaf in enumerate(level):
   w,k=plan(Q,root,leaf);best=shortest(level,leaf,root)
   assert sorted(w+[leaf])==sorted(level)
   assert all(B(leaf,transform(z,v))==B(root,v)for z in [w,best]for v in E)
   routes.append(dict(read=leaf,depth=k,travel=w,shortest=best))
   if not j or name in ['Hidden','Leaky']:
    case(h,tests,f'c{i}_{j}',w,leaf,root)
    if w!=best:case(h,tests,f's{i}_{j}',best,leaf,root)
  results.append(dict(level=level,routes=routes))
 checks('Route'+name,h,tests)
 print(name,'expansions',i,'plans',sum(len(r['routes'])for r in results),'last',len(level),'first reader shortest',len(routes[0]['shortest']))
 return dict(root=root,levels=results)
def main():
 d=json.loads((data/'fork.json').read_text())
 old=json.loads(Path('../intrinsic-order/data/tree.json').read_text())
 info={}
 for n in ('Hidden','Leaky'):
  info[n]=evaluate(n,{int(t):ab for t,ab in d[n]['parents'].items()},3)
 for n in ('Ports','Full'):
  info[n]=evaluate(n,{z:[x,y]for x,y,z in old[n]['events']},old[n]['stages'][-1][-1])
  assert [r['level']for r in info[n]['levels']]==json.loads(Path('../intrinsic-order/data/front'+n+'.json').read_text())['levels']
 # Negative controls for the travelling case. One comparison, no ancestor readings.
 h=head(G)
 h+=['case moved = '+vec('turn(a2,p%d)'%i for i in range(8)),
     'case own = '+vec('turn(a1,p%d)'%i for i in range(8))]
 stmt=lambda c:f'force(zero,0,other(compare(a1,{c}),compare(produce(a1,a2),basis)),0)'
 checks('Carry',h,[(True,stmt('moved')),(False,stmt('basis')),(False,stmt('own'))])
 save('routes',info)
if __name__=='__main__':main()
