"""Independent weighted history audit, concrete panel decoder and missing-incidence controls."""
from laws import *
def allocate(gs,K,B):
 # Greedy two-color interchange on bipartite edges instead of regular padding.
 plan=pack(gs,B,K);tasks=[];slot=0
 for i,(g,t) in enumerate(zip(gs,plan['t'])):
  for j in range(t):
   tasks.append((i,slot//K,[(z,j) for z,c in enumerate(g) if c>j]))
   slot+=1
  for z,c in enumerate(g):
   for j in range(t,c):tasks.append((i,B,[(z,j)]))
 L=defaultdict(dict);R=defaultdict(dict)
 for i,b,items in tasks:
  a=next(x for x in range(K) if x not in L[i])
  if a in R[b]:
   c=next(x for x in range(K) if x not in R[b])
   path=[];v=i;y=c;left=True
   while y in (L if left else R)[v]:
    u,e=(L if left else R)[v][y]
    path.append((v,u,y,e) if left else (u,v,y,e))
    v=u;y=c if y==a else a;left=not left
   for l,r,j,e in path:
    assert r!=b
    del L[l][j],R[r][j]
   for l,r,j,e in path:
    k=a if j==c else c;L[l][k]=(r,e);R[r][k]=(l,e)
   a=c
  assert a not in L[i] and a not in R[b]
  L[i][a]=(b,items);R[b][a]=(i,items)
 book=[];encoder={}
 for k in range(K):
  row=[]
  for b in range(B+1):
   if k not in R[b]:continue
   i,items=R[b][k];row.append([b,i,items])
   for z,j in items:encoder[i,z,j]=k
  book.append(row)
 for i,g in enumerate(gs):
  for z,c in enumerate(g):
   for j in range(c):
    panel=book[encoder[i,z,j]]
    hits=[(u,v,w) for b,u,E in panel if b<B and u==i for v,w in E if v==z]
    if not hits:hits=[(u,v,w) for b,u,E in panel if b==B for v,w in E]
    assert hits==[(i,z,j)]
 return book
def recovery(d):
 tab=d['rows'];W=d['multiplicity'];N=0
 for n in range(1,4):
  X=list(it.product(range(4),repeat=n))
  vals=[[sum(tab[i][j]<<b for b,(i,j) in enumerate(zip(x,y))) for y in X] for x in X]
  import math
  weight=[[math.prod(W[i][j] for i,j in zip(x,y)) for y in X] for x in X]
  for s in range(1,1<<(2**n-1)):
   H=[i+1 for i in range(2**n-1) if (s>>i)&1]
   if functools_or(H)!=2**n-1:continue
   codes=[tuple((v&m).bit_count()%2 for m in H) for v in range(1<<n)]
   rows=ids(tuple(codes[x] for x in v) for v in vals)
   totals=Counter()
   for i,r in enumerate(rows):
    for j,w in enumerate(weight[i]):totals[r,j]+=w
   assert sum(totals.values())==44**n
   # Count the kernel by testing every supported difference directly.
   C=max(6**(n-t.bit_count())*4**t.bit_count()*sum(not (v&~t) and codes[v]==codes[0] for v in range(1<<n)) for t in range(1<<n))
   assert C==max(totals.values())
   N+=1
 return N
def functools_or(xs):
 r=0
 for x in xs:r|=x
 return r
def execute():
 d=json.load(open('data/derived.json'))
 # Reconstruct actual context representatives and orientation ordinals independently.
 contexts=defaultdict(dict)
 for h in d['histories']:
  for i in range(10):
   for j in range(i,10):
    contexts[h[i:j]][h[:i],h[j:]]=inv(h)
 members=defaultdict(list)
 for w,v in contexts.items():members[tuple(sorted(v))].append(w)
 rows=[]
 for sup,ws in members.items():
  by=[[w for w in ws if contexts[w][sup[0]]==s] for s in (0,1)]
  order=sorted((0,1),key=lambda s:-len(by[s]))
  rows.append(dict(context=sup[0],signs=order,words=[by[s] for s in order]))
 assert [list(map(len,r['words'])) for r in rows]==d['counts']
 save('context-map.json',rows)
 for b in (1,20):
  g=d['counts'];book=allocate(g,minimum(g,b),b)
  decoded=set()
  for panel in book:
   for _,i,items in panel:
    for z,j in items:
     w=rows[i]['words'][z][j]
     for slot,u,E in panel:
      if slot==b:
       got=rows[u]['words'][E[0][0]][E[0][1]];break
      ctx=rows[u]['context']
      if ctx in contexts[w]:
       orientation=rows[u]['signs'].index(contexts[w][ctx])
       got=rows[u]['words'][orientation][dict(E)[orientation]];break
     else:raise AssertionError('no reply or fallback')
     assert w==got;decoded.add(got)
  assert decoded==set(contexts)
  save(f'schedule{b}.json',book)
 raw=d['raw'];S=[w.replace('D','').replace('E','') for w in raw]
 F=d['successful'];A=[int(sum(a in 'BCD' for a in w)==6) for w in raw]
 Q=[int(len(s)==6) for s in S]
 assert all((q & a)==f for q,a,f in zip(Q,A,F))
 native('Clock',dict(enough=Q,counter=A,done=F,logID=d['log'],issued=[w.count('D') for w in raw]),[(0,'covers(logID,done)'),(0,'covers(counter,done)'),(1,'covers([enough,counter],done)'),(1,'force(enough,1,done,"free")'),(1,'force(counter,0,done,0)')])
 # One class per stream. Query an actual product and the retained components.
 G=list(it.product([0,1],repeat=3));P=[sum(t)%2 for t in G]
 native('Admit',dict(q=P,same=[1]*8,success=[int(all(v)) for v in G],x=[x for x,y,z in G],y=[y for x,y,z in G],z=[z for x,y,z in G]),[(0,'covers(q,success)'),(1,'force(q,1,success,"free")'),(1,'build([x,y,z],[q],0)'),(0,'build([x,y,z],[success],1)'),(1,'build([x,y,z],[success],2)')])
 probes=[[t[j] for t in G] for j in range(3)]
 for name,S in [('unrestricted',list(range(8))),('linked',[0,7])]:
  for name2,Y in [('all',[int(all(t)) for t in G]),('parity',P)]:
   result=core(name+name2,[0]*len(S),[Y[i] for i in S],probes=[[r[i] for i in S] for r in probes])
   assert result['repair']['minimum']==(3 if len(S)==8 else 1)
 print('Verified both 820-word schedules. Weighted all-active families:',recovery(d))
if __name__=='__main__':execute()
