from fractions import Fraction as F
from itertools import permutations,product
from collections import defaultdict
def test(name,els,mul,e):
 G=set(els);n=len(G)
 def generated(X):
  S=set(X)|{e}
  while True:
   T=S|{mul(a,b) for a in S for b in S}
   if T==S:return frozenset(S)
   S=T
 sub={frozenset({e})}; todo=list(sub)
 while todo:
  H=todo.pop()
  for g in G-H:
   K=generated(set(H)|{g})
   if K not in sub:sub.add(K);todo.append(K)
 results=[];groups=defaultdict(list)
 for H,K in product(sub,repeat=2):
  L=generated(H|K);HK={mul(h,k) for h in H for k in K};delta=F(len(L),len(HK));r=F(n,len(L))
  # coefficient of identity in convolution (PH PK), then (PH PK)^2
  from collections import Counter
  c=Counter(mul(h,k) for h in H for k in K)
  denom=len(H)*len(K)
  t1=F(n*c[e],denom)
  t2=F(n*sum(v*w for g,v in c.items() for h,w in c.items() if mul(g,h)==e),denom**2)
  assert t1-r==r*(delta-1)
  defect=4*(t1-t2)
  assert (defect==0)==(delta==1)
  assert (HK==L)==(delta==1)
  groups[delta].append((defect/r,len(H),len(K),len(L),sorted(map(str,H)),sorted(map(str,K))))
  results.append((delta,defect/r))
 print(name,'order',n,'subgroups',len(sub),'ordered pairs',len(results),'all exact identities pass')
 for delta,val in sorted(groups.items()):
  vals=sorted(set(x[0] for x in val))
  if len(vals)>1:
   print('SAME DELTA DIFFERENT DEFECT',delta,vals)
   for target in vals[:2]:print(next(v for v in val if v[0]==target))
   return True
 return False
for n in [3,4]:
 els=list(permutations(range(n)));test('S'+str(n),els,lambda a,b:tuple(a[b[i]] for i in range(n)),tuple(range(n)))
for n in [4,5,6,8]:
 els=list(product(range(n),range(2)));test('D'+str(2*n),els,lambda a,b:((a[0]+(-1)**a[1]*b[0])%n,(a[1]+b[1])%2),(0,0))
# matched-rank strengthened obstruction in S4 x C6
I=(0,1,2,3);a=(3,2,1,0)
mul=lambda x,y:(tuple(x[0][y[0][i]] for i in range(4)),(x[1]+y[1])%6)
H=[(I,0),(a,0)]
Ks=[[(k,j) for k in [I,(0,1,3,2)] for j in [0,2,4]],[(k,j) for k in [I,(0,2,3,1),(0,3,1,2)] for j in [0,3]]]
from collections import Counter
res=[]
for K in Ks:
 L=set(H+K)
 while True:
  N=L|{mul(x,y) for x in L for y in L}
  if N==L:break
  L=N
 c=Counter(mul(h,k) for h in H for k in K);den=len(H)*len(K);n=144
 t1=F(n*c[(I,0)],den);t2=F(n*sum(v*w for g,v in c.items() for h,w in c.items() if mul(g,h)==(I,0)),den**2);r=F(n,len(L))
 assert (len(H),len(K),len(L),len(c),r,t1)==(2,6,24,12,6,12)
 res.append((t2,4*(t1-t2),4*(t1-t2)/r))
 print('S4 x C6 matched-rank',len(H),len(K),len(L),len(c),r,t1,*res[-1])
assert res==[(F(9),F(12),F(2)),(F(8),F(16),F(8,3))]
# Exact rank of coset incidence matrices, corresponding to rank(PQP).
G=set(product(permutations(range(4)),range(6)))
def cosets(S):
 left=set(G);out=[]
 while left:
  x=min(left);cell={mul(x,h) for h in S};left-=cell;out.append(cell)
 return out
def rank(M):
 M=[list(map(F,r)) for r in M];i=0
 for j in range(len(M[0])):
  k=next((k for k in range(i,len(M)) if M[k][j]),None)
  if k is None:continue
  M[i],M[k]=M[k],M[i];p=M[i][j];M[i]=[v/p for v in M[i]]
  for k in range(i+1,len(M)):
   q=M[k][j]
   if q:M[k]=[v-q*w for v,w in zip(M[k],M[i])]
  i+=1
  if i==len(M):break
 return i
hc=cosets(H);rr=[]
for K in Ks:
 kc=cosets(K);Rk=rank([[len(x&y) for y in kc] for x in hc]);rr.append(Rk);print('coset incidence',len(hc),len(kc),'rank',Rk,'hidden repair',Rk-6,'smallest signed extension',len(hc)+Rk-6)
assert rr==[18,24]
