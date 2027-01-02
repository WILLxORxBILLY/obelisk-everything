"""Compare both complete channels by exact equality of their probability masses in the character basis."""
from coherent import *
def hashprice(n):
 q=n-1
 cost=[0]+[sum(i*(i-1) for i in [q//m+int(s<q%m)for s in range(m)]) for m in [1,2,3]]
 assert 3*cost[2]>q*(q-1)
 return cost
def protocol(d=3):
 A=list(product(range(3),repeat=d));o=A[0];N=len(A)
 def dot(x,y):return sum(a*b for a,b in zip(x,y))%3
 r=Counter(min(x,diff(o,x))for x in A)
 assert len(r)==(N+1)//2
 bucket=Counter()
 for u,v in product(A[1:],repeat=2):
  m=sum(w for t,w in r.items()if dot(t,u)==dot(t,v))
  assert m==(N if u==v else N//3)
  bucket[m]+=1
 z=Counter()
 for t,w in r.items():
  for a,b in product(A,repeat=2):
   msg=3 if a==o else dot(t,a)
   # First site picks which contribution bears the phase. Receiver needs only msg and t.
   chosen=b if msg!=3 and msg==dot(t,b) else o
   for h in ((o,a,b),(a,o,b)):
    z[tuple(diff(y,chosen)for y in h)]+=w
 assert sum(z.values())==2*N**3
 for h,v in z.items():
  assert h.count(o)==max(Counter(h).values())
 if N==27:
  assert {u:F(v,2*N**3)for u,v in z.items()}==table(3)
  print('matched all joint channel weights / markers',len(r),'same-bucket counts',sorted(bucket.items()))
  print('ordered collisions for 1/2/3 buckets',hashprice(N)[1:])
  # Ignore the special a=0 marker: a=0,b!=0 and t=0 picks b, losing the majority.
  assert dot(o,A[1])==0
  bad=tuple(diff(v,A[1])for v in (o,o,A[1]))
  assert bad.count(o)==1 and max(Counter(bad).values())==2
  assert F(1,3)<F(N+1,3*N+1)<maximum(N,3)
  save('evidence/routing.json',dict(seed=[[''.join(map(str,x)),n]for x,n in r.items()],
      pairs=N*N,checks=2*N**3,weights=len(z),cap=str(F(N+1,3*N+1))))
if __name__=='__main__':protocol()
