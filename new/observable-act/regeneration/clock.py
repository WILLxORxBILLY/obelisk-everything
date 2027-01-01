"""Absolute update count from an immutable phase snapshot. No timestamps."""
from tape import *
def read(get):
 seen=[]
 def ask(d):
  seen.append(d);return get(d)
 p=ask(0);j=drops=0
 while True:
  b=ask(2*j+2)
  if b!=p:
   if ask(2*j+1)==p:return j+drops,seen
   drops+=1
  j+=1;p=b
def cap(k,d):return d+2*max(0,k-d//2)
def hard(k):
 R=2*k+6
 base=[cap(k,i) for i in range(R+1)]
 a=base[:];a[0]+=2
 states=[base,a]
 for j in range(k+1):
  # Largest of the lower plateau/ramp and a unit downward slope from the raised plateau.
  states.append([cap(k+2,d) if d<=2*j else max(x,2*k+4-(d-2*j)) for d,x in enumerate(base)])
 states.append([cap(k+2,i) for i in range(R+1)])
 for H in states:
  assert H[-1]==R and all(h>=d and (h-d)%2==0 for d,h in enumerate(H))
  assert all(abs(h-g)==1 for h,g in zip(H,H[1:]))
  assert all(h==d or h<=H[d-2] for d,h in enumerate(H) if d>=2)
 phases=[[h//2%2 for h in H] for H in states]
 conflicts=[{i for i,(x,y) in enumerate(zip(phases[0],p)) if x!=y} for p in phases[1:]]
 assert all(conflicts) and sum(map(len,conflicts))==len(set.union(*conflicts))
 assert all(read(lambda i:p[i] if i<=R else i//2%2)[0]==H[0]//2 for p,H in zip(phases,states))
 return states,phases,conflicts
def paths(k):
 # Enumerate all valid ray restrictions until first upward pair.
 def go(P):
  j=len(P)-1;h=P[-1]
  for s in [1,-1]:
   m=h+s
   if m<j+1 or (j>=1 and m>j+1 and m>P[-2]):continue
   if j%2 and m>P[-2]:yield P+[m]
   else:yield from go(P+[m])
 return go([2*k])
def run():
 checks=[];examples=[]
 for k in range(65):
  H,P,C=hard(k)
  assert len(C)==k+3 and min(C[-1])==2*k+2
  if k<=6:
   q=core('clock%d'%k,[0]*len(H),[v[0]//2 for v in H],probes=[[p[min(c)] for p in P] for c in C])
   assert q['repair']['minimum']==k+3
  if k<=12:
   count=0
   for p in paths(k):
    n,items=read(lambda i:p[i]//2%2)
    assert n==k and len(items)==k+3 and max(items)<=2*k+2
    count+=1
   checks.append(count)
  if k<=16:examples.append(dict(height=H,conflicts=list(map(sorted,C)),queries=read(lambda i:P[0][i])[1]))
 # In the native model, a two-edge change of phase is resolved by the midpoint.
 rows=[]
 for h in range(0,12,2):
  for a,b in it.product((-1,1),repeat=2):
   rows.append([h//2%2,(h+a)//2%2,(h+a+b)//2%2,int(a+b>0),int(a+b<0)])
 L=['model Shift { case '+vec('r'+str(i) for i in range(len(rows)))+' }']
 L+=['read '+n+' = '+vec(v) for n,v in zip(['p','m','q','stop','fall'],zip(*rows))]
 L+=['read one = '+vec([1]*len(rows)), 'read zero = other(one,one)',
     'read delta = other(p,q)','read side = other(p,m)',
     'read seek = change(delta,side)','read endbit = other(delta,seek)',
     'read x = other(seek,fall)','read y = other(endbit,stop)',
     'prove force(zero,0,x,0)','prove force(zero,0,y,0)',
     'refute covers([p,q],stop)','refute covers([p,m],fall)']
 call('Shift',L)
 save('clock.json',dict(ray_counts=checks,hard=examples))
 print('clock paths',checks,'disjoint lower bound through k=64')
if __name__=='__main__':run()
