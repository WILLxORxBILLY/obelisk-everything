from connected import base,bit,nz,square,checkgraph
from math import gcd
from native import run
def inverse(Gs,v):
 # first dependence using only current and forward observations
 B={}
 for j,G in enumerate(Gs):
  a,c=G[v],bit(j)
  while a:
   i=a.bit_length()-1
   if i not in B:
    B[i]=(a,c)
    break
   u,w=B[i];a^=u;c^=w
  if a==0:
   assert c&1
   ans=0
   for i in nz(c>>1):ans^=Gs[i][v]
   return j,ans
 raise ValueError
def graphs(R):
 n=sum(2**r+1 for r in R);P=base(n)
 def G(t):
  A=P.copy();z=0
  for r in R:
   m=2**r+1;s=2**(t%(2*r))
   for i in range(m):
    for a in range(3):
     for b in range(3):
      if a==b:continue
      x=7*(z+i)+a;y=7*(z+((i+s)%m))+b
      A[x]^=bit(y);A[y]^=bit(x)
   z+=m
  return A
 return G
def check(R):
 g=graphs(R);Gs=[g(t) for t in range(-1,max(R)+2)]
 for A,B in zip(Gs,Gs[1:]):checkgraph(A);assert square(A)==B
 h=1;rs=set()
 for i,v in enumerate(Gs[0]):
  r,x=inverse(Gs[1:],i)
  assert v==x;rs.add(r)
  period=next(j for j in range(1,max(R)+1) if Gs[j+1][i]==Gs[1][i])
  assert period==r;h=h*r//gcd(h,r)
 print('periods',R,'vertices',len(Gs[0]),'inverse checks',len(Gs[0]),'ranks',sorted(rs),'whole period',h)
check([2,3,4,5,6,7,8])
# deterministic circular phase with a simultaneous window of two contact tests
R=[3,4,5];g=graphs(R);n=60
starts=[0,7*9,7*(9+17)]
records=[[int(g(i)[x]==g(0)[x]) for x in starts] for i in range(n)]
res=run('periods',[('finite',dict(records=[r[:k] for r in records],actions=[[(i+1)%n for i in range(n)]],targets=[i%d for i in range(n)])) for k,d in enumerate([3,12,60],1)])
assert [z['memory']['states'] for z in res]==[3,12,60]
print('reusable memory', [z['memory']['states'] for z in res])
