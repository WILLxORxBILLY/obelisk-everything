from law import save,data
import gzip,sys,itertools as it,collections
def edges(n,g):
 return [(j,i) for i in range(n) for j in range(i) if g>>(i*(i-1)//2+j)&1]
def rows(n,g):
 t=[0]*n
 for i,j in edges(n,g):t[i]|=1<<j;t[j]|=1<<i
 return t
def load():
 t={n:[]for n in range(1,9)}
 for l in gzip.decompress((data/'census.gz').read_bytes()).decode().splitlines():
  n,g,m,*dest=map(int,l.split())
  r=rows(n,g)
  pairs=[(i,j) for i,x in enumerate(r)for j in range(n) if x>>j&1]
  assert len(pairs)==len(dest)
  t[n].append((r,m,dict(zip(pairs,dest))))
 return t
def graph(t):return [set(d.values())-{i} for i,(_,_,d) in enumerate(t)]
def components(D):
 seen=set()
 for i in range(len(D)):
  if i in seen:continue
  comp=[i];seen.add(i)
  for a in comp:
   for b in sorted(D[a]):
    if b not in seen:seen.add(b);comp.append(b)
  yield sorted(comp)
def cube(t):
 def iscube(r):
  if any(x.bit_count()!=3 for x in r):return False
  # Connected cubic bipartite 4+4 = K4,4 minus a matching.
  u={0}|{k for k in range(8)for j in range(8)if (r[0]>>j)&(r[j]>>k)&1}
  return len(u)==4 and all(not(r[i]>>j&1)for i in u for j in u)
 a,=[i for i,(r,_,_) in enumerate(t) if iscube(r)]
 return a
def summary():
 totals=[]
 for n,t in load().items():
  D=graph(t)
  assert sum(z[1]for z in t)==1<<(n*(n-1)//2)
  assert all(i in D[j]for i,d in enumerate(D)for j in d)
  C=list(components(D))
  entry=dict(n=n,shapes=len(t),hits=sum(len(q[2])for q in t),arcs=sum(map(len,D)),
          classes=len(C),isolated=sum(not d for d in D),leaves=sum(len(d)==1 for d in D),
          loops=sum(i in e.values()for i,(_,_,e) in enumerate(t)))
  print(entry);totals.append(entry)
  if n==8:
   a=cube(t);b,=D[a];comp,=[c for c in C if a in c]
   print('cube',a,t[a][0],b,t[b][0],len(comp),sum(len(D[i])for i in comp),[i for i in comp if len(D[i])==1])
   assert all(len(D[i]-{a})>=2 for i in comp if i!=a)
   save('cube',dict(slot_count=n,cube=a,neighbor=b,rows=t[a][0],neighbor_rows=t[b][0],shape_count=len(comp)))
 save('counts',totals)
if __name__=='__main__':
 if len(sys.argv)>1:(data/'census.gz').write_bytes(gzip.compress(open(sys.argv[1],'rb').read(),mtime=0))
 summary()
