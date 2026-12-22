from native import run
from lift import solve
from itertools import product
from collections import Counter
def classify(F):
 n=len(F[0])
 reach=[set([i]+[f[i] for f in F]) for i in range(n)]
 for j in range(n):
  for i in range(n):
   if j in reach[i]:reach[i]|=reach[j]
 C={tuple(j for j in range(n) if i in reach[j] and j in reach[i]) for i in range(n)}
 heights={}
 for c in sorted(C,key=lambda c:-len(reach[c[0]])):
  h=0
  for f in F:
   for j in c:
    same=sum(f[i]==j for i in c)
    if same>=2:return 'E'
    for i in range(n):
     if i not in c and f[i]==j:h=max(h,heights[i]+same)
  heights.update({j:h for j in c})
 return max(heights.values())
def sequence(F,t):
 n=len(F[0]);v=[1]*n;out=[n]
 for j in range(t):
  w=v.copy()
  for f in F:
   a=[0]*n
   for i,y in enumerate(f):a[y]+=v[i]
   w=[max(u,z) for u,z in zip(w,a)]
  v=w;out.append(sum(v))
 return out
def mix(F,G):
 n=len(F[0]);m=len(G[0])
 return [[i*m+j for i in f for j in g] for f in F+[range(n)] for g in G+[range(m)]]
count=Counter()
for f,g in product(list(product(range(3),repeat=3)),repeat=2):
 F=[f,g];h=classify(F);count[h]+=1
 a=sequence(F,40)
 assert a[:6]==solve(list(range(3)),F,5,True)['sizes']
 if h=='E':assert a[-1]>=2**(40//3)
 else:
  for _ in range(h):a=[y-x for x,y in zip(a,a[1:])]
  assert a[-1]>0 and max(a[-6:])==min(a[-6:])
print('3-state ordered pairs',count)
L=[[0,0]];G=[[0,0],[1,0]];H=[[0,0],[1,1]]
for F in [L,G,H,mix(L,L),mix(L,G),mix(G,H)]:
 print('type',classify(F),sequence(F,10))
for F,G in [(L,L),(L,G),(G,H)]:
 assert sequence(mix(F,G),32)==[u*v for u,v in zip(sequence(F,32),sequence(G,32))]
for k in [3,6]:
 f=[[i%k*k for i in range(k*k)]]
 assert sequence(f,20)==[k*k+t*(k-1)*k for t in range(21)]
# Check product of two partially observed machines with honest waits.
f=[[1,2,2],[0,1,2]];g=[[1,2,3,0],[0,0,1,2],[0,1,2,3]]
for t in range(9):
 a=solve([0,0,1],f,t,False)['D'];b=solve([0,0,0,1],g,t,False)['D']
 c=solve([2*x+y for x in (0,0,1) for y in (0,0,0,1)],mix(f,g),t,False)['D']
 assert c==a*b
 print('partial',t,a,b,c)
r=run('growth',[('finite',dict(records=[0,0,1],actions=f,targets=[0,1,2])),('finite',dict(records=[0,0,0,1],actions=g,targets=[0,1,2,3])),('finite',dict(records=[2*x+y for x in (0,0,1) for y in (0,0,0,1)],actions=mix(f,g),targets=list(range(12))))])
assert [x['memory']['states'] for x in r]==[3,4,12]
