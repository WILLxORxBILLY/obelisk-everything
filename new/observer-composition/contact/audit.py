"""Independent arithmetic on K3-10 and the gate projections."""
from collections import defaultdict
from coherent import *
def chart():
 levels=[]
 for h in g.all:
  Q=lambda x:q(x)^((x&(h^255)).bit_count()%2)
  levels.append(dict(id=h,zero=sum(1-Q(v)for v in g.all),
         E=[Q(a) for a in g.E],U=[Q(a) for a in g.U],H=[Q(a)for a in H],
         retained=[Q(a)for a in [3,35,7,39,103,71]],G=[Q(a)for a in [3,35,4,68]]))
  assert all(Q(x^y)==Q(x)^Q(y)^B(x,y)for x in g.all for y in g.E)
  assert add(Q(x) for x in H)==0
 assert [v['id'] for v in levels if len(set(v['E']))==1]==[0,255]
 assert [v['id'] for v in levels if len(set(v['U']))==1]==[0,255]
 assert sum(not any(v['retained'])for v in levels)==16
 assert [v['id']for v in levels if all(v['U'])]==[255]
 assert not any(not any(v['retained']) and not any(v['G'])for v in levels)
 assert levels[0]['zero']==levels[255]['zero']==136
 assert levels[0]['H'][4]==1 and levels[255]['H'][4]==0
 V=[7,39,103,71];R=(3,35)
 pairs=list(zip(V,V[1:]+[7]))
 assert all(rank(a+b)==3 for a,b in itertools.combinations(pairs,2))
 assert [a for a in pairs if rank(a+R)==4]==[(39,103),(71,7)]
 def cross(a):return ''.join(str(B(x,y))for x in a[:2]for y in a[2:])
 ch=[[39,103,3,35],[71,7,3,35],[3,35,4,68],[67,99,36,100],[1,2,4,8],[1,2,64,128]]
 assert [cross(a)for a in ch]==['0101','1010','1111','1111','1001','0000']
 assert all(rank(a)==4 and B(*a[:2]) and B(*a[2:])for a in ch)
 emb=[[x,x^32,y,y^64] for x in g.all for y in g.all if B(32,x)and B(64,y)and not B(32,y)and not B(64,x)and B(x,y)]
 assert len(emb)==2048 and not any(set(c)<=set(V+list(R))for c in emb)
 assert Gate(6).B(7,32)==Gate(6).B(3,32)==1 and rank([7,39,3,35])==3
 return dict(levels=levels,charts=ch,cross=list(map(cross,ch)))
def transport():
 J=[36,20,11,4,2,1,128,64,512,256]
 F=[add(c for j,c in enumerate(J)if x>>j&1)for x in range(1024)]
 b=lambda i,j:(F[i]&j).bit_count()&1
 assert len(set(F))==1024
 for i,j in itertools.combinations([140,538,553,708,884],2):
  assert not b(i,j)
  cells=Counter()
  A=[x for x in range(1024) if b(i,x)]
  C=[x for x in range(1024) if b(j,x)]
  assert len(A)==len(C)==512
  for x in A:
   omit={x,x^i,x^j,x^i^j}
   for y in C:
    if y not in omit:cells[b(x,j),b(i,y),b(x,y)]+=1
  assert cells=={(x,y,w):32768-512*x*y for x,y,w in itertools.product(range(2),repeat=3)}
 return dict(zero=32768,one=32768,mixed=195584)
def controller():
 paths=[];address=set();residuals={};labels={}
 for line in Path('peer/controller.tsv').read_text().splitlines()[1:]:
  n,y,c,r,local,j,size,parent,a,b,sign=map(int,line.split())
  assert n==len(paths) and (parent==-1 if not n else 0<=parent<n)
  u=() if not n else paths[parent]+(a,)
  assert (y,c) not in address and 0<=j<size and 0<=c<59
  address.add((y,c))
  assert y==128^add(H[t] for t in u if t!=4)
  assert b==int(n>0 and a!=4)
  assert sign==sum(x>y for i,x in enumerate(u)for y in u[i+1:]if 4 not in [x,y])%2
  suffix=(y,sign,tuple(sorted(w[len(u):]for w in words if w[:len(u)]==u)))
  assert residuals.setdefault(r,suffix)==suffix and labels.setdefault(suffix,r)==r
  paths.append(u)
 assert set(paths)==set(group(gate())) and len(paths)==231 and len(residuals)==85
 assert max(c for _,c in address)==58
 print('Blueprint 24 verified all 231 unique grade/code rows, 85 signed residuals and all parent links')
