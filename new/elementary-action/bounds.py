"""Independent, direct dot-product checks for both resource counts and the anonymous laws."""
from itertools import combinations,product
from functools import cache
from collections import Counter
from action import dump
assert __debug__
def dot(x,y):return (x&y).bit_count()%2
def orthos(n):
    def rec(cols,pool):
        if len(cols)==n:yield cols
        for x in pool:
            yield from rec(cols+(x,),[y for y in pool if not dot(x,y)])
    return rec((),[x for x in range(1<<n) if dot(x,x)])
def free(n):return (max(1,(n+2)//3)-1).bit_length()
def blind(n):return (n-1)//2 if n>=4 else 0
def audit(n):
    byk=Counter()
    for f in orthos(n):
        byk[len(set(f)&{1<<i for i in range(n)})]+=1
        c=[tuple(dot(x,3<<(2*i)) for i in range(blind(n))) for x in f]
        assert max(Counter(c).values())<4
    return sum(byk.values())
def splits(n):
    universe=(1<<n)-1
    for z in range(1,universe):
        a=z.bit_count()
        if a%2:t=next(1<<i for i in range(n) if not z>>i&1)
        elif n%2:t=universe^(z&-z)
        else:t=(z&-z)|next(1<<i for i in range(n) if not z>>i&1)
        u=z^t
        assert not dot(u,u) and dot(u,z) and (z^u)==t
        assert max(n-t.bit_count(),t.bit_count())>=n-2+n%2
    mask=(1<<(blind(n)*2))-1
    v=[a for a in range(1<<n) if not dot(a,a) and not ((a^(a>>1))&mask&0x55555555)]
    assert all(not dot(a,b) for a in v for b in v)
@cache
def parts(n,lo=1):
    if not n:return [()]
    return [(a,)+p for a in range(lo,n+1) for p in parts(n-a,a)]
def raw(n,k):
    if k%2:return 2 if min(k,n-k)==1 else 3
    def valid(p):
        sums=1
        for a in p:sums|=sums<<a
        return not (sums>>k&1)
    return n-max(len(p) for p in parts(n) if valid(p))
def exact_menu(n):
    # k promised. Search all off-diagonal unit panels by their union of detected masks.
    full=(1<<n)-1
    candidates=range(1,full)
    R=[sum(1<<m for m in candidates if dot(m,full^(1<<i)^(1<<j))) for i,j in combinations(range(n),2)]
    @cache
    def f(U):
        if not U:return 0
        b=U&-U
        return 1+min(f(U&~r) for r in R if b&r)
    for k in range(1,n):
        assert raw(n,k)==f(sum(1<<m for m in candidates if m.bit_count()==k))
    assert f((1<<full)-2)==n-1
def estimates(n):
    ones=(1<<n)-1
    def star(a):return a^(ones if dot(a,a) else 0)
    def challenge(c,d):
        assert not c&d
        return star(c)&star(d)
    j=[challenge(1<<i,1<<k) for i in range(2) for k in range(2,n) if i==0 or k==2]
    assert len(j)==n-1
    a,b=challenge(3,4),challenge(ones^3,1)
    assert a==3 and b==ones^3
    assert all(any(dot(m,w) for w in j) and (not dot(m,m) or dot(m,a)!=dot(m,b)) for m in range(1,ones))
if __name__=='__main__':
    print('All ordered orthonormal frames, ranks 1..6', [audit(n) for n in range(1,7)])
    for n in range(4,17):splits(n)
    for n in [4,6,8]:exact_menu(n)
    for n in range(4,17,2):estimates(n)
    records=[]
    for n in range(1,257):
        bins=2**free(n)
        assert (n<=3*bins and (bins==1 or n>3*(bins//2)))
        if n>=4:assert blind(n)==1+blind(n-2+n%2)
        row=dict(r=n,free=free(n),blind=blind(n))
        if n%2==0 and 4<=n<=16:
            row['raw']=[raw(n,k) for k in range(1,n)]
            print('r',n,'off-diagonal unit panels by k',row['raw'])
        records.append(row)
    dump('costs',records)
    print('Addressable and blind counts, r=1..256. Adversarial splits and paired probes through r=16.')
