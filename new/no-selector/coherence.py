"""Ask native turn for transport along a spanning tree, then close the loops."""
from cube import *
from collections import deque
import os,subprocess
def test(A,g,r,key):
 B=lambda x,y:(r[x]&y).bit_count()%2
 T=lambda b,x:x^b if B(b,x)else x
 root=A[0];adj={x:[y for y in A if B(x,y)]for x in A}
 q=deque([root]);tree={root:None};h=head(g);ts=[]
 for i,e in enumerate(E):h.append(f'f{root}_{i} = a{e}')
 while q:
  x=q.popleft()
  for y in adj[x]:
   if y in tree:continue
   tree[y]=x;q.append(y)
   for i in range(8):h.append(f'f{y}_{i} = turn(produce(a{x},a{y}),f{x}_{i})')
 # Check each image on the basis by asking native force against eight ports.
 # A direct comparison row test validates each derived linear map below.
 H={root:E}
 for y,x in tree.items():
  if x is None:continue
  H[y]=[T(x^y,e)for e in H[x]]
  h+=['case mapped'+str(y)+' = '+vec(f'f{y}_{i}'for i in range(8))]
  for j,e in enumerate(E):
   name=f'v{y}_{j}'
   h+=[f'read {name} = '+vec(B(e,u)for u in H[y])]
   ts.append((True,f'force(zero,0,other(compare(a{e},mapped{y}),{name}),0)'))
 checks('Spine'+key,h,ts)
 # Ask native force for loop errors on a batch of edges incident to neighbours of root.
 basis={};chosen=[]
 # Spread the queries over the entire star. A contiguous prefix can miss a dimension.
 star=[(a,b) for a,b in combinations(adj[root],2) if B(a,b)]
 h=head(g);qs=[];ids=[]
 for n in range(96):
  a,b=star[n*len(star)//96];e=E[n%8];ids.append((a,b,e))
  for j in range(8):
   h.append(f'case l{n}_{j} = [turn(produce(a{a},a{b}),a{H[a][j]})]')
   h.append(f'case r{n}_{j} = [a{H[b][j]}]')
   qs.append(f'force(nil,0,other(compare(a{e},l{n}_{j}),compare(a{e},r{n}_{j})),0)')
 rows=run('AskLoop'+key,h+['prove '+q for q in qs],2)
 checks('Loop'+key,h,[(s['satisfied'],q)for s,q in zip(rows,qs)])
 for i,(a,b,e)in enumerate(ids):
  row=sum(int(not s['satisfied'])<<j for j,s in enumerate(rows[8*i:8*i+8]))
  assert row==sum(B(e,T(a^b,x)^y)<<j for j,(x,y)in enumerate(zip(H[a],H[b])))
  w=row
  while w:
   k=w.bit_length()
   if k in basis:w^=basis[k]
   else:basis[k]=w;chosen.append((a,b,e,row));break
 print(key,len(basis),'native rows')
 assert len(basis)==7
 V=range(256)
 trial=lambda y,u:reduce(int.__xor__,[x for j,x in enumerate(H[y])if u>>j&1],0)
 labels=[f'r{i}'for i in range(len(chosen))]
 cols=[[(row&u).bit_count()%2 for u in V]for a,b,e,row in chosen]
 survivors=[[u for u in V if not any(c[u]for c in cols[:i])]for i in range(8)]
 assert survivors[-1]==[0,root]
 for u in survivors[-1]:
  F={x:trial(x,u)for x in A}
  assert all(F[x]==(x if u else 0)for x in A)
  assert all(T(x^y,F[x])==F[y] for x in A for y in adj[x])
 # Independently test every loop against all 256 possible references by linear substitution.
 bad=[0]*256
 for a in A:
  for b in adj[a]:
   if b<=a:continue
   errors=[T(a^b,x)^y for x,y in zip(H[a],H[b])]
   values=[0]
   for z in errors:values.extend([v^z for v in values])
   for u,v in enumerate(values):bad[u]+=int(bool(v))
 assert [i for i,v in enumerate(bad)if not v]==survivors[-1]
 h=['model Selector { case 256 }','read ok = '+vec(int(not v)for v in bad),'read moving = '+vec(int(u!=0)for u in V),
    'read seed = '+vec(V)]+[f'read {k} = '+vec(c)for k,c in zip(labels,cols)]
 checks('Survive'+key,h,[(True,f'derive({vec(labels)},ok)')]+[(False,f'covers({vec(L)},ok)')for L in combinations(labels,6)]+[
  (False,'force(ok,1,moving,1)'),(False,'force(ok,1,moving,0)'),(False,'covers([ok],seed)')])
 req=dict(op='finite',input=dict(records=[0]*256,targets=[int(not v)for v in bad],probes=cols))
 reply=json.loads(subprocess.check_output([os.environ['FINITE']],input=json.dumps(req).encode()))
 assert reply['repair']['minimum']==7
 save('Repair'+key,dict(request=req,reply=reply))
 print(key,len(A),sum(map(len,adj.values()))//2,'edges',list(map(len,survivors)),'survivors',survivors[-1])
 return dict(tree=tree,chosen=chosen,bad=bad,counts=list(map(len,survivors)))
def main():
 r=json.loads((data/'cube.json').read_text())['rows'];g=[r[e]for e in E]
 save('coherence',{k:test(A,g,r,k)for k,A in [('Ports',closure(E,lambda x,y:(r[x]&y).bit_count()%2)),('Full',list(X))]})
if __name__=='__main__':main()