def drift():
 # Unknown signs at prefix edges. Inverse pulses use the actual inverse.
 # Comparison requests consist of all same-action terminal pairs.
 scripts=list(words)
 edges=sorted({w[:j+1] for w in words for j in range(9)if w[j]!=4})
 paths={w:sum(1<<i for i,e in enumerate(edges)if w[:len(e)]==e)for w in scripts}
 base=group(gate())
 def reduce_rows(U):
  rows={}
  for v in U:
   while v:
    i=v.bit_length()
    if i not in rows:
     rows[i]=v
     break
    v^=rows[i]
  return list(rows.values())
 tests=[paths[x]^paths[y] for x,y in itertools.combinations(scripts,2)if proj(base[x])==proj(base[y])]
 assert len(reduce_rows(paths.values()))==44 and len(tests)==314
 assert len(reduce_rows(tests))==38
 fixed=[sum(1<<i for i,e in enumerate(edges)if e[-1]==a)for a in range(4)]
 assert not any((x&k).bit_count()&1 for x in tests for k in fixed)
 # Every undesired change of orientation table from Gamma is itself a gradient.
 alt=group(actors([100^d^B(d,128)*a for d,a in zip([87,143,0,0],K)]))
 graph={x:{} for x in scripts}
 for x,y in itertools.combinations(scripts,2):
  if proj(base[x])!=proj(base[y]):continue
  graph[x][y]=graph[y][x]=(base[x]==base[y])!=(alt[x]==alt[y])
 for x in scripts:
  for y in graph[x]:
   for t in graph[x]:
    if t!=y:assert graph[x][y]^graph[x][t]==graph[y][t]
 # Sharp linear query bounds use unrestricted aggregate sums or their rank-2 quotient.
 null=[d for d in D if not q(d)]
 assert {a^b for a in null for b in null}==set(D)
 Z=[x for x in D if not B(x,z)]
 assert [a for a in Z if not any(B(a,b)for b in Z)]==[0,z]
 assert {a^b^c for a in null if a in Z for b in null if b in Z for c in [0,z]}==set(Z)
 print('Drift on',len(edges),'hit edges, 44 endpoint offsets, 314 relative tests of rank 38')
def rollback():
 # Quotients by visible grade and signed right response, full signed adjoint,
 # and literal normalized effect. No reverse letter supplied here.
 out={}
 for gam,ds in enumerate([[0]*4,[87,143,0,0]]):
  piv=[100^d^B(d,128)*a for d,a in zip(ds,K)]
  group0=group(actors(piv))
  conditions=defaultdict(list)
  for w,s in words.items():
   for j in range(10):conditions[w[:j]].append((w[j:],s,proj(group0[w]),norm(group0[w])))
  assert len(conditions)==231
  for i,name in enumerate(['gate','adjoint','literal']):
   Q=defaultdict(list);ct=Counter()
   for u,futures in conditions.items():
    grade=128^add(H[a]for a in u if a!=4)
    ct[grade]+=1
    Q[grade,tuple(sorted((r[0],r[1+i])for r in futures))].append(letters(u))
   if not i:assert len(Q)==85 and max(map(len,Q.values()))==28
   assert max(ct.values())==59
   out[name+str(gam)]=dict(states=len(Q),peak=max(map(len,Q.values())),terminal=sorted(len(v)for v in Q.values()if len(v[0])==9))
 return out
if __name__=='__main__':
 controller()
 drift()
 r=chart();r['transport']=transport();r['rollback']=rollback()
 Path('audit.json').write_text(json.dumps(r,separators=(',',':'))+'\n')
 print('Cube, 256 refinements, 2048 charts, 10 complete transport pairs',r['transport'])
 print('Residual census at fixed calibration',r['rollback'])
