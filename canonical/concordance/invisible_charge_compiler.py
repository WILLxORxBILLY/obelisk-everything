from itertools import combinations
from collections import deque,Counter
import random,json
def parity(x):return x.bit_count()&1
def span(vs):
 s={0}
 for v in vs:s|={x^v for x in s}
 return s
def basis(vs):
 h={}
 for x in vs:
  while x:
   j=x.bit_length()
   if j in h:x^=h[j]
   else:h[j]=x;break
 return list(h.values())
def form(J,diag):
 n=len(J);rows=[0]*(1<<n);q=[0]*(1<<n)
 for x in range(1,1<<n):
  a=x&-x;i=a.bit_length()-1;y=x^a
  rows[x]=rows[y]^J[i];q[x]=q[y]^((diag>>i)&1)^parity(rows[y]&a)
 return lambda x,y:parity(rows[x]&y),q
def symp_basis(r):
 # B_H on r coefficient bits, H=I+11^T.
 B=lambda x,y:parity(x&y)^(parity(x)&parity(y))
 W=list(range(1<<r));out=[]
 while len(W)>1:
  a=next(x for x in W if x);b=next(x for x in W if B(x,a))
  out.extend([a,b]);W=[x for x in W if not B(x,a) and not B(x,b)]
 assert len(out)==r
 return out
def compile_block(A,B,q):
 r=len(A);n=(len(q)-1).bit_length()
 h=next(x for x in range(1,1<<n) if q[x] and all(not B(x,a) for a in A))
 rows=symp_basis(r)
 ws=[]
 for i in range(r):
  w=0
  for j,a in enumerate(A):
   if rows[j]>>i&1:w^=a
  ws.append(w)
 c=0
 for w in ws:c^=w
 return [h^w for w in ws]+[h^c,h]
def comp(A,B,q):
 r=len(A);n=(len(q)-1).bit_length()
 if r==0:return []
 if 2*r<n:return compile_block(A,B,q)
 assert r>=4
 return compile_block(A[:-2],B,q)+compile_block(A[-2:],B,q)
def target(A,x,B):
 y=x
 for a,b in zip(A[::2],A[1::2]):
  if B(b,x):y^=a
  if B(a,x):y^=b
 return y
def apply(word,x,B):
 for a in word:
  if B(a,x):x^=a
 return x
def cold_spaces(J,diag,r,limit=150):
 B,q=form(J,diag);rng=random.Random(20270102+r+diag)
 found=set();out=[]
 for _ in range(3000):
  A=[];W={0}
  for j in range(r):
   avail=[x for x in range(1,len(q)) if x not in W and not q[x] and all(not B(x,a) for a in A)]
   if not avail:break
   a=rng.choice(avail);A.append(a);W|={x^a for x in W}
  if len(A)==r and frozenset(W) not in found:
   found.add(frozenset(W));out.append(A)
  if len(out)>=limit:break
 return out
J4=[2,1,8,4];J6=[2,1,8,4,32,16];J8=[22,41,73,134,97,146,148,104]
stats=Counter();examples={};tests=0
for J,diag in [(J6,0),(J6,1),(J8,255),(J8,0)]:
 n=len(J);B,q=form(J,diag)
 for r in range(2,n//2+1,2):
  for A in cold_spaces(J,diag,r):
   w=comp(A,B,q)
   assert len(w)==r+(2 if 2*r<n else 4)
   assert all(q[a] for a in w)
   assert all(apply(w,x,B)==target(A,x,B) for x in range(1<<n))
   assert len(basis(target(A,x,B)^x for x in range(1<<n)))==r
   # verify each turn's q conservation, and exact rank change by one.
   M=list(range(1<<n));prev=0
   for a in w:
    M=[x^a if B(a,x) else x for x in M]
    rr=len(basis(x^y for x,y in enumerate(M)))
    assert abs(rr-prev)==1;prev=rr
    assert all(q[x]==q[y] for x,y in enumerate(M))
   stats[(n,diag,r,len(w))]+=1;tests+=1<<n
   examples.setdefault(str((n,diag,r)),{'basis':A,'word':w})
# exhaust rank4 hot-generated group and all cold Lagrangian targets.
B,q=form(J4,0);hot=[a for a in range(1,16) if q[a]]
init=tuple(range(16));seen={init};queue=deque([init])
while queue:
 M=queue.popleft()
 for a in hot:
  N=tuple(x^a if B(a,x) else x for x in M)
  if N not in seen:seen.add(N);queue.append(N)
cold4=cold_spaces(J4,0,2)
for A in cold4:assert tuple(target(A,x,B) for x in range(16)) not in seen
# verify coisotropic all-cold group count for actual J8 example r=4.
A=examples[str((8,255,4))]['basis'];B,q=form(J8,255)
matrices=[]
pairs=list(combinations(range(4),2))
for bits in range(1<<len(pairs)):
 M=[]
 for x in range(256):
  y=x
  for i,(j,k) in enumerate(pairs):
   if bits>>i&1:
    y^=A[j] if B(A[k],x) else 0;y^=A[k] if B(A[j],x) else 0
  M.append(y)
 assert len(set(M))==256 and all(q[x]==q[y] for x,y in enumerate(M))
 assert all(B(M[x],a)==B(x,a) for a in A for x in range(256))
 matrices.append(tuple(M))
assert len(set(matrices))==64
print(json.dumps({'native_and_standard_compiler_cases':[{'dimension':n,'diag':d,'rank':r,'turns':l,'cases':v}for(n,d,r,l),v in sorted(stats.items())],'case_grade_replays':tests,'examples':examples,'rank4_hot_group_size':len(seen),'rank4_cold_lagrangian_targets_unreachable':len(cold4),'J8_cold_lagrangian_stabilizer_size':len(matrices)},indent=2))
