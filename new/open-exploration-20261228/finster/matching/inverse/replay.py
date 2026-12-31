"""Reader with scalar eigenvalues, orbit averaging and an irrational test law."""
from fractions import Fraction as F
from itertools import permutations, product
from collections import Counter
import csv
import sympy as S
assert __debug__

with open('spectra.csv') as f:
    rows=list(csv.DictReader(f))
assert len(rows)==31
for n,row in zip(range(4,65,2),rows):
    _,d,b,s,m,f=map(F,row.values())
    assert int(row['n'])==n
    k=n//2
    # Nonzero eigenvalues on mean-zero contrasts, avoiding matrix inversion.
    lam=[F(1,n)]*(k-1)+[F(1,n**3)]*k
    assert s*sum(1/t for t in lam)==1
    assert d==2*n*min(lam)
    assert m*(k*2*n)==d
    assert sum(lam)-s==b*n*(n-2)
    assert f==b/s==F((n*n+1)**2,4*n*n)
    # Cut test in the nearest pair. Crossing mass always includes the paired edge.
    q=s*n**2
    q0=F(1,n*n)+s/n
    assert q0+s*F(n*n-1,2)==q
    assert (n-2)*q0+q==F(1,n)
    # Cauchy cut for singleton: q row minus baseline ≥ s/d.
    assert F(1,n*n)>=s/d
print('31 spectra. Pair and deletion bound ratio, matching and singleton cut.')

with open('../../population/correspondence/facets.csv') as f:
    for row in csv.DictReader(f):
        n=int(row['atoms'])
        h=F(row['shift'])
        l=F(row['compact_scale'])
        a=F(8 if n==10 else 10)/l
        s=h/l
        qdiag=F(1,n*n)-s*(1-F(1,n))/a
        qoff=F(1,n*n)+s/(n*a)
        assert -qdiag/s==F(row['inverse_diagonal'])
        assert -qoff/s==F(row['inverse_off_diagonal'])
        assert qdiag+(n-1)*qoff==F(1,n)
        assert s*(n-1)*n/a==1-n*n*qdiag
print('All shifted controls by the two eigenvalues.')

# Take a random Hamiltonian cycle on five labels. At each label independently
# orient its two copies, one for the preceding and one for the next link.
edges=Counter()
for order in permutations(range(5)):
    for flip in product(range(2),repeat=5):
        pairs=[(2*order[i-1]+flip[i-1],2*order[i]+1-flip[i]) for i in range(5)]
        assert len({x for pair in pairs for x in pair})==10
        edges.update(tuple(sorted(t)) for t in pairs)
assert len(edges)==40 and set(edges.values())=={480}
print('3840 explicit perfect matchings with multiplicity recover every clone edge.')

# Real-valued nonrational margins, two count vectors, diagonal left unchanged.
n=4
N=32
u=S.sqrt(2)/100
p=S.Matrix([S.Rational(1,4)+u,S.Rational(1,4)-u,S.Rational(1,4),S.Rational(1,4)])
Q=p*p.T-(S.eye(4)-S.ones(4)/4)/24
one=S.ones(4,1)
R=S.zeros(4)
for counts,t in [([8,8,8,8],1-N*u),([9,7,8,8],N*u)]:
    z=S.Matrix(counts)/N
    e=z-p
    B=S.simplify(Q+(e*one.T+one*e.T-2*S.diag(*e))/(n-2))
    assert min(B)>0 and S.simplify(B*one-z)==S.zeros(4,1)
    # Sylvester on the first three coordinates suffices since constants vanish.
    cov=S.simplify(z*z.T-B)
    assert S.simplify(cov*one)==S.zeros(4,1)
    assert all(cov[:j,:j].det().simplify()>0 for j in range(1,4))
    R+=t*B
assert S.simplify(R-Q)==S.zeros(4)
print('Irrational four-label law recovered exactly by the two count strata.')
