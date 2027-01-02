from past import *
T=load()[8];D=graph(T);c=cube(T);b,=D[c];g=T[c][0];h=T[b][0]
E=list(it.combinations(range(8),2))
def rel(g,i,j):return (g[i]>>j)&1
def flip(g,i,j):
 q=g[:];q[i]^=1<<j;q[j]^=1<<i;return q
def sig(g):return tuple(sorted((r.bit_count(),sum((r&x).bit_count()for k,x in enumerate(g)if r>>k&1))for r in g))
import collections
index=collections.defaultdict(list)
for i,(r,_,_) in enumerate(T):index[sig(r)].append(i)
def cand(r):return index[sig(r)]
def locate(r):
 for i in cand(r):
  t=T[i][0]
  for p in it.permutations(range(8)):
   if all(t[k].bit_count()==r[a].bit_count() for k,a in enumerate(p))and all(rel(t,u,v)==rel(r,p[u],p[v])for u,v in E):return i,p
 raise ValueError
def prepare(g,h,suffix):
 forced=Counter();dest=[]
 for k in range(-1,len(E)):
  if k<0:j=locate(h)[0]
  else:
   j,p=locate(flip(h,*E[k]));dest.append([j,p])
  for i in D[j]:
   if len(D[i if suffix=='Before' else j])>1:
    forced[i]|=(1<<28 if k<0 else 1<<k)
 assert locate(g)[0] not in forced
 save("mutant"+suffix,dict(edges=E,post=dest))
 s=' '.join(map(str,g))+'\n'
 for i in sorted(forced):
  s+=' '.join(map(str,[forced[i]]+T[i][0]))+'\n'
 return s
if __name__=='__main__':
 import subprocess,os
 for x,y,name in [(g,h,'Before'),(h,g,'After')]:
  run=subprocess.run([os.environ.get('PRICE','./price')]+(['list'] if name=='After' else []),input=prepare(x,y,name).encode(),capture_output=True,check=True)
  (data/('price'+name+'.txt')).write_bytes(run.stdout)
  if name=='After':(data/'options.txt').write_bytes(run.stderr)
  print(name,run.stdout.decode().splitlines()[0])
