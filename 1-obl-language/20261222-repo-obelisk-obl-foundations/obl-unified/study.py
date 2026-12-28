from pathlib import Path as P
from itertools import product,combinations
from functools import lru_cache
import json,hashlib,collections
def dump(f,x):P(f).write_text(json.dumps(x,sort_keys=True,separators=(',',':'))+'\n')
def sha(p):return hashlib.sha256(P(p).read_bytes()).hexdigest()
def read(p):return json.loads(P(p).read_bytes())
W=tuple(read('../obl-final-20261220/public.json')[85]['menu'])
pairs=list(combinations(range(5),2))
def bit(w,i,j):
 return (w>>pairs.index(tuple(sorted((i,j)))))&1 if i!=j else 0
def step(w,j):
 if not bit(w,j,j+1):return 0,w
 v=w
 for u in range(5):
  if u in (j,j+1):continue
  a,b=bit(w,u,j),bit(w,u,j+1)
  for k,d in ((j,b),(j+1,a^b)):
   if d:v^=1<<pairs.index(tuple(sorted((u,k))))
 return 1,v
M=[[step(w,j) for j in range(4)] for w in range(1024)]
def run(w,s):
 out=''
 for j in s:
  r,w=M[w][int(j)];out+=str(r)
 return out,w
def ans(w):return bit(w,0,3)
def group(b):return [w for w in W if ans(w)==b]
def checkpts(order,b):return tuple(run(w,order)[1] for w in group(b))
def brute_public():
 for L in range(3):
  for p in product(range(4),repeat=L):
   if tuple(len({run(w,p)[0] for w in group(b)}) for b in (0,1))==(1,1) and len({run(w,p)[0] for w in W})==2:yield ''.join(map(str,p))
e=list(combinations(range(4),2))
def solve(T,d):
 # Exhaust all fixed words. At depth h a pair cannot gain more than h additional differences.
 @lru_cache(None)
 def f(t,g,k):
  if max(g)>k:return 0,''
  if not k:return 1,''
  n=0;word=''
  for j in range(4):
   r,v=zip(*(M[w][j] for w in t))
   a,b=f(v,tuple(max(0,c-(r[x]^r[y])) for c,(x,y) in zip(g,e)),k-1)
   if a and not n:word=str(j)+b
   n+=a
  return n,word
 rec=[]
 for k in range(21):
  n,w=f(T,(d,)*6,k);rec.append(n)
  if n:
   print(T,d,k,n,w,f.cache_info(),flush=True)
   f.cache_clear()
   return dict(steps=k,count=n,first=w,counts=rec)
if __name__=='__main__':
 print(W,list(brute_public()))
 data={}
 for p,b in product(['12','21'],range(2)):
  for d in [1,2,3]:
   data[p+str(b)+str(d)]=solve(checkpts(p,b),d)
   dump('search.json',data)

