from bridge import *
from itertools import permutations,product
def arrangements(BK):
 s=BK[:2]+BK[4:]
 q=[(s,[])]
 for frame,word in q:
  f=frame[2:]
  for a,b,c,d in permutations(range(4),4):
   if [B(x,y)for x in (f[a],f[b])for y in(f[c],f[d])]==[0,0,0,1]:
    yield word,0,f,[a,b,c,d]
  if len(word)<3:
   for i,j in product(range(6),range(2,6)):
    if B(frame[i],frame[j]):
     F=frame[:];F[j]^=F[i];q.append((F,word+[(i,j)]))
def meet(k,p,bs):
 i,j,f,(a,b,c,d)=p
 init=[];goal=[];actions=[]
 for L in bs:
  for x,y in product(range(2),repeat=2):
   init+=L[0:2]+[L[3]]
   goal+=[T(L[0],t)if x*y else t for t in init[-3:]]
   actions.append(L[0:2]+f+[f[[a,b][x]],f[[c,d][y]]])
 tabs=[bytes(T(t,v)for v in V)for t in V]
 maps=[[tabs[u]for u in v]for v in zip(*actions)]
 sets=[{bytes(u):''}for u in [init,goal]]
 levels=list(map(list,sets))
 for m in range(k):
  i=m%2
  new=[]
  for v in levels[i]:
   for c,s in zip('ZD4567UV',maps):
    if sets[i][v].endswith(c):continue
    w=b''.join(v[t*3:t*3+3].translate(h)for t,h in enumerate(s))
    if w in sets[i]:continue
    sets[i][w]=sets[i][v]+c
    if w in sets[1-i]:
     return sets[0][w]+sets[1][w][::-1]
    new.append(w)
  levels[i]=new
if __name__=='__main__':
 for l in (E,U):
  a=next(arrangements(l))
  print(a)
  print(meet(14,a,[l]))
