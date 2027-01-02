from fractions import Fraction as F
from itertools import product
# Every poset topological numbering. For n<=5 enumerate upper triangular relations,
# exact transitivity and ideal difference set determine full linear width.
def ideals(n,rel):
 return [x for x in range(1<<n) if all(not ((x>>j)&1) or ((x>>i)&1) for i,j in rel)]
def linearwidth_small(n,ids):
 # only n<=5, determine if kernel of dim n-d exists via subspace extension.
 diff={x^y for x in ids for y in ids}
 spaces={frozenset([0])}
 for dim in range(1,n+1):
  ns=set()
  for sp in spaces:
   for v in range(1,1<<n):
    if v in sp or v in diff:continue
    p=frozenset(set(sp)|{x^v for x in sp})
    if (set(p)-{0})&diff:continue
    ns.add(p)
  if not ns:return n-dim+1
  spaces=ns
 return 0
for n in range(1,6):
 pairs=[(i,j) for i in range(n) for j in range(i+1,n)]
 mins={}
 for bits in range(1<<len(pairs)):
  rel={x for i,x in enumerate(pairs) if (bits>>i)&1}
  if any((i,k) not in rel for i,j in rel for jj,k in rel if j==jj):continue
  ids=ideals(n,rel);d=linearwidth_small(n,ids)
  height2=not any(j==jj for i,j in rel for jj,k in rel)
  assert (d==n)==height2
  if d==n:
   b=sum(not any(i==x for i,j in rel) for x in range(n))
   for q in [F(1,5),F(1,2),F(4,5),F(9,10)]:
    h=sum(q**sum(i==x for i,j in rel) for x in range(n))
    assert h>=b+(n-b)*q**b
    mins[q]=min(mins.get(q,h),h)
 assert all(v==min(F(b)+(n-b)*q**b for b in range(1,n+1)) for q,v in mins.items())
 print(n,'full-width biased optimum exact')
print('all enumerated posets through five points: affine full-width equivalence and exact rational envelope')
