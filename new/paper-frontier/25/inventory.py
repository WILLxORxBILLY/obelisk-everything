import json
from pathlib import Path
def words(f,fmt=False):
 out={}
 for line in Path(f).read_text().splitlines():
  g,r,*rest=line.split()
  if fmt and g[0]!='J':continue
  t,w=rest[-2:];t=int(t);r=int(r)
  assert g[0]=='J' and len(w)==t and g not in out
  adj=[0]*11
  p=0
  for i in range(11):
   for j in range(i):
    if (ord(g[1+p//6])-63)>>(5-p%6)&1:adj[i]|=1<<j;adj[j]|=1<<i
    p+=1
  for j in range(11):
   x=0
   for c in w:
    i=ord(c)-48
    x^=(((x&adj[i]).bit_count()^(i==j))&1)<<i
   assert x==(r>>j&1)*r
  out[g]=t
 return out
S=words('../20/rare20')
D={}
count=[0]*6
for i in range(2):
 rows=Path(f'dense{i}.txt').read_text().splitlines()
 nums=list(map(int,rows[0].split()[1:]))
 assert sum(int(row.split()[1]) for row in rows[1:])==nums[2]
 count=[x+y for x,y in zip(count,nums)]
 more=words(f'rare{i}.txt')
 assert nums[4]==0 and len(more)==nums[5] and not D.keys()&more.keys()
 D.update(more)
print('dense census',count)
assert count[0]+468239==1006700565 and len(S)==2962
def improve(P,f,t):
 A=words(f)
 assert set(A)=={g for g in P if P[g]>t and (t!=163 or P[g]==165)}
 print(f,len(A),sum(x>165 for x in A.values()),max(A.values()))
 return {g:min(v,A.get(g,v)) for g,v in P.items()}
P=improve(S,'sparse.txt',165)|improve(D,'paired.txt',159)
trees=words('../20/trees.txt',True)|words('extra.txt',True)
for g in P:P[g]=min(P[g],trees.get(g,1000))
P=improve(P,'tight.txt',163)
A='J?AA@AOU@I?'
assert P.pop(A)==169
print('other maximum certificate',max(P.values()))
assert max(P.values())<=163
print('All long witnesses checked on all eleven columns.')
