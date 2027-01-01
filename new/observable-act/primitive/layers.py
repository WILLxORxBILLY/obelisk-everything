"""Two-slice degree and arbitrary F18 parity periods. Exact binary elimination."""
from bare import *
def eliminate(R,n):
 B={}
 def red(w):
  while w and w.bit_length() in B:w^=B[w.bit_length()]
  return w
 v=sum((s.bit_count()==R[-1].bit_count())<<i for i,s in enumerate(R))
 coords=[sum(((s>>j)&1)<<i for i,s in enumerate(R)) for j in range(n)]
 for k in range(n+1):
  for C in it.combinations(coords,k):
   f=(1<<len(R))-1
   for c in C:f&=c
   w=red(f)
   if w:B[w.bit_length()]=w
  if not red(v):return k
def degree(n,p):
 a=min(p,n+1-p);b=n+1-a;gap=b-a
 d=min(gap&-gap,1<<a.bit_length())
 R=[s for k in (a,b) for A in it.combinations(range(n),k) for s in [sum(1<<i for i in A)]]
 assert eliminate(R,n)==d
 take=n if gap&-gap==d else a+d-1
 assert all((((s&((1<<take)-1)).bit_count()^a)&d!=0)==(s.bit_count()==b) for s in R)
 from math import comb
 c=min(a,d-1);m=gap+d-1
 assert m+a-c<=n
 for t in range(d):
  assert (comb(m-t,c-t) if c>=t else 0)%2==comb(m-t,c+gap-t)%2
 assert comb(m,c)%2
 return dict(n=n,p=p,large=b,degree=d,rows=len(R),fixed=a-c,free=m)
def star(n,p):
 S=(1<<p)-1
 # In the dependent realization coordinate n-1 is the XOR of the preceding basis.
 states={0:0};queue=[0];d={}
 for w in queue:
  x=w if w<1<<(n-1) else w^((1<<n)-1)
  d.setdefault(x,[]).append(w)
  for a in range(n):
   if ((S^w)>>a&1)^(w.bit_count()%2):
    v=w^(1<<a)
    if v not in states:states[v]=states[w]+1;queue.append(v)
 assert all(states[w]==w.bit_count() for w in states)
 assert all(len(s)==1+(2*p==n+1) for s in d.values())
 # deletion and shortest direct word avoiding the union of all unwanted letters
 for i in range(n):
  without={w for w in states if not(w>>i&1)}
  for w in without:
   if w:assert any((w^(1<<j)) in without and w>>j&1 for j in range(n))
 return dict(n=n,p=p,parities=len(states),grades=len(d),multiplicity=len(d[0]))
def periods(actors):
 # Fundamental cycles vs full product graph on independent jobs.
 m=len(actors);path={128:0};todo=[128];H={0}
 for x in todo:
  for j,a in enumerate(actors):
   if not B(x,a):continue
   y=x^a;w=path[x]^(1<<j)
   if y not in path:path[y]=w;todo.append(y)
   v=w^path[y]
   if v not in H:H|={h^v for h in H}
 actual={(128,0)};queue=list(actual)
 for x,w in queue:
  for j,a in enumerate(actors):
   if not B(x,a):continue
   t=x^a,w^(1<<j)
   if t not in actual:actual.add(t);queue.append(t)
 assert actual=={(x,w^h) for x,w in path.items() for h in H}
 return (len(path),len(H))
def main():
 x=128
 assert B(36,96) and B(36,6) and not B(96,6) and not B(x,96) and not B(x,6)
 for a in (36,96,6,36):
  assert B(a,x);x^=a
 assert x==230
 degrees=[];bank=[]
 for n in range(3,16,2):
  for p in range(2,n+1,2):
   bank.append(star(n,p))
   if 2*p<n+1:degrees.append(degree(n,p))
 # Complete census of every nonempty actor set inside span(A,B,C).
 span=[profile([(w>>i)&1 for i in range(4)]) for w in range(1,8)]
 census=Counter(periods(list(S)) for n in range(1,8) for S in it.combinations(span,n))
 assert sum(census.values())==127
 save('layers.json',dict(degrees=degrees,star=bank,periods=[[*k,v] for k,v in sorted(census.items())]))
 print(len(degrees),'degree checks',len(bank),'dependent banks',sum(census.values()),'arbitrary subbanks',census)
 # balanced triangle. A,C hot, B=A+C. Either a direct A or C then B. Recheck by native turns.
 a,c=V['A'],V['C'];b=a^c
 terms=['turn('+expr(a)+',p7)','turn('+expr(b)+',turn('+expr(c)+',p7))']
 call('Fold',head+['case now = '+vec(terms)]+['read q'+str(j)+' = compare(p'+str(j)+',now)' for j in range(8)]+[
 'read which = [0,1]','refute covers([q0,q1,q2,q3,q4,q5,q6,q7],which)'])
if __name__=='__main__':main()
