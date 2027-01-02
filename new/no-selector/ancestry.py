"""Finite controls on transport of decompositions and marked source orbits."""
from cube import *
def main():
 D=json.loads((data/'cube.json').read_text())
 r=D['rows'];g=[r[e]for e in E];B=lambda x,y:(r[x]&y).bit_count()%2
 ans={}
 for key in ['Ports','Full']:
  A=sorted(sum(D[key]['orbits'],[]))
  h=head(g);ts=[];counts=Counter()
  for z in A:
   pairs=[(a,a^z) for a in A if a<(a^z) and B(z,a)]
   counts[len(pairs)]+=1
   a,b=pairs[0]
   for i,(u,v)in enumerate(pairs[1:]):
    if not B(a,u):u,v=v,u
    y=a^u
    assert y in A and B(a,u) and B(y,a) and B(y,b) and not B(y,z) and b^y==v
    if z==A[0]or i==0:
     actor=f'produce(a{a},a{u})'
     ts.extend([(True,eq(f'turn({actor},a{x})',f'a{w}'))for x,w in [(a,u),(b,v),(z,z)]])
     ts.append((False,eq(f'turn({actor},a{a})',f'a{a}')))
  checks('Transit'+key,h,ts)
  ans[key]=dict(counts=dict(counts),tested=len(ts)//4)
  print(key,'parent menu sizes',dict(counts),'native transports',len(ts)//4)
 ans['marks']=[]
 # Quotient by the pointwise mark stabilizer. Independent control by direct turn orbits.
 for k in range(7):
  W=range(1<<k);sig=lambda x:r[x]&((1<<k)-1)
  d=(sum(not sig(w) for w in W)).bit_length()-1
  actors=[x for x in X if not sig(x)]
  classes={}
  for x in X:classes.setdefault(('w',x) if x in W else ('o',sig(x)),[]).append(x)
  for C in classes.values():
   seen={C[0]};q=list(seen)
   for x in q:
    for a in actors:
     if B(a,x) and x^a not in seen:seen.add(x^a);q.append(x^a)
   assert seen==set(C)
  ext=[C for (t,s),C in classes.items()if t=='o']
  # With W free take signatures independent on its radical.
  rad=[w for w in W if not sig(w)]
  def seed(f):
   used={0};chosen=[]
   for C in ext:
    a=f(sig(C[0]))
    if a not in used:
     chosen.append(C);used|={x^a for x in used}
   return chosen or [ext[0]]
  S=seed(lambda t:sum(((t&w).bit_count()%2)<<j for j,w in enumerate(rad)))
  assert len(S)==max(1,d)
  assert len(closure(list(W)[1:]+sum(S,[]),B))==255
  J=seed(lambda t:t)
  assert len(J)==max(1,k)
  reached=closure(sum(J,[]),B)
  print("total reached",len(reached),[sig(C[0])for C in J])
  assert (len(reached)==255)==(k<6)
  m=len(S);win=[sig(C[0]) for C in S]
  if k==6:
   # The complementary plane has a refinement positive on all three nonzero vectors.
   assert d==0 and len(reached)==136
   outside=next(C for C in ext if not set(C)&set(reached) and len(closure(reached+C,B))==255)
   assert all((int(x in reached)^int(y in reached)^int((x^y)in reached))==B(x,y)for x in range(256)for y in range(256))
   ans['exception']=dict(extra=outside,signature=sig(outside[0]),positive=reached)
   print('seventh orbit',outside,'signature',sig(outside[0]))
  isolated=components=0
  for z in range(1<<k,256,1<<k):
   C=[z^w for w in W]
   active=[x for x in C if sig(x)]
   for x in C:
    assert any(B(x,y)for y in C)==bool(sig(x))
   for x,y in combinations(active,2):
    assert B(x,y)or any(B(x,t)and B(y,t) for t in C)
   isolated+=len(C)-len(active);components+=bool(active)
  ans['marks'].append(dict(k=k,radical=d,orbits=len(classes),outsideMin=m,outsideExample=win,signatureBound=len(J),reached=len(reached),totalExample=[sig(C[0]) for C in J],isolated=isolated,components=components))
  print('markers',k,'radical',d,'outside seeds',m,'coset sources',isolated+components)
 save('ancestry',ans)
if __name__=='__main__':main()
