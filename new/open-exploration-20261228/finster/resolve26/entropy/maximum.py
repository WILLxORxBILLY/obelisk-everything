"""Exact finite controls for Maximum.md. The classification proof is written."""
from itertools import combinations, product
from fractions import Fraction as Q
if not __debug__: raise RuntimeError('Do not disable assertions')
E=list(map(frozenset,combinations(range(5),2)))
A=[[int(not i&j) for i in E]for j in E]
I=[[int(i==j)for i in E]for j in E]
B=[[(i+a-Q(1,3))/2 for i,a in zip(*r)]for r in zip(I,A)]
for i,j in product(range(10),repeat=2):
    assert sum(A[i][k]*B[k][j]for k in range(10))==I[i][j]
    assert sum(B[i])==Q(1,3) and sum(z*z for z in B[i])==Q(11,18)
assert 9+8*Q(1,2)**2+Q(1,3)**2==Q(100,9)
assert Q(100,9)*Q(3,40)**2==Q(1,16)
assert Q(11,18)*Q(3,2)**2+1==Q(19,8) and Q(19,8)/2<Q(5,4)
print('Petersen inverse, majorant and strict residual coefficient verified')
def edges(x): return set(map(frozenset,combinations(x,2)))
def cycle(x):return {frozenset([a,b])for a,b in zip(x,x[1:]+x[:1])}
square=cycle('0123')
ad,bc=frozenset('13'),frozenset('02')
bits={frozenset('12'),frozenset('23')}
pairs=edges('134')
for tri in ('','456','045','024'):
    R=square|edges(tri)
    assert len(R)==(7 if tri else 4)
    for C in combinations('0123456789',3):
        p=edges(C)
        n=len(R&p)
        if not tri:
            assert n<=2 and (n!=2 or p&{ad,bc})
        elif tri=='024':
            if n==3: assert bc in p
            if n==2: assert p&pairs
        else:
            if n==3: assert p==edges(tri)
            if n==2: assert len(bits&p)<=2*(ad in p)+(bc in p)
print('Four-cycle with all admissible triangle intersections, 480 ambient triples verified')
