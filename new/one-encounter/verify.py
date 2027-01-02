"""Independent finite proof objects. All paths start in the generated atlas."""
from bank import *
from collections import deque
C=charts()
Z=sorted({x for c in C for x in c})
Y=sorted(set(map(proj,S)))
assert len(Z)==135 and set(Z)=={beta[x]for x in V if x and wt(x)%4==0}
assert len(set(beta))==256 and set(A)>=set(E) and len(A)==120
assert Y==[0,1,8,12,16,19,22]
F=[[x for x in Z if proj(x)==t]for t in range(32)]
assert hist(map(len,F))=={1:1,2:5,4:16,6:10} and all(plus(f)==144 for f in F)
def cases():
 assert start in C and move(start,2) in C
 assert beta[206]==26 and beta[204]==51 and beta[38]==242 in S and tx(26,2)==51
 assert 12 not in map(proj,start+roll(start,2))
 assert [proj(x) for x in (26,51,242)]==[20,14,12]
 assert 12==((20&3)|(14&28))
 assert all([f(i)for i in (20,14,12)]==[1,1,0]for f in (cheap,strong))
 examples=[]
 for x in Z:
  for a in E:
   y=tx(x,a);u,v=map(proj,(x,y))
   if not (u!=v and cheap(u)*cheap(v)*strong(u)*strong(v)):continue
   for k in range(1,5):
    t=v^((u^v)&(2**k-1))
    if not strong(t):examples.append([x,a,y,k,t])
 assert examples[0]==[26,2,51,2,12]and len(examples)==74
 print('One split',examples[0],'ordered witnesses',len(examples))
 return examples
def component(t):
 left=set(Z)-set(F[t]);parts=[]
 while left:
  q=[min(left)];left.remove(q[0])
  for x in q:
   for a in E:
    y=tx(x,a)
    if y in left:q.append(y);left.remove(y)
  parts.append(q)
 parts.sort(key=len,reverse=True)
 assert parts[1:]==([[9]]if t==23 else [])
 return parts[0]
def lift(t):
 # Positive turns on the nominated slot. All other slots co-move.
 base=start if t==12 else next(c for c in C if all(proj(x)!=t for x in c))
 src=(base,base[0])
 queue=deque([src]);seen={src:[]};paths={};goal=set(Z)-set(F[t])
 while queue:
  z,x=key=queue.popleft()
  paths.setdefault(x,seen[key])
  if len(paths)==len(goal):break
  for a in E:
   if not par(a&x):continue
   w=move(z,a);y=tx(x,a)
   if (w,y) in seen or any(proj(i)==t for i in w):continue
   queue.append((w,y));seen[w,y]=seen[key]+[a]
 assert goal==set(paths)
 for x,w in paths.items():
  z=base
  for a in w:
   assert par(z[0]&a)==1
   z=roll(z,a)
   assert all(proj(i)!=t for i in z)
  assert z[0]==x
  for a in w[::-1]:z=roll(z,a)
  assert z==base
 m=max(map(len,paths.values()))
 print('Absent everywhere',t,'reachable',len(goal),'root radius',m,'labelled prefixes',len(seen))
 return dict(root=base,radius=m,paths=paths)
def flats():
 # All possible directions in covector coordinates. Mark bad points directly.
 # One representative per row when its fibre has six points.
 todo={x for x in Z if len(F[proj(x)])==6};out={};n=0
 reject={x:sum(1<<(y^x)for y in Z if proj(y)!=proj(x))for x in todo}
 for r in rref(8,4):
  n+=1;u=sum(1<<a for a in span(r))
  for x in sorted(todo):
   if u&reject[x]:continue
   W=basis([a for a in V if not any(par(a&k)for k in r)])
   answer=[y for y in Z if read(x,W)==read(y,W)]
   assert len(W)==len(answer)==4 and set(map(proj,answer))=={proj(x)}
   out[x]=dict(rows=answer,probes=W);todo.remove(x)
  if not todo:break
 assert not todo and len(out)==60
 print('Six-case exceptions with four-probe witnesses',len(out),'directions scanned',n)
 return out
def columns():
 # 3 or fewer simultaneously acquired whole columns, even labelled.
 large={a for a in A if wt(a)==6};assert len(large)==100
 assert len({move(S,a)for a in large})==100
 cover=[8]
 for a in cover:
  for b in E:
   z=letter(a,b)
   if z not in cover:cover.append(z)
 assert set(cover)==set(A)
 outer=[a for a in E if wt(a)==6];assert outer==[8,16,64,128]
 links={i:[j for j in outer if i!=j and not par(beta[i]&j)and move(move(S,i),j)!=S]for i in E}
 assert all(links.values()) and all(j in links[i]for i,j in [(64,8),(8,16),(16,128)])
 count=0;freq=Counter()
 for ker in rref(8,5):
  count+=1;freq[len(large.intersection(span(ker)))]+=1
 assert count==97155 and not freq[0]
 # Multiplicities at rank four. S has 5 all-zero rows.
 assert all(sum(read(x)==0 for x in z)<4 for z in C[1:])
 print('Whole-column 3-spaces',count,'number of invisible turns',dict(sorted(freq.items())))
 # Monodromy of complete columns, no truncation to five.
 t0=roll(S,8);t1=roll(t0,16);t2=roll(t1,8)
 assert t2==roll(S,16) and beta[8]&beta[16]==0 and all(sorted(c)!=list(S) for c in [t0,t1,t2])
 assert all(24 not in c for c in (t0,t1,t2))
 assert tuple((l&~beta[8])|(r&beta[8])for l,r in zip(t0,t2))==S
 # No turn can yield that false table under one ordered epoch change.
 assert all([wt(a,c) for a in P]!=[2]*4 for c in [t0,t1,t2])
 return dict(cuts=[t0,t1,t2],links=links,frequency=dict(freq))
def testguards():
 assert set(proj(beta[a])for a in A)==set(range(32))
 assert baseline(g4)==[0,0,0,1] and baseline(g2)==[0,0]
 allpairs=[]
 for u in range(1,32):
  for v in range(1,u):
   if u&v:continue
   a=next(a for a in A if proj(beta[a])==u^v)
   r=flag(g4,u,v)
   assert any(r)
   if (u^v) in [proj(beta[b])for b in E]:assert any(flag(g2,u,v))
   allpairs.append([u,v,a,r])
 assert len(allpairs)==90
 n=0
 for H,g in [(A,g4),(E,g2)]:
  b=baseline(g);fail=0
  for a in H:
   U=list(map(proj,S));V0=list(map(proj,roll(S,a)));d=proj(beta[a])
   for m in range(32):
    obs=[l^((l^r)&m)for l,r in zip(U,V0)]
    actual=[u^v for u,v in zip(product(g,obs),b)]
    assert actual==flag(g,d&m,d&~m)
    assert any(actual)==(obs!=U and obs!=V0)
    n+=1;fail+=int(any(actual))
  print('Guards',len(g),'assignments',32*len(H),'torn',fail)
 assert n==4096
 return allpairs
if __name__=='__main__':
 info=dict(S=S,P=p,R=R,Z=Z,Y=Y,F=F,groups=[len(component(i))for i in range(32)],
           examples=cases(),lift={i:lift(i)for i in Y},small=flats(),atlas=columns(),
           splits=testguards(),g4=g4,g2=g2)
 dump('bank',info)
