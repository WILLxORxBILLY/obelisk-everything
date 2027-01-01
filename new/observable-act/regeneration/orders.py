"""Finite ideals up to a root event. Independent order, arithmetic and record checks."""
from tape import *
from functools import cache
def preds(e):
 v,h=e
 p=[(v,h-2)]+[(w,h-1) for w in row(v)]
 if gate(v)!=None:p.append((gate(v),h))
 return {(w,t) for w,t in p if t>=dist(w)}
def bounds(k):
 z=((0,0),2*k)
 allE=[(v,h) for h in range(2*k) for v in ball(h) if v[0]==h%2]+[z]
 idx={e:i for i,e in enumerate(allE)}
 I={z}
 for e in sorted(allE,key=lambda e:(e[1],dist(e[0])),reverse=True):
  assert preds(e)<=idx.keys()
  if e in I:I.update(preds(e))
 assert I=={(v,h) for v,h in allE if h+dist(v)<=2*k}
 assert len(I)==2*k*k+2*k+1 and len(idx)==4*k*k+1
 assert sum(F(1,1<<h) for v,h in I)==6-F(8,2**k)+F(3,4**k)
 assert sum(F(1,1<<h) for v,h in idx)==6-F(8*k+5,4**k)
 return allE,idx,I
def count(k):
 E,D,I=bounds(k)
 masks=[sum(1<<D[w] for w in preds(e)) for e in E]
 @cache
 def distributions(state):
  n=state.bit_count();c=Counter()
  for i,m in enumerate(masks):
   if state>>i&1 or m&~state:continue
   if i==len(E)-1:c[n+1]+=1
   else:c.update(distributions(state|(1<<i)))
  return c
 result=distributions(0)
 assert set(result)==set(range(len(I),len(E)+1))
 return [distributions.cache_info().currsize,dict(sorted(result.items()))]
def collision():
 # All six histories from A0 through the second A0 write. Fixed hot choices, zero faults.
 traces=[]
 for order in it.permutations(row((0,0))):
  data=defaultdict(int)
  def read(v):return data[v] if v in data else S[initial(v)][0]
  for v in [(0,0),*order,(0,0)]:
   b=update(v,lambda w:decode[read(w)])
   data[v]=nextGrade(read(v),b)
  traces.append([list(w[1] for w in order),sorted(data.items())])
 R=ids([tuple(t[1]) for t in traces]);assert R==[0]*6
 P=[[int(t[0].index(i)<t[0].index(j)) for t in traces] for i,j in it.combinations((-1,0,1),2)]
 C=core('order',R,list(range(6)),probes=P)
 assert C['repair']['minimum']==3
 native('Order',dict(snap=R,lo=P[0],outer=P[1],hi=P[2],idx=P[1],**{"o%d"%i:[j>>i&1 for j in range(6)] for i in range(3)}),
        [(0,'covers([snap],idx)'),(0,'covers([lo,hi],idx)'),*[(1,'derive([lo,outer,hi],o%d)'%i) for i in range(3)]])
 return traces
if __name__=='__main__':
 for k in range(18):bounds(k)
 counts=[count(k) for k in range(5)]
 save('orders.json',dict(histogram=counts,traces=collision()))
 print('prefix ideals and latest history multiplicities',[(s,max(c),c[max(c)]) for s,c in counts])
