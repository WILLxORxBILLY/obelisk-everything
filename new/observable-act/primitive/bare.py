"""F12 through F22. Only a single changing grade. All five calls at every cut."""
import sys
sys.path.insert(0,'../boundary')
from synthesis import *
def reach(S,x=128):
 d={x:''};queue=[x]
 for z in queue:
  for c in S:
   y=T(z,c)
   if y not in d:d[y]=d[z]+c;queue.append(y)
 return d
def run():
 R=reach(V);assert len(R)==15
 # Compute all possible effective parity vectors without assuming uniqueness.
 seen={(128,0)};work=list(seen)
 for x,w in work:
  for i,a in enumerate(V):
   y=T(x,a);n=(y,w^((x!=y)<<i))
   if n not in seen:seen.add(n);work.append(n)
 assert len(seen)==len(R)
 L=dict(seen)
 delete={a:reach([b for b in V if a!=b]) for a in V}
 for x,w in work:
  assert w==sum((x not in delete[a])<<i for i,a in enumerate(V))
  assert len(R[x])==w.bit_count()
  assert w==(sig(x^128)^(31*(1-q(x))))
  assert T(x,'E')==x or q(T(x,'E'))!=q(x)
  assert all(T(x,a)==x or q(T(x,a))==q(x) for a in 'ABCD')
 # The ACTUAL extension is a separate unknown from the whole map of possible futures.
 cases=[(x,h) for x in R for h in ['','A','B','C','D','E','AA']]
 here=[x for x,h in cases];after=[T(x,h) for x,h in cases]
 act=[int(bool(h)) for x,h in cases];move=[int(T(x,h)!=x) for x,h in cases]
 first=[int(bool(h) and T(x,h[0])!=x) for x,h in cases]
 core('pending',here,act,probes=[after,first])
 native('Stop',dict(present=here,after=after,issued=act,changed=move,first=first),[
  (0,'covers(present,issued)'),(0,'covers(present,changed)'),(0,'covers([present,after],issued)'),
  (0,'covers([present,after],first)'),(1,'covers([present,after],changed)'),
  (1,'force(present,128,changed,"free")'),(1,'force(changed,1,issued,1)')])
 # Derive AND and probe prices in the original native calculus, from actual turn expressions.
 H=[h+c for h in R.values() for c in ['']+list(V)]
 X=[T(128,h) for h in H]
 # Input grade coefficients in the paid basis, no receipt supplied.
 lines=head+['case now = '+vec(turns(h,'p7') for h in H)]+readQ('now')
 lines+=['read one = '+vec([1]*len(H)),'read ebit = other(one,mark)','read zero = other(one,one)']
 for i,a in enumerate('ABCDE'):
  val='ebit' if i==4 else 'other('+('other(one,'+a.lower()+')' if sig(128)>>i&1 else a.lower())+',ebit)'
  lines+=['read goal'+a+' = '+vec((L[x]>>i)&1 for x in X),
          'read diff'+a+' = other('+val+',goal'+a+')','prove force(zero,0,diff'+a+',0)']
 call('Bare',lines)
 lines=[l.replace(l[l.index('['):],vec(list(l[l.index('[')+1:-1].split(','))[::6])) if l.startswith('read ') and ' = [' in l else l for l in lines]
 lines[2]='case now = '+vec(turns(h,'p7') for h in H[::6])
 lines+=['prove build([a,b,c,d],[goalE],2)','refute build([a,b,c,d],[goalE],1)']
 call('Price',lines)
 # No silent-service discriminator at the original cut, even with every comparison.
 H=['ABCD','ABCDE','','AA','AE','AEE','AEEE','AEC']
 lines=head+['case actual = '+vec(turns(h,'p7') for h in H)]
 for i in range(8):lines+=['read r'+str(i)+' = compare(p'+str(i)+',actual)']
 lines+=['read service = '+vec(int('E' in h) for h in H),'read empty = '+vec(int(not h) for h in H),
         'refute covers([r0,r1,r2,r3,r4,r5,r6,r7],service)','refute covers([r0,r1,r2,r3,r4,r5,r6,r7],empty)']
 call('Erased',lines)
 # Confirm rank and explicit two-action alternatives after removing the alphabet restriction.
 assert all(any(B(z,1<<i) for i in range(8)) for z in range(1,256))
 bypass={}
 for y in range(1,256):
  if y==128:continue
  z=next(z for z in range(1,256) if B(128,z) and B(y,z) and (128^z) not in V.values() and (y^z) not in V.values())
  bypass[y]=[128^z,y^z]
 probes=[[B(x,a) for x in R] for a in src['roots']['E']]
 r=core('odd',[0]*15,[L[x] for x in R],probes=probes)
 assert r['repair']['minimum']==4
 save('orbit.json',dict(actors=V,words=R,odd=L,without=delete,unrestricted=bypass))
 print('Bare',len(H),'erasure cases,',len(cases),'extensions,',len(X),'native endpoints,',len(bypass),'bypasses',L)
if __name__=='__main__':run()
