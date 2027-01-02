"""Explore labelled contacts modulo all permutations of the eight resident slots."""
from derive import *
from collections import Counter
import gzip,math
X=range(8)
arcs=tuple(it.permutations(X,2))
law=json.loads((data/'law.json').read_text())['table']
def rel(g,i,j):return g[i]>>j&1
def hit(g,i,j):
 c=rel(g,i,j)
 u=list(g)
 for k in X:
  if k!=j:
   y=law[rel(g,j,k)+2*rel(g,i,k)+4*c]
   if rel(g,j,k)!=y:u[k]^=1<<j;u[j]^=1<<k
 return tuple(u)
def renamed(g,p):return tuple(sum(rel(g,i,j)<<k for k,j in enumerate(p))for i in p)
def tags(g):
 c=[a.bit_count() for a in g]
 while True:
  u=[(c[i],tuple(sorted(c[j] for j in X if rel(g,i,j))))for i in X]
  h={v:i for i,v in enumerate(sorted(set(u)))}
  d=[h[v]for v in u]
  if len(set(c))==len(h):return d
  c=d
def canon(g):
 d=tags(g);best=None;group=[]
 for t in it.product(*(it.permutations([x for x in X if d[x]==i]) for i in range(max(d)+1))):
  p=sum(t,());m=renamed(g,p)
  if best==None or m<best:best=m;group=[p]
  elif m==best:group.append(p)
 return best,group
def build():
 S=canon(G)[0];states={S:0};queue=[S];depth=[0];atlas=[]
 for g in queue:
  _,autos=canon(g);adj=[]
  for i,j in arcs:
   if not rel(g,i,j):continue
   h=hit(g,i,j)
   assert hit(h,i,j)==g
   y,pp=canon(h)
   if y not in states:
    states[y]=len(queue);queue.append(y);depth.append(depth[states[g]]+1)
   adj.append([i,j,states[y],pp[0]])
  atlas.append(dict(rows=g,autos=autos,edges=adj,distance=depth[states[g]]))
 with gzip.GzipFile(filename=str(data/'graph.json.gz'),mode='wb',mtime=0) as z:
  z.write(json.dumps(atlas,separators=(',',':')).encode())
 print('graphs',len(atlas),sum(40320//len(t['autos'])for t in atlas),dict(Counter(depth)),sum(len(t['edges']) for t in atlas))
def graph():return json.loads(gzip.decompress((data/'graph.json.gz').read_bytes()))
if __name__=='__main__':build()
