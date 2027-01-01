"""Synthesize a reflection-equivariant, fault-tolerant seven-symbol line from one seed."""
from phase import *
def synth():
 H=[sum(B(i,1<<j)<<j for j in range(8)) for i in range(256)]
 P=[(a,b) for a,b in it.combinations(range(1,256),2) if not (H[a]&H[b]) and min(weight(a),weight(b))>=2]
 def mask(I):return sum(1<<j for j in I)
 hit=[mask(i for i,(a,b) in enumerate(P) if B(x,a) and B(x,b)) for x in range(256)]
 far=[mask(i for i,(a,b) in enumerate(P) if min(weight(x^a),weight(x^b))>=3) for x in range(256)]
 F=[far[x]&far[y] for x,y in P]
 A=[hit[x]&hit[y]&F[i] for i,(x,y) in enumerate(P)]
 for z in range(1,256):
  I=hit[z]&far[z]
  for l in bits(I):
   for r in bits(I&F[l]&((1<<l)-1)):
    t=far[z]&F[l]&F[r]
    for a in bits(t&A[l]):
     for b in bits(t&F[a]&A[r]):
      U=t&F[a]&F[b]
      for u in bits(U):
       if U&A[u]:return [(z,),P[u],P[next(bits(U&A[u]))],P[a],P[l],P[b],P[r]]
C7=[(3,), (56,199), (202,219), (45,73), (21,126), (115,179), (14,144)]
D7={z:i for i,c in enumerate(C7) for z in noisy(c)}
def parity(s):return int(s!=0 and s%2==0)
def mirror(s):return [0,1,2,5,6,3,4][s]
def decide(q):
 # 0 virgin, 1/2 root, 3/4 left parent, 5/6 right parent. No address.
 a,l,s,r,b=q
 if s in (1,2):return 3-s if parity(l)==parity(s)==parity(r) else None
 if s==0:
  if (l!=0)+(r!=0)!=1:return None
  role=3 if l else 5
 else:role=3 if s<=4 else 5
 p,g,c=(l,a,r) if role==3 else (r,b,l)
 if not p or parity(p)==parity(s) or parity(c)!=parity(s):return None
 if p not in (1,2) and (not g or parity(g)!=parity(s)):return None
 return role+1-parity(s)
def checks():
 assert C7==synth() and len(D7)==sum(len(noisy(c)) for c in C7)
 for q in it.product(range(7),repeat=5):
  y=decide(q)
  assert decide(tuple(mirror(v) for v in q[::-1]))==(None if y==None else mirror(y))
 Z=sorted(D7);symbols=[D7[z] for z in Z]
 R=core('seed', [0]*len(Z),symbols,probes=[[B(z,1<<i) for z in Z] for i in range(8)])['repair']
 L=head+['case live = '+vec(expr(z) for z in Z)]
 L+=['read q%d = compare(p%d,live)'%(i,i) for i in range(8)]
 for i in range(3):
  L+=['read val%d = '%i+vec(s>>i&1 for s in symbols),'prove derive('+vec('q'+str(i) for i in R['probes'])+',val%d)'%i]
 call('SeedDecode',L)
 J=[]
 for z,s in zip(Z,symbols):
  for target in ([4,6] if not s else [s+1 if s%2 else s-1]):
   W=[y for y in C7[target] if B(y,z)]
   assert W and all(z^((z^y)*B(z,z^y))==y!=z and all(D7[w]==target for w in noisy([y])) for y in W)
   J.append([z,target,W])
 for j in [0,1]:
  U=J[j::2]
  L=head+['case live = '+vec(expr(z) for z,t,W in U)]
  for k in (0,1):
   L+=['case opt%d = '%k+vec(expr(C7[t][k]) for z,t,W in U),
       'case new%d = '%k+vec('turn(other('+expr(z)+','+expr(C7[t][k])+'),'+expr(z)+')' for z,t,W in U)]
  L+=['read one = '+vec([1]*len(U)),'read zero = other(one,one)']
  pick='zero'
  for r in range(1,7):
   L+=['read match%d = '%r+vec(int(t==r) for z,t,W in U),'read hot%d = compare(%s,live)'%(r,expr(C7[r][0]))]
   pick='branch(match%d,hot%d,%s)'%(r,r,pick)
  L+=['read pick = '+pick]
  for i in range(8):
   L+=['read after%d = branch(pick,compare(p%d,new0),compare(p%d,new1))'%(i,i,i),
       'read want%d = '%i+vec(B(1<<i,W[0]) for z,t,W in U),
       'read miss%d = other(want%d,after%d)'%(i,i,i),'prove force(zero,0,miss%d,0)'%i]
  call('SeedWrite%d'%j,L)
 # Normalize the ordered contacts. A virgin with two or zero marked neighbors is vetoed first.
 rows=list(it.product([0,1],repeat=6))
 L=['model Bud { case '+vec('r%d'%i for i in range(len(rows)))+' }']
 L+=['read '+n+' = '+vec(v) for n,v in zip(['selfp','parent','kid','gp','nearroot','marked'],zip(*rows))]
 L+=['read one = '+vec([1]*64),'read zero = other(one,one)','read up = other(parent,selfp)',
     'read down = other(one,other(kid,selfp))','read extra = branch(nearroot,one,other(one,other(gp,selfp)))',
     'read admit = change(up,change(down,change(extra,marked)))',
     'read wanted = '+vec(int(m and p!=s==c and (near or s==g)) for s,p,c,g,near,m in rows),
     'read miss = other(admit,wanted)','prove force(zero,0,miss,0)',
     'refute covers([selfp,parent,kid,nearroot,marked],admit)']
 call('Bud',L)
 print('seed roles',len(Z),'readings',len(J),'requests',R['minimum'],'probes')
 return J
def experiment(K,mode,seed):
 from random import Random
 rng=Random(seed);u=Counter();store={};front={0};peaks=[]
 def get(i):
  if i not in store:store[i]=rng.choice(C7[int(i==0)])^(1<<rng.randrange(8))
  return D7[store[i]]
 def local(i):return decide([get(i+j) for j in range(-2,3)])
 def ref(i):
  h=lambda j:abs(j)+2*u[j]
  return h(i)<min(h(i-1),h(i+1)) and (abs(i)<2 or h(i)<h(i-2*(1 if i>0 else -1)))
 while u[0]<K:
  assert front
  i=max(front,key=lambda i:(abs(i),i)) if mode=='late' else rng.choice(sorted(front))
  if i==0:
   k=u[0]
   assert sum(u.values())<=2*k*k+k
   if mode=='late':assert sum(u.values())==2*k*k+k
   peaks.append(sum(u.values())+1)
  t=local(i);assert t!=None and ref(i)
  z=store[i];y=rng.choice([x for x in C7[t] if B(z,x)])
  store[i]=(z^((z^y)*B(z,y)))^(1<<rng.randrange(8));u[i]+=1
  assert get(i)==(1 if i==0 else 3 if i>0 else 5)+u[i]%2
  for j in range(i-2,i+3):
   assert (local(j)!=None)==ref(j)
   if local(j)!=None:front.add(j)
   else:front.discard(j)
 return peaks
if __name__=='__main__':
 J=checks()
 trial=[experiment(40,m,i) for m in ['late','random'] for i in range(4)]
 save('seed.json',dict(code=C7,requests=J,root=trial))
 print('seed events',sum(t[-1] for t in trial),'latest return 40',trial[0][-1])
