"""Reachable ideals of an asynchronous ray with arbitrary inward links."""
from phase import *
from math import comb
def cap(M,n,k):
 b=[0]*n
 for i in range(2,n):b[i]=max(b[i-1],b[i-2]+int(i in M))
 return tuple(max(0,k-r) for r in b)
def legal(h,M,i):
 if any(h[j]<h[i] for j in (i-1,i+1) if 0<=j<len(h)):return False
 return i not in M or h[i-2]!=h[i]
def step(u,i):
 return u[:i]+(u[i]+1,)+u[i+1:]
def audit():
 count=0;states=0;events=0
 for n in range(2,11):
  for m in range(1<<(n-2)):
   M={i for i in range(2,n) if m>>(i-2)&1};k=4
   caps=[cap(M,n,t) for t in range(k+1)]
   ceiling=caps[-1];seen={(0,)*n};queue=list(seen)
   for u in queue:
    h=[i+2*j for i,j in enumerate(u)]
    choices=[i for i in range(n) if legal(h,M,i)]
    assert choices and all(abs(a-b)==1 for a,b in zip(h,h[1:]))
    assert all(a<=b for a,b in zip(u,caps[u[0]]))
    active=[i for i in choices if i or u[0]<k]
    if not active:assert u==ceiling
    for i in active:
     v=step(u,i);events+=1
     if v not in seen:queue.append(v);seen.add(v)
   assert all(c in seen for c in caps)
   count+=len(caps);states+=len(seen)
 print('ray ceilings',count,'states',states,'edges',events)
 return [count,states,events]
def diamond():
 # Native formula for a rooted two-hop gate. p=(h div 2) mod 2.
 rows=[]
 for h in range(8):
  for dl,dr,dg in it.product([-1,1],repeat=3):
   l=h+dl;r=h+dr;g=l+dg
   rows.append((h%2,h//2%2,l//2%2,r//2%2,g//2%2,int(l>h and r>h),int(l>h and r>h and g>h)))
 cols=list(zip(*rows))
 L=['model Causal { case '+vec('c'+str(i) for i in range(len(rows)))+' }']
 L+=['read '+a+' = '+vec(col) for a,col in zip(['side','selfp','lp','rp','gp','near','paid'],cols)]
 L+=['read unit = '+vec([1]*len(rows)),
     'read elt = other(unit,other(side,selfp))','read a = other(elt,lp)','read b = other(elt,rp)',
     'read both = change(a,b)','read firing = change(both,other(gp,selfp))',
     'read zero = other(unit,unit)','read p = other(firing,paid)','read q = other(both,near)',
     'prove force(zero,0,p,0)','prove force(zero,0,q,0)',
     'refute covers([side,selfp,lp,rp],paid)','prove derive([side,selfp,lp,rp,gp],paid)']
 call('Permit',L)
 cr=core('inward',ids([v[:4] for v in rows]),list(cols[-1]),probes=[list(cols[4])])
 assert cr['repair']['minimum']==1
def run():
 counts=audit();diamond()
 plots={}
 for name,m in [('all',set(range(2,200))),('squares',{j*j for j in range(2,15)}),
                ('powers',{2**j for j in range(1,9)}),('none',set())]:
  plots[name]=[cap(m,160,k) for k in range(1,10)]
  if name=='all':
   assert all(sum(t)==k*(k+1) for k,t in enumerate(plots[name],1))
 save('wave.json',dict(counts=counts,ceiling=plots))
if __name__=='__main__':run()
