"""Sharp common-lift checks. Integer coordinates are for external audit only."""
import audit as m,sys,json,os
from pathlib import Path
from collections import Counter
sys.path.insert(0,'../../witness/peer')
from native import run,csv
m.init(8)
actors=[23,142,178,212]
def span(A,x): return m.rank(A+[x])==len(A)
def close(p,w=None):
 A=p[:]
 for i,a in enumerate(A):
  for b in A[:i+1]:
   z=m.Y(w,a,b) if w is not None else m.Y(0,a&255,b&255)^(m.Y(1,a>>8,b>>8)<<8)
   if not span(A,z):A.append(z)
 return A
def audit():
 assert all(m.L[m.L[x]]==x for x in range(256))
 assert m.rank(actors)==m.rank([x^m.L[x]for x in range(256)])==4
 for x in range(256):
  y=x
  for a in actors:y^=a*m.B(a,y)
  assert y==m.L[x]
 stats=Counter()
 for x in range(256):
  for a in (16,32,64,128):
   if not m.B(x,a):continue
   p=[x,x^a]
   left,right=[close(p,w) for w in (0,1)]
   assert len(left)<8 or len(right)<8
   proj=all(span(W,t) for W in (left,right) for t in actors)
   if not proj:stats['blocked']+=1;continue
   W=close([u*257 for u in p])
   assert all(span(W,t*257)for t in actors)
   stats['reachable'+str(len(W))]+=1
 assert stats=={'blocked':416,'reachable14':32,'reachable15':64}
 bad=close([7,39],1)
 assert len(bad)==5 and not span(bad,23)
 assert len(close([7*257,39*257,3*257]))==16
 A=[3,35,63,173]
 T=actors+A[:2]
 S=[m.lin(A,i)for i in range(16)]
 assert m.rank(T)==6 and m.rank(A)==4 and all(span(T,x)for x in A)
 for w in range(2):
  assert all(not span(T,m.Y(w,x,y))or m.Y(w,x,y)in S for x in S for y in S)
  words=A+[45,75,11]
  assert [m.Y(w,3,3),m.Y(w,35,35),m.Y(w,3,35),m.Y(w,45,45),m.Y(w,3,45)]==words[2:]
  assert [m.lin(words,i) for i in [70,10,15,63]]==actors
 return dict(block=bad,census=stats)
def tape(w):
 root=['x0']+['r'+str(i)for i in range(8)]
 boot=[3]+m.frames[w]
 ops=[];r=10
 def reg(*xs):
  nonlocal r
  t=r;r+=1
  for x in xs:ops.append((t,x,0))
  return t
 def hit(u,x):
  t=reg(x)
  ops.append((t,u,1))
  ops.append((t,x,0))
  return t
 # 32 is the supplied prior actor r5. Subsequent contact is uniform.
 x=1;y=reg(x);ops.append((y,7,1))
 v=list(range(2,10))
 sx=[hit(a,x)for a in v]
 def pool(A,z):return reg(*(hit(a,z)for a in A))
 s=reg(*sx);d=pool(v,y);t=pool(sx,y);b=pool(v,t);c=pool(sx,t)
 R=[x,y,s,d,t,b,c]
 factors=[reg(*(p for j,p in enumerate(R)if mask>>j&1))for mask in [70,10,15,63]]
 u=reg(x)
 for a in factors:ops.append((u,a,1))
 mid=len(ops);ops+=ops[::-1]
 src=['model Lift {',' port '+csv(root),' compare = '+csv([csv([m.B(a,b)for b in boot])for a in boot]),'}','nilp = other(x0,x0)']
 names=['nilp']+root+['nilp']*(r-10);values=[0]+boot+[0]*(r-10)
 trace=[];history=[];nchange=0
 for k,(i,j,turn)in enumerate(ops,1):
  v0=values[i];values[i]^=values[j]*(m.B(values[i],values[j])if turn else 1)
  nchange+=int(v0!=values[i])
  z='v'+str(k)
  src.append(z+' = '+('turn'if turn else 'other')+'('+names[j]+','+names[i]+')')
  names[i]=z;trace.append(z);history.append(values[i])
  if k==mid:
   assert [values[j]for j in R]==[3,35,63,173,45,75,11]
   assert [values[j]for j in factors]==actors and values[u]==63
   src.append('case outputs = ['+names[u]+','+names[s]+']')
 assert values==[0]+boot+[0]*(r-10)
 src.append('case loga = '+csv(trace+names))
 checks={}
 for j,y0 in enumerate(boot[1:]):
  src.append(f'read col{j} = compare(r{j},loga)')
  checks[f'col{j}']=[m.B(y0,v)for v in history+values]
 # Independent comparison at midpoint against the diagonal product.
 src+=['read hits = compare(r0,outputs)','read zz = [0,0]','read expected = '+csv([m.B(boot[1],63)]*2),'prove force(zz,0,other(hits,expected),0)']
 checks['hits']=[m.B(boot[1],63)]*2
 raw=('\n'.join(src)+'\n').encode()
 assert run(os.environ['B'],raw,checks)==1
 fn=Path('Transport'+'EU'[w]+'.obl')
 if '--record' in sys.argv:fn.write_bytes(raw)
 assert fn.read_bytes()==raw
 return dict(slots=r,commands=len(ops),turns=sum(a[-1]for a in ops),changes=nchange,diagnostics=8*(len(ops)+r))
if __name__=='__main__':
 ref=m.initial();m.init(8)
 result=dict(preparation=ref,lift=audit(),native=[tape(0),tape(1)])
 target=Path('access.json');v=json.dumps(result,sort_keys=True,separators=(',',':'))+'\n'
 if '--record' in sys.argv:target.write_text(v)
 assert target.read_text()==v
 print(result['lift'],result['native'])
