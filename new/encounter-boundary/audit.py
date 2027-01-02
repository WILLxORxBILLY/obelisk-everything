"""Independent verification of the compiler output. Products act on ten-bit monomials directly."""
from itertools import product,combinations,permutations
from functools import reduce
from operator import xor
from pathlib import Path
from collections import Counter
import json
assert __debug__
V=range(256)
S=[24,72,88,96,132,144,152,205,219,242]
I=[24,205,242,132,96,144,72,88,152,219]
E=[1<<i for i in range(8)]
def dot(a,b):return (a&b).bit_count()%2
def transform(a,L):return sum(dot(a,u)<<i for i,u in enumerate(L))
def kernel(a,L):return reduce(xor,(r for r in L if dot(a,r)),0)
B=[kernel(a,S) for a in V]
def q(a):return transform(a,S).bit_count()%4==2
A=[a for a in V if q(a)]
def chain(x,w):
 r=[x]
 for a in w:r.append(r[-1]^B[a] if dot(a,r[-1]) else r[-1])
 return r
def sign(a,b):
 k=0
 while b:
  i=b&-b;b-=i;k^=(a//(2*i)).bit_count()%2
 return 1-2*k
def product10(w,C):
 # Right multiplication by the terms in reverse chronological order.
 z={0:1}
 for h in reversed(w):
  a=C[h]
  z={t:z.get(t,0)+sign(t^a,a)*z.get(t^a,0) for t in set(z)|{u^a for u in z}}
 return {k:v for k,v in z.items() if v}
def basis(U):
 r=[];s={0}
 for i in U:
  if i not in s:
   r.append(i);s|={x^i for x in s}
 return r
def independent():
 data={}
 for name,L in [('parent',S),('integration',I)]:
  tabs=json.loads(Path('evidence/'+name+'.json').read_text());assert sorted(map(int,tabs))==A
  C=[transform(a,L)for a in V];assert len(set(C))==256
  cnt=0;div=0
  for h in A:
   routes=tabs[str(h)]
   assert routes[0]['probes'][0]==routes[1]['probes'][0]
   groups={};used=set()
   for x in V:
    if not dot(x,h):continue
    m=routes[dot(x,routes[0]['probes'][0])]
    U=m['probes']
    f=transform(x,U)
    k,b,u,v=next(block for block in m['planes'] if transform(x,block[0])==0)
    probe=U+[b]
    w=v if dot(x,b)else u
    addr=(f,dot(x,b))
    assert groups.setdefault(addr,(probe,w))==(probe,w)
    assert len(w)==7 and len({*w,h})==8 and all(q(a)for a in w)
    z=chain(x,w)
    assert z[-1]==(x^B[h]) and len(set(z))==8
    if B[x] in A:assert len(basis(w+[B[x]]))==4
    if tuple(w) not in used:
     used.add(tuple(w))
     assert product10(w,C)=={0:8,C[h]:8}
     for y in V:assert chain(y,w)[-1]==chain(y,[h])[-1]
     assert len(set(chain(x^B[h],w)))<8
    if name=='parent' and product10(w,[transform(a,I) for a in V])!={0:8,transform(h,I):8}:div+=1
    cnt+=1
   assert len(used)==14 and len(groups)==16
  assert cnt==15360
  data[name]=dict(inputs=cnt,words=14*len(A))
  print('Independent ten-position signed and full action audit',name,cnt,14*len(A))
  if name=='parent':
   data['changedSection']=div
   print('Using parent choices unchanged under Integration order fails on',div)
   assert div
 return data
def count():
 # Every possible unresolved direction gives a direct charged recipient obstruction.
 feasible={}
 for h in A:
  hot=[v for v in A if dot(v,B[h])]
  assert len(hot)==56
  counts=[sum(dot(v,B[y])for v in hot)for y in V if y and not dot(y,B[h])]
  assert len(counts)==127 and min(counts)>0
  feasible[h]=Counter(counts)
 assert len({tuple(sorted(m.items()))for m in feasible.values()})==1
 print('Charged obstruction multiplicities per actor',dict(sorted(feasible[1].items())))
 # For every possible silent radical plane, the quotient has minus type
 # complement to any contained charged anisotropic plane. Check sizes directly.
 U=[v for v in V if v and not q(v)]
 n=0
 for a,b in combinations(U,2):
  if dot(B[a],b)or a^b<b:continue
  Z=[v for v in V if not(dot(B[a],v) or dot(B[b],v))]
  assert len(Z)==64 and sum(q(v)for v in Z)==24
  n+=1
 print('Singular two-spaces with plus quotient',n)
 return dict(feasible[1])
def guards():
 # Coverage per grade: a monitor compares with each actor, without retiming.
 panel=[[6,9,96,144],[1,2,4,8,97,146],E]
 assert all(all(transform(B[h],u)for h in A)for u in panel)
 assert all(q(a) for a in panel[1])
 assert all(any(not transform(B[h],P)for h in A)for P in combinations(E,7))
 # For all 3-dimensional totally singular subspaces the charged directions in
 # their perp have rank four, blocking a five-charged-reader solution.
 U=[v for v in V if v and not q(v)]
 num=0
 for a,b,c in combinations(U,3):
  if a^b<=b or c in (a,b,a^b) or c!=min(c,a^c,b^c,a^b^c):continue
  if any(dot(B[i],j)for i,j in combinations([a,b,c],2)):continue
  P=[a,b,c]
  assert len(basis([x for x in A if not transform(x,P)]))==4
  num+=1
 assert num==2025,num
 # Six silent guards suffice to isolate h among charged letters at each prefix.
 silent={}
 for h in A:
  u=next(x for x in U if dot(B[x],h))
  g=basis([i for i in A if not transform(i,[B[u],B[h]])])
  assert len(g)==6 and [a for a in A if not transform(B[a],g)]==[h]
  silent[h]=g
 print('Monitors',list(map(len,panel)),'singular three-spaces',num,'isolated letters',len(silent))
 return dict(monitors=panel,silent=silent)
def example():
 h=32;x=96;w=[46,218,41,14,250,212,221];z=chain(x,w);C=[transform(a,S)for a in V]
 assert z==[96,20,38,36,194,98,182,242]
 assert chain(x,[64,32,64])==[96,244,102,242]
 assert chain(242,w)[-1]==96 and len(set(chain(242,w)))<8
 assert product10(w,C)=={0:8,520:8}
 assert all(product10(w[:j]+w[j+1:],C)!={0:8,520:8}for j in range(7))
 assert all(any(chain(y,w[:j]+w[j+1:])[-1]!=chain(y,[h])[-1]for y in V)for j in range(7))
 assert all(product10(w[:j]+[w[(j+1)%7]]+w[j+1:],C)!={0:8,520:8}for j in range(7))
 print('Control: seven omissions, seven duplicates and reverse-input hits separated')
 return dict(w=w,path=z,reverse=chain(242,w))
if __name__=='__main__':
 data=independent()
 data.update(coverage=count(),witness=example(),**guards())
 Path('evidence/audit.json').write_text(json.dumps(data,sort_keys=True,indent=1)+'\n')
