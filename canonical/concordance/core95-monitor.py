import contextlib,io,random,json
with contextlib.redirect_stdout(io.StringIO()):
 import invisible_charge_compiler as C
from itertools import combinations
def rank(vs): return len(C.basis(vs))
def sig(a,K,B):return sum(B(a,b)<<i for i,b in enumerate(K))
def unpack(v,base):
 w=0
 for i,a in enumerate(base):
  if v>>i&1:w^=a
 return w
def decomp(S,W):
 S=S[:];A=[];d=len(W)
 while any(S):
  i=next(i for i,s in enumerate(S) if s)
  j=(S[i]&-S[i]).bit_length()-1
  a,b=S[j],S[i]
  A.extend([unpack(a,W),unpack(b,W)])
  for k in range(d):
   if b>>k&1:S[k]^=a
   if a>>k&1:S[k]^=b
 return A
def matrix(word,B,n):
 return sum(C.apply(word,1<<i,B)<<(n*i) for i in range(n))
def code_target(A,B,n):
 return sum(C.target(A,1<<i,B)<<(n*i) for i in range(n))
def code_actor(a,B,n):
 return sum((a if B(a,1<<i) else 0)<<(n*i) for i in range(n))
B,q=C.form(C.J8,255);n=8
W=[150,186,222,165]
def test(W):
 K=C.basis(x for x in range(1<<n) if all(not B(x,w) for w in W));d=len(W);k=len(K);pairs=list(combinations(range(d),2))
 targets=[];monitor_examples={}
 for bits in range(1<<len(pairs)):
  S=[0]*d
  for z,(i,j) in enumerate(pairs):
   if bits>>z&1:S[i]^=1<<j;S[j]^=1<<i
  A=decomp(S,W);targets.append((A,code_target(A,B,n)))
  if not A:continue
  word=C.comp(A,B,q);maxdist=0;R=[]
  for a in word:
   R.append(a)
   maxdist=max(maxdist,rank(C.apply(R,x,B)^x for x in K))
  assert maxdist==1
  sacrifice=rank(sig(a,K,B) for a in word)
  assert sacrifice==(2 if len(A)==k else 1)
  assert matrix(word,B,n)==targets[-1][1]
  blocks=[word] if 2*len(A)<n else [word[:len(A)],word[len(A):]]
  kmon=next(x for x in C.span(K) if all(B(block[0],x) for block in blocks))
  req=[];trace=[0]
  for block in blocks:
   req.extend([1]+[0]*(len(block)-2)+[1]);trace.extend([1]*(len(block)-1)+[0])
  pmon=next(p for p in range(1<<n) if all(B(p,a)==z for a,z in zip(word,req)))
  observed=[B(pmon,C.apply(word[:i],kmon,B))^B(pmon,kmon) for i in range(len(word)+1)]
  assert trace==observed
  monitor_examples.setdefault(str(len(A)),{'word':word,'held_probe':kmon,'read_probe':pmon,'trace':trace})
 # exact hyperplane menu span and criterion.
 checks=0;nonidentity=0
 I=sum((1<<i)<<(n*i) for i in range(n))
 for ell in range(1,1<<k):
  hot=[a for a in range(1,1<<n) if q[a] and sig(a,K,B)==ell]
  assert all(not B(a,b) for a in hot for b in hot)
  moves=C.span(code_actor(a,B,n) for a in hot)
  for A,tar in targets:
   got=tar^I in moves
   want=not A or (bool(hot) and all(not B(hot[0],a) for a in A))
   assert got==want
   checks+=1;nonidentity+=got and bool(A)
 return {'W':W,'K_dim':k,'target_maps':len(targets),'hyperplane_menu_checks':checks,'nonidentity_reachable_pairs':nonidentity,'monitor_examples':monitor_examples}
results=[test(W),test(W[:2]),test(W[:3])]
print(json.dumps(results,indent=2))
