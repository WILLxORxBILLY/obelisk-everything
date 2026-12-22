"""Independent check using maximal free sets from supersets, then direct predecessor lists."""
import json,collections,math
c=json.load(open('copy-cost.json'))['cost'];data=json.load(open('copy-result.json'))
bits=[1<<j for j in range(15)];N=len(c);top=N-1
free=[top]*N
for s in reversed(range(N)):
 for b in bits:
  if s&b:continue
  free[s]&=free[s|b]
  if c[s]!=c[s|b]:free[s]&=~b
Y=sorted(set(free));assert len(Y)==23713 and all(free[y]==y for y in Y)
pre=collections.defaultdict(lambda:collections.defaultdict(list));A={};B={}
for y in Y:
 for b in bits:
  z=free[y|b]
  if y!=z:pre[z][b].append(y)
 A[y]=1+max((A[x] for p in pre[y].values() for x in p),default=-1)
 B[y]=max((sum(B[x] for x in p if A[x]==A[y]-1) for p in pre[y].values()),default=1)
assert (A[top],B[top])==(data['height'],data['weight'])
print('stable quotient',len(Y),'height',A[top],'weight',B[top],flush=True)
# Direct depths via signatures. Use a different order and compute all layer maps at once.
classes=[c]
for i in range(5):
 old=classes[-1]
 sig=[(c[x],tuple(old[x|b] for b in reversed(bits))) for x in range(N)]
 order={r:i for i,r in enumerate(sorted(set(sig)))}
 classes.append([order[r] for r in sig])
assert [len(set(y)) for y in classes]==[3,475,11285,22417,23698,23713]
assert len(set(zip(classes[-1],free)))==len(Y)
def table(l):
 a=classes[l];p=classes[l-1];first={a[x]:x for x in reversed(range(N))}
 return {b:[(k,p[x|b]) for k,x in first.items()] for b in bits+[0]}
tables=[table(i) for i in range(1,6)]
m={y:1 for y in Y}
for t in range(21):
 if t>=5:now={classes[-1][x]:m[x] for x in Y}
 else:now={k:1 for k in set(classes[t])}
 for T in reversed(tables[:min(5,t)]):
  new=collections.Counter()
  for L in T.values():
   v=collections.Counter()
   for x,y in L:v[y]+=now[x]
   new|=v
  now=new
 out=data['dimensions'][t]
 assert sum(now.values())==out['minimum'] and [now[j] for j in dict.fromkeys(c)]==out['by_answer']
 if t>=5:m={y:m[y]+max((sum(m[x] for x in a) for a in pre[y].values()),default=0) for y in Y}
 print('matched',t,sum(now.values()),flush=True)
