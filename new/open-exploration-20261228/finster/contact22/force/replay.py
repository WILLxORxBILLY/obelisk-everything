"""Reconstruct actual products, signed affine minimum and crossing from a second representation."""
from itertools import combinations_with_replacement,product,combinations
import csv,sympy as s
from math import prod
from functools import lru_cache
assert __debug__
Q=s.Rational
a=Q(2500000000000000000000001,10**24)
I=s.eye(2);X=s.Matrix([[0,1],[1,0]]);Y=s.Matrix([[0,-s.I],[s.I,0]]);Z=s.diag(1,-1)
axis=[s.kronecker_product(x,y) for x,y in [(X,I),(Y,I),(Z,X),(Z,Y),(Z,Z)]]
P=[sum((b*z for b,z in zip(x,axis)),s.zeros(4)) for x in product([1,-1],repeat=5)if prod(x)==1]
P.append(P[0]+(-10*axis[0]+6*axis[1])/17)
assert all((v*v-5*s.eye(4)).expand().is_zero_matrix and v.trace()==0 for v in P)
K=s.zeros(17)
data=list(csv.DictReader(open('prices.csv')))
assert len(data)==289
for i,j in combinations_with_replacement(range(17),2):
 x,y=P[i],P[j]
 m=(x*y).trace().expand()/20
 for r in range(9): # degree <=8 in r
    A=(s.eye(4)+r*x)*(s.eye(4)+r*y)
    t=-2*(1+5*r*r*m)
    d=(1-5*r*r)**2
    assert A.expand().charpoly().all_coeffs()==[1,2*t,t*t+2*d,2*t*d,d*d]
 # modulus sums on the two quadratic copies
 b=(1+a*m)**2;det=(a-1)**2
 ss=16*max(b,det)
 sq=max(4*det,8*b-4*det)
 K[i,j]=K[j,i]=(Q(43,200)*sq-Q(9,200)*ss-Q(47,50))/(1+a)**2
for t,(i,j) in zip(data,product(range(17),repeat=2)):
 assert int(t['i'])==i and int(t['j'])==j and K[i,j]==Q(t['compact'])
print('153 products x 9 exact characteristic polynomials, 289 ordered prices')
T=s.eye(17)[:,:16]-s.eye(17)[:,16]*s.ones(1,16)
H=T.T*K*T
assert all(H[:i,:i].det(method='domain-ge')>0 for i in range(1,17))
p=s.eye(17)[:,16]-T*H.inv()*(T.T*K[:,16])
c=(K*p)[0]
assert sum(p)==1 and K*p==s.ones(17,1)*c and c<Q(-7,1000) and p[16]<0
r=s.Matrix([Q(1,16)]*16+[0])
assert min(K*r)>0 and (K*r)[16]>(K*r)[0]
q=(1023*r+s.eye(17)[:,16])/1024
val=(q.T*K*q)[0];V=K[0,0]-val
assert val>0
levels=list(csv.DictReader(open('../single/quota.csv')))
passed=[int(t['N'])for t in levels if val-V/Q(t['within'])<=c]
assert passed==list(range(17,123))
print('16 positive tangent pivots, signed solution outside simplex, accepted 17..122')
# independent composition and minimum covers using 16 numbered spots
T=list(csv.DictReader(open('joint.csv')))
bad={tuple(int(z[b])for b in ['i','j','l'])for z in T if int(z['blocked'])}
high={j for j in range(16) if K[16,j] in sorted(set(K[16,:16]))[-2:-1]}
assert len(T)==680 and len(high)==3 and bad=={(0,j,16)for j in high}
edges={pair for pair in combinations(range(16),2) if (pair[1]-pair[0])%16 not in (1,15)}
assert len(edges)==104 and 2*(len(edges)-1)<16*13
codes=set()
for i in range(16):
 for h in combinations(set(range(16))-{i},3):
    code=frozenset(tuple(sorted([i,j])) for j in h)
    assert code & edges
    codes.add(code)
assert len(codes)==7280
# Exact residual count decision tree with exchangeable unnamed positions.
@lru_cache(None)
def cost(counts):
 n=sum(counts)
 if (counts[0]==0 or n==1) and (counts[1]<3 or counts[1]==n):return 0
 return 1+max(cost(tuple(b-(i==j)for j,b in enumerate(counts))) for i,x in enumerate(counts) if x)
assert cost((1,3,1,11))==15
print('104-edge cover, 7280 different truth rows, 87360 roles, discovery 15')
print('reachable recursion states',cost.cache_info().currsize)
