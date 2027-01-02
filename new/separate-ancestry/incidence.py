"""Compare a prospective child with all available ancestral information, when a path is hidden."""
from probe import *
def distances(S,W,z):
 # Independently enumerate all complete old cases and all reachable probe states.
 groups={}
 for v in range(256):groups.setdefault(tuple(B(v,w)for w in W),[]).append(v)
 tests=[];cost=Counter()
 for y,U in groups.items():
  q=deque(U);path={u:[] for u in U};base={u:u for u in U}
  while q:
   u=q.popleft()
   for a in S:
    v=transform([a],u)
    if v not in path:
     path[v]=path[u]+[a];base[v]=base[u];q.append(v)
  seeds=[a for a in S if any(B(a,u) for u in U)]
  g=deque(seeds);d={a:1 for a in g}
  while g:
   a=g.popleft()
   for b in S:
    if b not in d and B(a,b):d[b]=d[a]+1;g.append(b)
  for t in z:
   start=B(U[0],t)
   k=min((len(w)for v,w in path.items()if B(v,t)!=start),default=-1)
   predicted=0 if any(B(t,u)!=start for u in U) else min((d[a] for a in d if B(t,a)),default=-1)
   assert k==predicted
   cost[k]+=1
   if k>0 and t==3:
    v=next(v for v in path if len(path[v])==k and B(t,v)!=start)
    tests.append([base[v],path[v],v])
 return dict(hist=dict(sorted(cost.items())),paths=tests)
def main():
 fork=json.loads((data/'fork.json').read_text())['Hidden']
 bank=fork['rows'][0]['bank']
 result={}
 for name,S,W in [('full',E,E),('separate',E,bank),('isolated',[1,4,5],E),('silent',[1,8],bank)]:
  result[name]=distances(S,W,range(256))
  print(name,result[name]['hist'])
 h=head(G);tests=[]
 for u,word,v in result['full']['paths']:
  tests+=[(True,eq(expression(word,f'a{u}'),f'a{v}')),(False,f'force(nil,0,compare(a3,c{u}),0)')]
  h.append(f'case c{u} = [other(a{u},a{v})]')
 checks('TransportPaths',h,tests)
 # Same input a1. Two positive one-step alternatives give 3 and 2.
 # All old comparator outputs agree, even for every possible label.
 h=head(G)+['case prev = [a1,a1]','case next = [turn(a2,a1),turn(a3,a1)]','read zz = [0,0]',
    'read route = [0,1]','read out = compare(produce(a1,a2),next)','read same = compare(produce(a1,a2),prev)']
 h += [f'read old{i} = compare(p{i},prev)' for i in range(8)]
 obs=vec(f'old{i}'for i in range(8))
 checks('TwoRoutes',h,[(True,eq('turn(a2,a1)','a3')),(True,eq('turn(a3,a1)','a2')),
   (False,eq('turn(a2,a1)','a1')),(False,eq('turn(a3,a1)','a1')),
   (True,'force(zz,0,other(out,route),0)'),(True,'force(zz,0,same,1)'),
   (False,f'covers({obs},out)'),(True,'derive([route],out)'),(False,'force(zz,0,out,1)'),(False,'force(zz,0,out,0)')])
 save('incidence',result)
if __name__=='__main__':main()
