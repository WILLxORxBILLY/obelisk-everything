"""Binary cohomology arithmetic in P(L+3) and small quadratic spaces."""
from itertools import combinations,product
from collections import Counter

def reduce_monomial(a,b):
    while b>=4:
        a,b=a+1,b-1
    return set() if a>=3 else {(a,b)}

def mul(*args):
    m={(0,0)}
    for f in args:
        s=set()
        for a,b in f:
            for i,j in m:
                s ^= reduce_monomial(a+i,b+j)
        m=s
    return m

def part(m,d):
    return {t for t in m if sum(t)==d}

def sq1(m):
    s=set()
    for a,b in m:
        if a%2: s^=reduce_monomial(a+1,b)
        if b%2: s^=reduce_monomial(a,b+1)
    return s

def ring():
    x,y,e={(1,0)},{(0,1)},{(0,0)}
    w=mul(*([x^e]*3+[x^y^e]+[y^e]*3))
    assert not part(w,1)
    assert part(w,2)==mul(x,y) and part(w,3)==sq1(part(w,2))
    assert mul(part(w,2),part(w,3))=={(2,3)}
    print('Stiefel-Whitney monomials',sorted(w),'number <w2 w3> = 1')
    # Formal homogeneous degree-five polynomials before any reduction
    # q Sq1(q) for q=x^2+xy+y^2. Entries are x exponents.
    def conv(s,t):
        r=set()
        for i,j in product(s,t): r^={i+j}
        return r
    assert conv({2,1,0},{2,1})==({4}^conv({2,1,0},{2})) ^ {4,3,2,1}
    print('anisotropic Wu + Sq1 decomposition OK')

def forms(n):
    stats=Counter()
    pts=range(1<<n)
    pairs=list(combinations(range(n),2))
    for a in range(1<<len(pairs)):
        edges=[t for i,t in enumerate(pairs) if a>>i&1]
        rows=[0]*n
        for i,j in edges:
            rows[i]|=1<<j
            rows[j]|=1<<i
        seen=1
        for _ in range(n):
            for i,row in enumerate(rows):
                if seen>>i&1: seen|=row
        polar=[0]*len(pts)
        q0=[0]*len(pts)
        for x in pts[1:]:
            i=(x&-x).bit_length()-1
            y=x^(1<<i)
            polar[x]=polar[y]^rows[i]
            q0[x]=q0[y]^((rows[i]&y).bit_count()%2)
        rank=len(set(polar)).bit_length()-1
        for lin in pts:
            q=[q0[x]^((lin&x).bit_count()%2) for x in pts]
            zero=[x for x in pts if not q[x]]
            detector=any((polar[x]&y).bit_count()%2 for x in zero for y in zero)
            charged=any(q[x] and not polar[x] for x in pts)
            assert detector==(rank>=4 or (rank==2 and (charged or len(zero)>len(q)//2)))
            assert len(set(zip(q,polar)))==1<<(rank+int(charged))
            stats['forms']+=1
            stats['detected']+=int(detector)
            if seen==lin==len(pts)-1 and charged:
                assert n>=5
                stats['connected descent failures']+=1
    print(n,dict(stats))

if __name__=='__main__':
    assert __debug__
    ring()
    for n in range(2,6): forms(n)
