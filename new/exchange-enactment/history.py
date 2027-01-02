"""Build shortest periodic witnesses for complete directed incidence without immediate reversals."""
from choice import *
def tour(adj,C):
 # At each vertex route incoming neighbours to outgoing neighbours cyclically.
 perm={}
 for v in C:
  ns=sorted(adj[v])
  assert len(ns)>=5
  perm.update({(u,v):(v,w)for u,w in zip(ns,ns[1:]+ns[:1])})
 # Once processed, all arcs incident to a vertex stay in one permutation cycle.
 def orbit(e):
  while True:
   yield e
   e=perm[e]
 def labels(v):
  around={(u,v) for u in adj[v]};lab={};count=0
  for e in sorted(around):
   if e in lab:continue
   for f in orbit(e):
    if f in lab:break
    if f in around:lab[f]=count
   count+=1
  return lab
 for v in sorted(C):
  while True:
   lab=labels(v)
   if max(lab.values())==0:break
   a,b=next((a,b)for a,b in combinations(lab,2)if lab[a]!=lab[b]
        and perm[a][1]!=b[0] and perm[b][1]!=a[0])
   perm[a],perm[b]=perm[b],perm[a]
 seq=[];seen=set()
 for e in orbit(min(perm)):
  if e in seen:break
  seen.add(e);seq.append(e[0])
 assert seen==set(perm)
 n=len(seq)
 assert {(x,seq[(i+1)%n])for i,x in enumerate(seq)}==seen
 assert all(seq[i]!=seq[i-2]for i in range(n))
 return seq
def main():
 # Derive B-compatible quadratic refinement from Q(e_i)=1, then test equality to components.
 q=[(x.bit_count()+sum(B(E[i],E[j])for i,j in combinations(I,2) if (x>>i)&(x>>j)&1))%2 for x in range(256)]
 assert set(A)=={x for x in X if q[x]}
 rec=[];h=head(G)+names_of_actors()+[f'q{x} = {term(x)}'for x in X];tests=[]
 h+=['case domain = '+vec(f'q{x}' for x in X)]
 for a in A:
  h.extend([f'read l{a} = '+vec(B(x,a)for x in X)])
  tests.append((True,f'force(z255,0,other(compare(a{a},domain),l{a}),0)'))
 h+=['read z255 = '+vec([0]*255)]
 for depth in ['2','3']:
  adj={x:{x^a for a in menu[depth] if B(x,a)}for x in X}
  left=set(X);parts=[]
  while left:
   c=[min(left)];left.remove(c[0])
   for x in c:
    c.extend(sorted(left&adj[x]));left-=adj[x]
   assert {q[x] for x in c}=={q[c[0]]}
   route=tour(adj,c)
   sn=dict(depth=depth,start=c[0],component=q[c[0]],vertices=len(c),length=len(route),minimum=min(len(adj[x])for x in c))
   print(sn);parts.append(sn);rec.append(dict(**sn,route=route))
   if depth=='3':
    # Check all 15,360 directed edges by eight separating projections in blocks.
    for i in range(0,len(route),128):
     sub=route[i:i+128];end=route[i+1:i+len(sub)+1]
     if len(end)<len(sub):end+=[route[0]]
     tag='b%d_%d'%(c[0],i)
     h.extend(['case '+tag+' = '+vec(f'other(turn(a{x^y},q{x}),q{y})'for x,y in zip(sub,end)),
       'read z'+tag+' = '+vec([0]*len(sub))])
     tests.extend((True,f'force(z{tag},0,compare(p{j},{tag}),0)')for j in I)
  assert len(parts)==2
 checks('Backwards',h,tests)
 save('tours',rec)
if __name__=='__main__':main()
