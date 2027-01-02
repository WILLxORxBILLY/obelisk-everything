import json,itertools
from pathlib import Path
D=16;PS=list(itertools.combinations(range(D),2))
E=[22,41,73,134,97,146,148,104];U=[230,217,185,118,110,157,155,103]
def p(n):return n.bit_count()&1
def mp(rows,x):
 y=0
 for i,r in enumerate(rows):
  if x>>i&1:y^=r
 return y
def linear(rows,x):return mp(rows,x&255)|(x&65280)
def wedge(x,y):return sum((((x>>i&1)*(y>>j&1))^((x>>j&1)*(y>>i&1)))<<k for k,(i,j) in enumerate(PS))
def rank(xs):
 piv={}
 for x in xs:
  while x:
   k=x.bit_length()-1
   if k in piv:x^=piv[k]
   else:piv[k]=x;break
 return len(piv)
def basis(xs):
 a=[]
 for x in xs:
  if rank(a+[x])>len(a):a.append(x)
 return a
def solve(rows,y):
 a=[r|((y>>i&1)<<D) for i,r in enumerate(rows)]
 for i in range(D):
  j=next(j for j in range(i,D) if a[j]>>i&1);a[i],a[j]=a[j],a[i]
  for j in range(D):
   if j!=i and a[j]>>i&1:a[j]^=a[i]
 return sum((r>>D&1)<<i for i,r in enumerate(a))
def formrows(m):
 a=[0]*D
 for k,(i,j) in enumerate(PS):
  if m>>k&1:a[i]|=1<<j;a[j]|=1<<i
 return a
def project(m,dual,n):
 a=formrows(m)
 return sum(p(mp(a,dual[i])&dual[j])<<k for k,(i,j) in enumerate(PS) if i>=n and j>=n)
def pols(ax,rows):
 forms=[wedge(linear(rows,a),linear(rows,b)) for a,b in ax['gates']]
 Q=[]
 for c in ax['output_masks']:
  v=0
  for i,x in enumerate(forms):
   if c>>i&1:v^=x
  Q.append(v)
 return forms,Q,linear(rows,ax['L'])
data=json.load(open(Path(__file__).with_name('core34-carry-receipt.json')))
res=[]
for i,(e,u) in enumerate(zip(data['E']['axes'],data['U']['axes'])):
 ge,Qe,Le=pols(e,E);gu,Qu,Lu=pols(u,U)
 W=basis(Qe+Qu);P0=basis([Le,Lu]);n=len(P0)
 basis0=basis(P0+[1<<i for i in range(D)]);dual=[solve(basis0,1<<i) for i in range(D)]
 Wp=basis([project(x,dual,n) for x in W]);k=len(Wp)
 rr=[]
 for b in range(1,1<<k):
  y=0
  for j,x in enumerate(Wp):
   if b>>j&1:y^=x
  rr.append(rank(formrows(y))//2)
 bound=max([k]+rr+([sum(rr+[])+1>>1] if k==2 else []))
 # k=2 pair ranks sum -> lower ceil(sum/2), all ranks are half-ranks.
 lb=len(W)-k+bound
 ub=rank(ge+gu)
 assert lb<=ub
 res.append({'axis':i+1,'dimW':len(W),'L_rank':n,'quotient_rank':k,'projected_half_ranks':rr,'lower':lb,'upper':ub,'separate':len(ge)+len(gu)})
print(json.dumps(res,indent=2))
