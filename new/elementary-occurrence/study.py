"""Exact checks on the two-port model, partition calculus, and historical bank."""
import json, itertools as it, collections, pathlib, hashlib
from functools import reduce
from operator import xor
P=pathlib.Path(__file__).resolve().parent.parent/'encounter-boundary'
def save(name,data):
 pathlib.Path('evidence/'+name+'.json').write_text(json.dumps(data,sort_keys=True,separators=(',',':'))+'\n')
def parity(x):return x.bit_count()&1
def plus(xs):return reduce(xor,xs,0)
def dot(x,y):return parity(x&y)
def span(basis):
 s=[0]
 for a in basis:s += [a^b for b in s]
 return s
# Grades are masks in the original 8-port basis. A case number is a dual mask.
R=[22,41,73,134,97,146,148,104]
B=span(R)
V=range(256)
E=[1<<i for i in range(8)]
def pair(a,x):return dot(B[a],x)
def q(a):return parity(a)^plus((pair(i,a&(i-1)) for i in E if a&i))
A=[a for a in V if q(a)]
def tx(a,x):return x^a if pair(a,x) else x
def probe(x,L):return sum(pair(a,x)<<i for i,a in enumerate(L))
def edge(x,y):return q(x)==q(y) and pair(x,y)
U=[6,9,96,144]
C=[1,2,4,8,97,146]
def partition():
 # Variation = number of nonzero point masses on a finite Boolean algebra.
 # r tracks a normalized net residue modulo m. Try all partitions using restricted growth strings.
 def parts(n):
  if n==0:yield ();return
  for p in parts(n-1):
   for a in range(max(p,default=-1)+2):yield p+(a,)
 out=[]
 for m,n in [(2,6),(8,4)]:
  ps=list(parts(n))
  assert len(set(ps))==len(ps)
  for w in it.product(range(m),repeat=n):
   scores=[]
   for p in ps:
    z=[0]*(max(p)+1)
    for a,b in zip(p,w):z[a]=(z[a]+b)%m
    assert sum(z)%m==sum(w)%m
    scores.append(sum(a!=0 for a in z))
   assert max(scores)==sum(a!=0 for a in w)
  assert all(k%m!=1 for k in range(2,m+1)) and (m+1)%m==1
  # Every union of three coarse cells, refined once. Point concentration and diffuse copies agree.
  k=m+1
  for w in it.product(range(m),repeat=3):
   for mask in range(8):
    total=sum(w[i] for i in range(3) if mask>>i&1)
    assert k*total%m==total%m
  out.append([m,n,len(ps),m**n,len(ps)*(m**n)])
 # Literal rank-one lift R=(1+i)/sqrt(2).
 u,v=1,0
 powers=[]
 for j in range(1,10):
  u,v=u-v,u+v;powers.append([u,v])
  assert (u==v and u>0 and u*u*2==1<<j)==(j in (1,9))
 assert powers[2]==[-2,2] and powers[-1]==[16,16]
 for n in (3,9):
  for d in range(5):
   assert pow(n,d,n-1)==1
   for j in range(n**d+1):assert (n*j-j)%(n-1)==0
 print('Boolean finite audits [modulus, points, partitions, maps, tests]',out)
 return dict(finite=out,powers=powers)
