from acquire import *
def moves(r):
 for i,j in it.permutations(range(8),2):
  if not rel(r,i,j):continue
  u=r.copy()
  for k in range(8):
   if k!=j and rel(r,i,k):u=flip(u,j,k)
  yield (i,j),u
import ctypes,os
fits=ctypes.CDLL(os.getenv('MATCH','./embed.so')).fits
arr=ctypes.c_uint*8
def embed(r,y):
 z=arr()
 if fits(arr(*r),arr(*h),y,z):return list(z)
from functools import lru_cache
@lru_cache(None)
def alts(a,b):
 r=flip(flip(g,*E[a]),*E[b]);u=sig(r)
 return [(i,x)for i,x in moves(r) if sig(x)!=u]
cache={}
def attempt(y,a,b):
 for m,w in cache.get((a,b),[]):
  if m&y==m:return w
 for i,x in alts(a,b):
  # a different arriving shape is witnessed by a different invariant
  j=next((j for j,v in alts(a,b)if sig(v)!=sig(x)),None)
  if not j:continue
  z=embed(x,y)
  if z:
   m=sum((rel(x,z[u],z[v])^rel(h,u,v))<<k for k,(u,v) in enumerate(E))
   w=[a,b,i,j,z];cache.setdefault((a,b),[]).append((m,w));return w
def pack(y,f):
 free=[k for k in range(28)if not f>>k&1]
 rows=[];needed=y.bit_count()-f.bit_count()
 for a,b in it.combinations(free,2):
  if a not in free or b not in free:continue
  w=attempt(y,a,b)
  if w:
   rows.append(w)
   free.remove(a);free.remove(b)
   if len(rows)>needed:return rows
 return None
def finish(options):
 packed=[];exact=[];valid=[]
 @lru_cache(None)
 def matches(x):
  z=arr()
  return [i for i,(r,_,_) in enumerate(T) if len(D[i])>1 and fits(arr(*r),arr(*g),x,z)]
 for y,f in options:
  s=pack(y,f)
  if s:
   packed.append([y,f,s]);continue
  # Remaining panels require at most one extra pre read.
  free=[k for k in range(28)if not f>>k&1]
  assert y.bit_count()-f.bit_count()<=1
  for j in range(1+y.bit_count()-f.bit_count()):
   for extra in it.combinations(free,j):
    x=((1<<28)-1)^f^sum(1<<k for k in extra)
    alt=next(((i,u)for i in matches(x) for u in sorted(D[i]) if embed(T[u][0],y)),None)
    exact.append([x,y,alt])
    if alt is None:valid.append([56-x.bit_count()-y.bit_count(),x,y])
 print('packed',len(packed),'remaining',len(exact),'valid',Counter(k for k,_,_ in valid),sorted(valid)[:4])
 save('certificate',dict(packed=packed,exact=exact,valid=sorted(valid)))
if __name__=='__main__':
 import sys
 finish([tuple(map(int,l.split())) for l in open(sys.argv[1])])
def verify():
 def read(n):return [int(l.split()[1]) for l in (data/('price'+n+'.txt')).read_text().splitlines()[1:]]
 m,n=read('Before'),read('After')
 candidates=[(i,j)for i in range(29)for j in range(29)if i+j>=28 and m[i]<=28-j and n[j]<=28-i]
 assert all((i,j)==(0,28) or 12<=j<=17 for i,j in candidates)
 obj=json.loads((data/'certificate.json').read_text())
 assert len(obj['packed'])==1042 and len(obj['exact'])==68
 for y,f,claims in obj['packed']:
  used=f
  for a,b,i,j,p in claims:
   assert not (used>>a&1 or used>>b&1) and a!=b
   used|=1<<a|1<<b
   r=flip(flip(g,*E[a]),*E[b])
   v=dict(moves(r));k=v[tuple(i)]
   assert len({sig(r),sig(k),sig(v[tuple(j)])})==3
   assert sorted(p)==list(range(8))
   assert all(y>>l&1 or rel(k,p[u],p[w])==rel(h,u,w) for l,(u,w)in enumerate(E))
  assert f.bit_count()+len(claims)>y.bit_count()
 valid=[(x,y)for cost,x,y in obj['valid'] if cost<=27]
 assert valid==[(2022000,266548684),(4185720,266482112)]
 z=arr()
 for x,y in valid:
  before={i for i,(r,_,_)in enumerate(T) if fits(arr(*r),arr(*g),x,z)}
  after={i for i,(r,_,_)in enumerate(T) if embed(r,y)}
  assert not before&after and [(i,j)for i in before for j in D[i]&after]==[(c,next(iter(D[c])))]
 print('two 27-read solutions, each excludes stasis and certifies exactly C to B for at most one hit')
if __name__=='__main__':verify()
