"""Independent Pauli-matrix construction over Gaussian integers."""
import sympy as s, csv
from itertools import permutations,product
assert __debug__
S=s.eye(2),s.Matrix([[0,1],[1,0]]),s.Matrix([[0,-s.I],[s.I,0]]),s.diag(1,-1)
P=[s.kronecker_product(x,y)for x,y in product(S,repeat=2)]
def hit(x,y):
 return (sum((a!=0 and b!=0 and a!=b)for a,b in zip(divmod(x,4),divmod(y,4))))%2
def rank(q):
 a={0}
 for x in q:a|={x^y for y in a}
 return len(a)
found={}
for x,y,z,w in permutations(range(1,16),4):
 if hit(x,y) and hit(z,w) and rank([x,y,z,w])==16:
    m=hit(x,z)+2*hit(x,w)+4*hit(y,z)+8*hit(y,w)
    found.setdefault(m,[x,y,z,w])
assert len(found)==10
for row in csv.DictReader(open('chart.csv')):
 m=int(row['mask'])
 assert (m in found)==(int(row['nullity'])==0)
 if m not in found:continue
 q=found[m]
 e,=[x for x in range(1,16) if all(hit(x,y)for y in q)]
 u=0
 for i,v in enumerate(q):
    if int(row['fifth'])>>i&1:u^=v
 assert e==u
 for a,b,c,d in product((1,-1),repeat=4):
    x,y,z,w=[P[t]for t in q]
    U=a*x+b*y;V=c*z+d*w;T=(U*V+V*U)/4
    r=s.Rational(row['cos2'])
    assert s.expand(T.trace())==0 and (T*T).expand()==r*P[0]
    # physical shape scaled by 4, variable t
    t=s.Symbol('t')
    f=((P[0]+U)*(P[0]+V)).expand().charpoly(t).as_expr()
    assert s.expand(f-((t-1)**4-16*r*t*t))==0
    assert s.Rational(row['iidbase'])==s.Rational(207,50)+s.Rational(34,25)*r
 print(m,tuple(q),e,'all 16 choices')
print('160 ordered physical products and 10 completions, 6 faithful exclusions')