def monitors():
 assert all(B[B[x]]==x for x in V)
 assert len(A)==120 and all(q(x^y)==q(x)^q(y)^pair(x,y)for x in V for y in V)
 edges=[(i,j)for i,j in it.combinations(V,2)if edge(i,j)]
 assert len(edges)==7680 and all(tx(x^y,x)==y and q(x^y) for x,y in edges)
 assert sum(q(x) for x,y in edges)==3360
 L=[1]
 while len(L)<4:
  L.append(next(i for i in A if i not in span(L) and all(not pair(i,j)for j in L)))
 # Colour the zero fibre (singular) by a compatible nonzero coset.
 colour=[]
 for x in V:
  u=probe(x,U)
  if not u:
   assert not q(x)
   u=next(i for i in range(1,16) if not parity(i&span(U).index(x)))
  colour.append(u)
 assert set(colour)==set(range(1,16))
 assert sorted(collections.Counter(colour[x] for x in A).values())==[8]*15
 specials=[h for h in range(16) if not any(probe(x,L)==h for x in A)]
 assert specials==[15]
 choices=[next((a for a in A if probe(a,L)==h),None)for h in range(16)]
 def code(x):
  l=probe(x,L);z=choices[l]
  return l+16*(pair(x,z)if z else 0)
 assert all(code(x)!=code(y)for x,y in edges if q(x))
 fail=sum(code(x)==code(y)for x,y in edges)
 assert fail==64
 # Elementary adversary, every one of the eight adjacent rivals differs on just one bit.
 assert all(pair(255,B[i]) and q(B[i]) and probe(255,E)^probe(255^B[i],E)==i for i in E)
 data={}
 for name,H in [('any',U),('charged',C),('basis',E)]:
  f=[]
  for r in range(len(H)+1):
   misses=[(x,y) for x,y in edges if probe(x,H[:r])==probe(y,H[:r])]
   f.append([len(misses),list(misses[0])if misses else []])
  assert f[-1][0]==0 and f[-2][0]>0
  data[name]=[H,f]
 # Separate lack of a charged probe spanning a special restriction from lack of a charged input.
 assert all(sum(not pair(a,x)for x in A)==64 for a in A)
 print('Displacements',len(edges),'charged subset',sum(q(x)for x,y in edges),'codes',len(set(colour)),'adaptive L',L,'forced branch misses',fail)
 return dict(A=A,B=B,L=L,last=choices,code=colour,mon=data,blind=fail)
def strict():
 # Recheck every rewrite row, including exact signed equality in the TEN-position algebra.
 totals=[]
 for name,rows in [('parent',[24,72,88,96,132,144,152,205,219,242]),('integration',[24,205,242,132,96,144,72,88,152,219])]:
  table=json.loads((P/'evidence'/(name+'.json')).read_text())
  cols=[sum(dot(a,x)<<i for i,x in enumerate(rows)) for a in V]
  assert all(cols[a].bit_count()%4==2*q(a) for a in V)
  def multiply(w):
   Z={0:1}
   for a in w:
    y=Z.copy();h=cols[a]
    for k,j in Z.items():
     s=sum((k&((1<<i)-1)).bit_count() for i in range(10)if h>>i&1)
     y[h^k]=y.get(h^k,0)+(-1)**s*j
    Z={i:c for i,c in y.items()if c}
   return Z
  verified=set();images={};n=0
  def choose(h,x):
   r=table[str(h)]
   t=r[dot(x,r[0]['probes'][0])]
   k=next(k for k in t['planes']if all(not dot(u,x)for u in k[0]))
   return tuple(k[2+dot(x,k[1])])
  root=None
  for h in A:
   for x in V:
    if not dot(x,h):continue
    w=choose(h,x);n+=1
    if w not in verified:
     assert len(w)==7 and len({*w,h})==8 and all(q(i)for i in w)
     assert multiply(w)=={0:8,cols[h]:8}
     assert all(reduce(lambda y,a:tx(a,y),w,v)==tx(h,v) for v in E)
     verified.add(w)
    path=[x]
    for i in w:
     y=path[-1]
     assert dot(i,y) and q(i)
     path.append(y^B[i])
    assert len(set(path))==8 and path[-1]==x^B[h]
    if h==32 and x==96:root=[list(w),path]
    images[h,x]=[(i,y)for i,y in zip(w,path)]
  assert n==15360 and len(verified)==1680
  assert all(t in images for row in images.values()for t in row)
  # Reconstruct several entire levels and verify every older cut.
  z=[(32,96)];sizes=[]
  for d in range(6):
   sizes.append([len(z),len(set(z))])
   y=[kid for c in z for kid in images[c]]
   assert [(b^B[a])for a,b in y]==[b for a,b in y[1:]]+[242]
   assert [b for a,b in y[::7]]==[b for a,b in z]
   z=y
  print(name,'all',n,'rewrites closed, root',root,'sizes',sizes)
  totals.append(dict(name=name,root=root,sizes=sizes,verified=len(verified)))
 return totals
if __name__=='__main__':
 assert __debug__
 save('results',dict(regions=partition(),probes=monitors(),strict=strict()))
