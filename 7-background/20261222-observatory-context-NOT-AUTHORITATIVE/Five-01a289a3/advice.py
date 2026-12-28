import json,collections,itertools
G=[set(map(tuple,v)) for v in json.load(open('panels.json'))]
def color(g,n=144):
 A=[[] for i in range(n)];c={}
 for a,b in g:A[a].append(b);A[b].append(a)
 for s in range(n):
  if s not in c:
   c[s]=0;q=[s]
   for i in q:
    for j in A[i]:
     if j not in c:c[j]=1-c[i];q.append(j)
     elif c[i]==c[j]:return None
 return [c[i] for i in range(n)]
def stats(g):
 v=list(set(map(frozenset,g)));print(len(g),len(v),sum(color(e)!=None for e in v),collections.Counter(map(len,v)))
 return v
A=stats(G);L=stats([set.union(*G[i*180:i*180+180]) for i in range(16)])
R=stats([set.union(*G[i::180]) for i in range(180)])
for t in [A,L,R]:
 if len(t)>30:continue
 for n in range(1,len(t)):
  v=next(((a,b) for u in itertools.combinations(range(len(t)),n) if (a:=color(set().union(*(t[i] for i in u)))) and (b:=color(set().union(*(t[i] for i in range(len(t)) if i not in u))))),None)
  if v:print('found',n,len(t));break
