"""No optimiser needed to verify the bound."""
import json,gzip
from pathlib import Path
D=[]
for l in gzip.decompress(Path('../no-origin/data/census.gz').read_bytes()).decode().splitlines():
 n,g,m,*arc=map(int,l.split())
 if n==8:D.append(set(arc))
root=json.loads(Path('../no-origin/data/cube.json').read_text())['cube']
queue=[root];V={root}
for u in queue:
 for v in D[u]:
  if v not in V:V.add(v);queue.append(v)
assert len(V)==1242 and all(i in D[j]for i in V for j in D[i])
L={i for i in V if i in D[i]}
U=V-L
def verify(cert):
 s=cert['scale'];w=cert['weights'];I=set(cert['free'])
 assert isinstance(s,int) and s>0
 assert I<=U and all(not(D[i]&I)for i in I)
 mass={x:0 for x in U}
 for clique,k in w:
  C=set(clique)
  assert C<=U and len(C)==len(clique) and type(k)==int and k>0
  for i in C:
   assert C-{i}<=D[i];mass[i]+=k
 assert min(mass.values())>=s
 lo=len(V)-sum(k for _,k in w)//s
 hi=len(V)-len(I)
 print('shapes',len(V),'self-return sites',len(L),'loopless sites',len(U))
 print('weighted cliques',len(w),'mass',sum(k for _,k in w),'scale',s,'independent',len(I))
 print('site bounds',lo,hi)
 # An ordered tree of hidden counters can use one aggregate increment
 # on each non-increasing transition, including stays.
 mark={(i,j) for i in V for j in D[i] if i>=j}
 assert len(mark)==len(L)+(sum(len(D[i])for i in V)-len(L))//2
 assert all((i,j) in mark or i<j for i in V for j in D[i])
 print('minimum marked transition types',len(mark))
if __name__=='__main__':verify(json.loads(Path('sites.json').read_text()))
