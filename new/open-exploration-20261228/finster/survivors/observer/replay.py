"""Independently decode prices and evolve ordered pairs using integer arithmetic."""
from itertools import permutations,combinations
from fractions import Fraction as F
import csv,numpy as np
if not __debug__:raise RuntimeError
def data(f):return list(csv.DictReader(open(f+'.csv')))
O=data('order')
T=[r['ten']for r in O]
A=[r['zero']for r in O]
G=[''.join(p)for p in combinations('012345',2)]
assert sorted(T)==sorted(A)==G
def cost(a,b):
 return [243,7,207][len(set(a)&set(b))]
def mix(x,y):return cost(x[0],y[0])+cost(x[1],y[1])-cost(x[0],y[1])-cost(x[1],y[0])
# Direct test on the outer four bins at each end. A depth-nine design needs all
# eight off-corner differences to vanish. Normalize only the first two bins.
edges=list(permutations(G,2))
rules={x:{y for y in edges if not (set(x)&set(y)) and mix(x,y)==0}for x in edges}
count=0
for z in ('02','23'):
 for a,b in permutations(set(G)-{'01',z},2):
  p,q,r=('01',z),(z,a),(a,b)
  first=rules[p]&rules[q]&rules[r]
  last=rules[p]&rules[q]
  for x,y in first:
   for u in G:
    if (y,u) not in first or u==x:continue
    for v in G:
     if v in (x,y,r[1]) or (u,v) not in last:continue
     count+=1
assert count==0
# Direct mixed differences in the stated order, including the diagonal.
assert max(j-i for i in range(14)for j in range(i,14)if mix(T[i:i+2],T[j:j+2]))==10
for r in data('band'):
 p=A if r['order']=='zero' else T
 i,j=int(r['left']),int(r['right'])
 assert mix(p[i:i+2],p[j:j+2])==int(r['mixed_times_50'])
print('Depth ten is best. Direct outer-four obstruction verified.')
def evolve(H):
 D=np.diag([-1]+[-2]*13+[-1])+np.eye(15,dtype=np.int64,k=1)+np.eye(15,dtype=np.int64,k=-1)
 return 4*H+D@H+H@D
def profile(H):
 U=np.triu(H+H.T,1)+np.diag(np.diag(H))
 return np.r_[U.sum(0),U.sum(1)]
I=np.eye(15,dtype=np.int64)
a,b=I[1]-I[2],I[11]-I[12]
H=np.outer(a,b)+np.outer(b,a)
v=sum(H[i,j]*cost(t,u) for i,t in enumerate(T)for j,u in enumerate(T))
assert v
for t in range(11):
 assert bool(profile(H).any())==(t==10)
 H=evolve(H)
print('Two-director example, first visible at tick ten, scaled pairing',v)
w=[F(r['weight'])for r in data('price')]
Z=np.zeros_like(I)
d=0
S=data('stars')
assert len(S)==168 and len(set(r['support']for r in S))==168
for row in S:
 supp=row['support'].split()
 hits=[sum(cost(a,b)==7 for b in supp)for a in G]
 assert len(supp)==5 and set(hits)=={2,4}
 k=sum(cost(a,b)==243 for a in supp for b in supp)
 b=[int(a in supp)for a in A]
 H=np.outer(b,b)
 F0=H.cumsum(0).cumsum(1)
 assert int(row['disjoint25'])==k
 assert sum(v*x for v,x in zip(w,b+[int(F0[i,i+j])for j in range(10)for i in range(14-j)]))==k
 dual=sum(int(r['linear'])*x+int(r['square'])*F0[i,i]for i,(r,x)in enumerate(zip(O,b)))
 assert dual==int(row['dual']) and (dual>=2 if k else dual==0)
 h=int(row['signed'])
 Z+=h*H
 d+=h*k
assert d==32 and not Z.sum(0).any()
for t in range(10):
 assert bool(profile(Z).any())==(t==9)
 Z=evolve(Z)
print('All 168 static and price duals verified. Signed mixture first visible at tick nine.')
# Six-bin fixture, replay via an unfolded ordered pair. All values scaled by 2*4^t.
import json
fixture=json.load(open('six.json'))
for idx,item in enumerate(fixture['six_bin_controls']+[fixture['original_I_II'],fixture['last_four']]):
 a,b,n=[item[k]for k in ('a','b','n')]
 cuts=np.tril(np.ones((n-1,n),dtype=np.int64))
 D=np.diag([-1]+[-2]*(n-2)+[-1])+np.eye(n,dtype=np.int64,k=1)+np.eye(n,dtype=np.int64,k=-1)
 gap=[]
 for flip,tag in enumerate(['aligned','crossed']):
  p=np.zeros((n,n),dtype=np.int64)
  p[a,b+flip]=p[a+1,b+1-flip]=1
  for t,r in enumerate(item[tag]):
   v=[F(int(x),2*4**t)for x in np.diag(cuts@p@cuts.T)]
   assert v==list(map(F,r))
   if flip:gap[t]=[x-y for x,y in zip(gap[t],v)]
   else:gap.append(v)
   p=4*p+D@p+p@D
 assert gap==[list(map(F,r))for r in item['gap']]
 if n==6:
  w=[gap[t][i]for t,i in fixture['row_ti']]
  assert w==list(map(F,item['installed']))
  assert sum(v*F(r['physical_weight'])for v,r in zip(w,data('taps')))==F(int(b==a+1),2)
  assert all(2*x*4**t==row[idx] for x,(t,i),row in zip(w,fixture['row_ti'],fixture['integer_rows']))
print('All 12 original pair controls and five-weight readout passed.')
