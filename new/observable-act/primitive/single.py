"""Synthesize the lift from the residuals of every productive paid prefix."""
from bare import *
K=9;L=97
duals=(40,4,46,7,134,216)
basis=(36,96,67,99,K,L)
def read(z):return sum(B(z,a)<<i for i,a in enumerate(duals))
def lift(u):return 128^reduce(xor,(a for i,a in enumerate(basis) if u>>i&1),0)
def flip(a,z):return z^B(a,z)*a
def S(z):return flip(117,flip(24,z))
def actor(z,c):
 if c=='E':return K
 return V[c]^(L if c in 'AC' and B(z,4 if c=='A' else 7) else 0)
def logical(z):return lift(read(z)&15)
def step(z,c):return flip(actor(z,c),z)
def parityAt(z):
 u=read(z)
 return (u>>5)^((u>>1&1)&(1^(u&1)))
def dyn(z,c):
 if c not in 'AC':return expr(K if c=='E' else V[c])
 def gate(r,t):return 'other(turn('+expr(r)+','+t+'),'+t+')'
 r,y=(4,17) if c=='A' else (7,16)
 return 'other('+expr(V[c])+','+gate(L,gate(y,gate(r,z)))+')'
def entry(name,terms,states,obs):
 lines=head+['case live = '+vec(terms),'read zero = '+vec([0]*len(terms))]
 for i,a in enumerate(obs):
  lines+=['read measured'+str(i)+' = compare('+expr(a)+',live)',
          'read expected'+str(i)+' = '+vec(B(a,z) for z in states),
          'read diff'+str(i)+' = other(measured'+str(i)+',expected'+str(i)+')',
          'prove force(zero,0,diff'+str(i)+',0)']
 call(name,lines)
def solve():
 assert all(read(lift(u))==u for u in range(64))
 assert S(K)==100
 # Synthesize linear changes: toggles may depend on the parity of one other actor.
 # Distinguish target full inversion up to a function of visible p.
 edges=[];hit={128:''};todo=[128]
 for x in todo:
  for c in 'ABCD':
   y=T(x,c)
   if x==y:continue
   if y not in hit:hit[y]=hit[x]+c;todo.append(y)
   edges.append((x,c,y))
 assert len(hit)==10
 def feature(h):
  p=m=0
  for c in h:
   i='ABCD'.index(c)
   m^=p<<(4*i);p^=1<<i
  return m
 # Remove diagonal terms that only count alternate occurrences. Search ordered cross terms.
 tests=[(feature(hit[x]+c)^feature(hit[y]),inv(hit[x]+c)^inv(hit[y])) for x,c,y in edges]
 masks=[4*i+j for i in range(4) for j in range(4) if i!=j]
 feasible=[]
 for k in range(4):
  feasible=[w for b in it.combinations(masks,k) for w in [sum(1<<i for i in b)] if all(dot(w,d)==s for d,s in tests)]
  if feasible:break
 assert k==2 and (2|1<<11) in feasible
 print('sparsest',len(feasible),feasible)
 # Reachability in both actual one-grade encodings. E is allowed only when stationary on X.
 reached={128:''};todo=[128];allsteps=[]
 for z in todo:
  x=logical(z);u=read(z)
  for c in V:
   if c=='E' and T(x,c)!=x:continue
   y=step(z,c)
   assert S(y)==flip(S(actor(z,c)),S(z))
   assert logical(y)==T(x,c)
   assert (read(y)^u)&16==16*(c=='E')
   assert (parityAt(z)^parityAt(y))==int(c!='E' and T(x,c)!=x and parity((u&15)>>('ABCD'.index(c)+1)))
   if y not in reached:reached[y]=reached[z]+c;todo.append(y)
   allsteps.append([z,c,y])
 assert len(todo)==40
 for c in V:
  cases=[(z,t) for z,a,t in allsteps if c==a]
  entry('Live'+c,['turn('+dyn(expr(z),c)+','+expr(z)+')' for z,t in cases],[t for z,t in cases],src['roots']['E'])
 paths=[];terms=[];outcomes=[]
 for h in src['cases']:
  z=128;term=expr(S(z));row=[z]
  for j,c in enumerate(h):
   assert T(logical(z),c)==logical(z) if c=='E' else T(logical(z),c)!=logical(z)
   term='turn('+expr(S(actor(z,c)))+','+term+')'
   z=step(z,c);row.append(z)
   assert read(z)>>4&1==int('E' in h[:j+1]) and logical(z)==T(128,h[:j+1])
   assert parityAt(z)==inv(h[:j+1])
  assert z==128^K^(L*inv(h))
  terms.append(term);outcomes.append(S(z));paths.append(dict(word=h,sign=inv(h),live=row,rotated=list(map(S,row))))
 entry('LiteralE',terms,outcomes,src['roots']['E'])
 probes=[[B(y,1<<i) for y in todo] for i in range(8)]
 targets=[(read(y)>>4&1)*2+parityAt(y) for y in todo]
 r=core('tags',[logical(z) for z in todo],targets,probes=probes)
 assert r['repair']['minimum']==2
 print('closure',len(todo),len(allsteps),'shortest',[(x,reached[x])for x in todo if logical(x)==128])
 print('hits',len(paths),'terminal pairs',set(outcomes))
 save('live.json',dict(basis=basis,duals=duals,paths=paths,shortest=reached,edges=allsteps,
  synthesis=feasible,displacements=tests,physical=[S(x) for x in basis]))
if __name__=='__main__':solve()
