from itertools import combinations
from collections import defaultdict,Counter
import json
G={};N=defaultdict(set)
for l in open('tri.txt'):
 a,b,c,*t=map(int,l.split());G[a,b,c]=t
 for i,j,k in [(a,b,c),(a,c,b),(b,c,a)]:N[i,j].add(k)
def cliques():
 for a,b,c in G:
  D=N[a,b]&N[a,c]&N[b,c]
  for d in D:
   if d>c:
    for e in D&N[a,d]&N[b,d]&N[c,d]:
     if e>d:yield [a,b,c,d,e]
print('five',next(cliques(),None))
def two(H,x={}):
 while 1:
  y=x.copy()
  for t in H:
   f={y[v] for v in t if v in y}
   if len(f)!=1:continue
   u=[v for v in t if v not in y]
   if not u:return
   if len(u)==1:y[u[0]]=1-next(iter(f))
  if y==x:break
  x=y
 rest=Counter(v for t in H if len({y[v] for v in t if v in y})<2 for v in t if v not in y)
 if not rest:return y or True
 u=rest.most_common(1)[0][0]
 for a in range(2):
  z=two(H,{**y,u:a})
  if z:return z
if __name__=='__main__':
 V=Counter(a for t in G for a in t)
 for n in range(5,181):
  S=set(a for a,_ in V.most_common(n));H=[t for t in G if set(t)<=S]
  if not two(H):
   print(n,'impossible',len(H));break
 else:print('possible');quit()
 for t in list(H):
  H.remove(t)
  if two(H):H.append(t)
 print(len(H),H)
 json.dump([[t,G[t]] for t in H],open('triangle-core.json','w'))
