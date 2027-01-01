from gate import *
import subprocess,os
def run(Rs,b,Y=W,tail=None):
 queries=[(k,'H'+str(i))for k in range(1,9)for i in range(4)]+[(k,j)for k in range(1,9)for j in range(9)if j!=7]+[(-j,i)for j in range(9)if j!=7 for i in range(5)]
 def row(r,w,z):
  v=roster(r,z)
  return sum((B(w['g'][k]^(z*(k%2)),(H[int(j[1:])]^z)if type(j)==str else v[j])if k>0 else B(H[j]^z,v[-k]))<<i for i,(k,j)in enumerate(queries))
 rows=[(z==0,j,row(r,w,z))for r in Rs for j,w in enumerate(Y)for z in Z0]
 all1=(1<<len(rows))-1
 col=[sum(((v>>i)&1)<<l for l,(_,_,v)in enumerate(rows)) for i in range(len(queries))]
 u={}
 for i,c in enumerate(col):
  if c!=0 and c!=all1:u.setdefault(min(c,c^all1),i)
 cols=list(u.values())
 pts=[(x,j,sum((v>>i&1)<<l for l,i in enumerate(cols)))for x,j,v in rows]
 Q=[queries[i]for i in cols]
 C={v^w for (x,j,v),(y,k,w)in it.combinations(pts,2)if x!=y or j!=k}
 if tail is not None:
  options=[]
  for slot in [tail,2,3,4]:
   g=sum(1<<i for i,(k,j)in enumerate(Q)if (k>0 and k%2 and j==slot)or k==-slot)
   st=sum(1<<i for i,(k,j)in enumerate(Q)if (k in (1,7)and j==slot and j!=4)or k==-slot)
   options.append(st)
   C.add(st)
   C.add(g^st)
 a=subprocess.check_output([os.environ['PANEL']],input=' '.join(map(str,[b]+list(C))).encode())
 sol=[int(m)for m in a.split()]
 print(b,len(Q),len(C),Counter(x.bit_count()for x in sol))
 if tail is not None:return Q,pts,options,sol
 def groups(r):
  return [sum(1<<j for j,(k,i)in enumerate(Q) if k>0 and k%2 and i==a or k==-a) for a in range(9) if r[a]not in H and a!=7]
 gg=[groups(r) for r in Rs]
 A=[x for x in sol if all(sum((x&m).bit_count()>1 for m in g)>=2 for g in gg)]
 print('survive',len(A))
 if A:print([q for j,q in enumerate(Q)if A[0]>>j&1])
 assert all(x.bit_count()==b for x in sol)
 return Q,A,gg,pts,len(sol)

def pair(Rs,slot):
 Q,A,G,P,count=run(Rs,12)
 assert count==29615 and len(A)==100
 assert not run(Rs,5,W[2:4])[1]
 proof=[]
 for x in A:
  assert [[(x&g).bit_count() for g in gs]for gs in G]==[[2,1,2]]*2
  alpha=x&G[0][0]
  beta=x&(G[0][1]|G[1][1])
  for j,w in enumerate(W):
   # Compare two tags at beta=1, matching the alpha and rho components.
   a,b=[P[i*352+j*8+4+(1 if i else 0)][2]for i in range(2)]
   d=(a^b)&x
   if d.bit_count()==1 and d&alpha:
    assert not d&beta
    proof.append([x,w['w'],d])
    break
  else:raise AssertionError(x)
 print('Single mismatch across bad tags',Counter(w for _,w,_ in proof))
 return dict(columns=Q,slot=slot,tests=proof,count=count)
def known(R):
 Q,A,gg,P,count=run([R],10)
 P=[P[w*8+j]for j in range(8)for w in range(44)]
 # if mask touched just once, its query must be inside other two brackets
 def good(x):
  G=gg[0]
  groups=[[i for i,q in enumerate(Q)if (x&m)>>i&1]for m in G]
  if min(map(len,groups))>1:return 2
  def k(i):
   t=Q[i][0];return t if t>0 and not(t in (1,7)and Q[i][1]!=4)else 0
  pivot=next(a[0]for a in groups if len(a)==1)
  b=next(j for j in range(1,8)if all((P[44*j][2]^P[0][2])>>i&1==int(i==pivot)for i in range(len(Q))if x>>i&1))
  for j in range(0,9)if not k(pivot)else [k(pivot)]:
   # maximal prefix; put one query of other groups after, if repeated, vary
   prev=sum(1<<i for i in range(len(Q))if x>>i&1 and i!=pivot and k(i)<=j)
   for c in it.product(*[[i for i in a if not k(i)or k(i)>=j]for a in groups if len(a)>1]):
    v=prev&~sum(1<<i for i in c)
    if all((v&(p^q))!=0 for _,_,p in P[:44]for i,(_,_,q) in enumerate(P)if i//44 not in (0,b)):return 1
  return 0
 B0=defaultdict(list)
 for x in A:B0[good(x)].append(x)
 print({i:len(a)for i,a in B0.items()})
 assert not B0[1]
 return dict(roster=R,count=count,double=len(A),possible=len(B0[2]))

if __name__=='__main__':
 old=[L[i]['final']for i in [1,6]]
 save('fixed',dict(old=pair(old,1),original=pair(O,0),known=[known(r)for r in old+O]))
