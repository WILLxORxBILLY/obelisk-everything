"""Price structural words when the incidence diagram has not been disclosed."""
from swap import *
from itertools import permutations,product
from functools import lru_cache
import subprocess,os
def graph(m,flip):
 n=2*m+1
 g=[0]*n
 for i in range(m):
  x=1+2*i;y=x+1
  for a,b in [(x,y),(0,x+((flip>>i)&1))]:
   g[a]|=1<<b;g[b]|=1<<a
 return g
def travel(m,p,advice):
 w=[]
 for i in range(m):
  a,b=1+2*i,2+2*i
  if i>=p:w.extend([a,b,a])
  elif advice>>i&1:w.extend([b,a])
  else:w.extend([a,b])
 return w[::-1]
def reaches(g,w):
 t=1
 for i in w[::-1]:t^=((t&g[i]).bit_count()%2)<<i
 return t==(1<<len(g))-1
def native(m):
 n=2*m+1;V=range(2*n);J=range(1<<m)
 ids=[f'p{x}'for x in V]
 def word(w):return vec(reduce(lambda v,i:f'turn(p{i},{v})',w,f'p{j}')for j in V)
 charts=[]
 for f in J:
  g=graph(m,f)
  # Embed arbitrary Gram data faithfully by adding a dual for each independent leaf.
  paired=[x+(1<<(i+n))for i,x in enumerate(g)]+[1<<i for i in range(n)]
  h=['model Route { port '+vec(ids)+' compare = '+vec(paired)+' }','case basis = '+vec(ids),
    'read z = '+vec([0]*(2*n)),'read nil = [0]','case base = [p0]']
  root='p0'
  for j in range(m):root=f'produce({root},produce(p{2*j+1},p{2*j+2}))'
  h+=['r = '+root,'read target = compare(r,basis)']
  ask=[f'force(nil,0,compare(p{2*i+2},base),1)'for i in range(m)]
  ans=run('Pick'+str(f),h+['prove '+t for t in ask],0 if f==2**m-1 else 2)
  bits=[int(j['satisfied'])for j in ans]
  assert sum(v<<i for i,v in enumerate(bits))==f
  tests=list(zip(bits,ask));charts.append(bits)
  for p in range(m+1):
   for adv in range(1<<p):
    w=travel(m,p,adv)
    ok=reaches(g,w)
    assert ok==(adv==(f&((1<<p)-1))) and len(w)==3*m-p
    label=f'u{p}_{adv}'
    h.append('case '+label+' = '+word(w))
    tests.append((ok,f'force(z,0,other(compare(p0,{label}),target),0)'))
  checks('Chart'+str(f),h,tests)
 cols=list(map(list,zip(*charts)))
 req=dict(op='finite',input=dict(records=[0]*len(J),targets=list(J),probes=cols))
 reply=json.loads(subprocess.check_output([os.environ['FINITE']],input=json.dumps(req).encode()+b'\n'))
 assert reply['repair']['minimum']==m
 save('PrepCore',dict(request=req,reply=reply))
 labels=[f's{i}'for i in range(m)]
 checks('Keys',[f'model Bits {{ case {len(J)} }}','read route = '+vec(J)]+['read '+k+' = '+vec(c)for k,c in zip(labels,cols)],
   [(True,'derive('+vec(labels)+',s0)'),(True,'covers('+vec(labels)+',route)')]+
   [(False,'covers('+vec(sub)+',route)')for sub in combinations(labels,m-1)])
 hist=Counter(sum(reaches(graph(m,f),w)for f in J)for w in permutations(range(1,n)))
 assert max(hist)==1
 print('Incidence switches',m,'minimal travel word coverage',dict(hist))
 return dict(charts=charts,hist=hist,words=[[travel(m,p,f)for f in J]for p in range(m+1)])
def rank(rows):
 seen={}
 for v in rows:
  while v:
   k=v.bit_length()
   if k not in seen:seen[k]=v;break
   v^=seen[k]
 return len(seen)
def alltrees(n):
 verts=range(n)
 idx={a:1<<i for i,a in enumerate(combinations(verts,2))}
 @lru_cache(None)
 def splits(l,r):
  if r-l==1:return (((),(0,)),)
  out=[]
  for k in range(l+1,r):
   row=sum(idx[i,j]for i in range(l,k) for j in range(k,r))
   for (a,u),(b,v) in product(splits(l,k),splits(k,r)):
    out.append((a+b+(row,),tuple(i+1 for i in u+v)))
  return tuple(out)
 stats=Counter()
 for order in permutations(verts):
  prefix=[sum(idx[tuple(sorted((v,order[i])))]for v in order[:i])for i in range(1,n)]
  for cuts,depth in splits(0,n):
   lower=n-1-depth[order[0]]
   r=rank(cuts+tuple(prefix))-(n-1)
   assert r>=lower
   stats[r-lower]+=1
 return stats
if __name__=='__main__':
 result=native(3)
 result['rankSlack']={n:alltrees(n)for n in range(2,7)}
 print('Tree and order checks',sum(sum(t.values())for t in result['rankSlack'].values()))
 save('prepare',result)
