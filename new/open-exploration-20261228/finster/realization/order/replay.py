from fractions import Fraction as Q
from itertools import product,combinations
import csv,math
if not __debug__:raise RuntimeError()
rows=list(csv.reader(open('limits.csv')))[1:]
assert len(rows)==61
for i,row in enumerate(rows,4):
    n=int(row[0]); l,u,a,b,x,y=map(Q,row[1:])
    assert i==n and 0<=x<=y<=Q(4,n*n) and max(y-x,b-a)<Q(1,10**14)
    assert l in [j*j for j in range(n%2,n,2)] and int(l**.5+2)**2==u
    def f(t):
        m=n-n*(n-1)*t
        return (3*n-2)*n-(6*n-8)*n*(n-1)*t+24*math.comb(n,4)*t*t-(l+u)*m+l*u
    assert f(a)>=0>=f(b) and 0<=a<=b<=Q(1,2*n-3)
    for z in a,b:assert l<=n-n*(n-1)*z<=u
    def poly(t):return sum(math.comb(n,2*j)*(-t)**j for j in range(n//2+1))
    assert poly(x)>=0>=poly(y)
    if n<=10:
        h=Q(1,n*n)
        w={}
        for t in product((-1,1),repeat=n):
            w[t]=sum((-h)**(len(v)//2)*math.prod(v) for k in range(0,n+1,2) for v in combinations(t,k))/2**n
        assert min(w.values())>=0
        for k in range(n+1):
            assert sum(m*math.prod(t[:k]) for t,m in w.items())==(0 if k%2 else (-h)**(k//2))
print('Binomial and fourth moment endpoint checks passed. Exhaustive sign words through n=10.')
