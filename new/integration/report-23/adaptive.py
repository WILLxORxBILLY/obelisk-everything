from gate import *
import sys
def solve(Rs,N,b):
 Y=W[:N] if N!=2 else W[2:4]
 R=[(L[i]["final"] if i>=0 else O[-i-1]) for i in Rs]
 Q=[(k,'H'+str(i))for k in range(1,9)for i in range(4)]+[(k,j)for k in range(1,9)for j in range(9)if j!=7]+[(0,(i,j))for j in range(9)if j!=7 for i in range(5)]
 Q.sort(key=lambda a:a[0])
 def row(r,w,z):
  v=roster(r,z)
  return sum((B(w['g'][k]^(z*(k%2)),(H[int(j[1:])]^z)if type(j)==str else v[j])if k>0 else B(H[j[0]]^z,v[j[1]]))<<i for i,(k,j)in enumerate(Q))
 pts=[(z==0,j,row(r,w,z))for r in R for z in Z0 for j,w in enumerate(Y)]
 full=(1<<len(pts))-1
 cols=[sum(((v>>i)&1)<<l for l,(_,_,v)in enumerate(pts))for i in range(len(Q))]
 u={}
 for i,c in enumerate(cols):
  if c!=0 and c!=full:u.setdefault(min(c,c^full),i)
 # A column occurring at multiple times is relaxed to an anytime tap.
 free=set()
 for j,c in enumerate(cols):
  if c and c!=full:
   i=u[min(c,c^full)]
   if Q[i][0]!=Q[j][0]:free.add(i)
 cols=list(u.values())
 pts=[(x,j,sum((v>>i&1)<<l for l,i in enumerate(cols)))for x,j,v in pts]
 Q=[(0,Q[i][1])if i in free else Q[i] for i in cols]
 M=(1<<N)-1;HIT=[1<<i for i in range(len(Q))]
 queries=[(k,q,i)for i,((k,_),q)in enumerate(zip(Q,u))]
 groups=defaultdict(list)
 for i,(x,j,v)in enumerate(pts):groups[x,j].append(v)
 neigh=[tuple(v^a for a in groups[x,j]if a!=v)for x,j,v in pts]
 @lru_cache(None)
 def pop(g):
  w=0;r=0;xx=yy=0
  for i in Rs:
   x=g&M
   y=g>>N;z=0;s=0
   for j in range(1,8):
    a=y&M;z|=a;y>>=N
    if j in ((1,3,4)if -1<=i<5 else(1,3,5)):s+=(a&x).bit_count()
   r=max(r,s)
   xx|=x;yy|=z;g=y
  return max((xx|yy).bit_count()+r,xx.bit_count()+yy.bit_count())
 @lru_cache(None)
 def clean(g,p,b,used):
  # constant replies in a subtree may be deferred along a path for this necessary condition
  miss=set()
  while g:
   e=g&-g;g^=e
   for d in neigh[e.bit_length()-1]:
    if (d&used).bit_count()==1:miss.add(d)
  if not miss:return True
  if b==0:return False
  if b==1:return bool(reduce(int.__and__,miss))
  return True
 @lru_cache(None)
 def f(g,p,b,used):
  if pop(g)==1:return ()if clean(g,p,b,used)else None
  if pop(g)>1<<b:return None
  for k,q,i in queries:
   if k and k<p:continue
   h=g&q
   if h==g or not h:continue
   if pop(h)>1<<(b-1)or pop(g-h)>1<<(b-1):continue
   if pop(h)<pop(g-h):h=g-h
   u=f(h,k or p,b-1,used|HIT[i])
   if u==None:continue
   v=f(g-h,k or p,b-1,used|HIT[i])
   if v!=None:return (Q[i],u,v)
 r=f(full,1,b,0)
 print(Rs,N,b, f.cache_info(),r!=None,flush=True)
 return dict(layouts=Rs,n=N,budget=b,states=f.cache_info().currsize,passes=r!=None)

if __name__=="__main__":
 out=[]
 for ids in [[1,6],[-1,-2]]:
  for i in ids:
   out.append(solve([i],44,7))
   out.append(solve([i],2,4))
  out.append(solve(ids,44,8))
  out.append(solve(ids,2,4))
 assert not any(t['passes']for t in out)
 save('relax',out)
