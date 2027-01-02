"""Independent reachability enumeration and exact support functions of exposure windows."""
import itertools,json
from pathlib import Path
from fractions import Fraction as Q
def debt(m,G):
 b=[0,0]
 for i in range(2,m):b.append(max(b[-1],b[-2]+(i in G)))
 return b
def rises(u,G):
 h=[i+2*x for i,x in enumerate(u)]
 for i,x in enumerate(h):
  if i and h[i-1]<=x or i+1<len(h) and h[i+1]<=x or i in G and h[i-2]<=x:continue
  yield u[:i]+(u[i]+1,)+u[i+1:]
def span(k,n,d,b):return max(0,k+n-b)-max(0,k-d)
def test(m,G,K):
 b=debt(m,G)
 # At every cut just after visit k, propagate minima and maxima independently to every later state.
 first={(0,)*m};mods=edges=0
 for k in range(K+1):
  low=tuple(max(0,k-i) for i in range(m))
  assert low in first and all(all(x>=y for x,y in zip(u,low)) for u in first)
  nxt=set()
  for t in range(k,K+1):
   seen=first.copy();q=list(first);later=set()
   for u in q:
    for v in rises(u,G):
     edges+=1
     if v[0]>t:later.add(v)
     elif v not in seen:q.append(v);seen.add(v)
   if k==t:nxt=later
   cap=tuple(max(0,t-y) for y in b)
   assert cap in seen and cap in {u for u in seen if any(v[0]>t for v in rises(u,G))}
   assert all(all(x<=y for x,y in zip(u,cap)) for u in seen)
   assert all(x-y==span(k,t-k,i,b[i]) for i,(x,y) in enumerate(zip(cap,low)))
   # Construct a single witness from the simultaneous minimum, independently of all other starts.
   u=low
   while u!=cap:
    u=next(v for v in rises(u,G) if all(x<=y for x,y in zip(v,cap)))
   first=later;mods+=1
  first=nxt
 return mods,edges
def run():
 counts=[test(m,{i for i in range(2,m) if mask>>(i-2)&1},5) for m in range(2,10) for mask in range(1<<(m-2))]
 stats=[len(counts),*map(sum,zip(*counts))]
 data={}
 for name,G in [('dense',range(2,129)),('sparse',{i*i for i in range(2,12)})]:
  b=debt(129,G)
  data[name]=dict(debt=b,counts=[[span(k,0,d,b[d]) for d in range(1,129)] for k in range(1,65)])
 assert all(sum(row)==k*(k+1)//2 for k,row in enumerate(data['dense']['counts'],1))
 print('panels, windows, edges',stats)
 Path('windows.json').write_text(json.dumps(dict(stats=stats,views=data),separators=(',',':'))+'\n')
if __name__=='__main__':run()
