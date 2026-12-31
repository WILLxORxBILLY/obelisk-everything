"""Exact independent finite audit. All vectors are integer bit masks."""
from pathlib import Path
from functools import reduce
from itertools import combinations, permutations, product
from collections import Counter
from operator import xor
import json
import sys, math
if not __debug__:
    raise RuntimeError('Run with assertions enabled')
def bitrank(v):
    pivots = {}
    for x in v:
        while x:
            i = x.bit_length()
            if i not in pivots:
                pivots[i] = x
                break
            x ^= pivots[i]
    return len(pivots)
def total(it):
    return reduce(xor,it,0)
def orth(n):
    # Number of ordered orthonormal bases. The residual complement must
    # have nonzero characteristic when it has positive dimension.
    if n==1:
        return 1
    return ((1<<(n-1))-(n%2))*orth(n-1)
def spaces(n):
    if n==0:
        yield ()
        return
    def gen(last,left,prefix):
        if not left:
            yield prefix
            return
        for i in range(last+1,1<<n):
            if i.bit_count()%2 and not any((i&j).bit_count()%2 for j in prefix):
                yield from gen(i,left-1,prefix+(i,))
    yield from gen(0,n,())
def table(n):
    E = list(range(n))
    T = list(combinations(E[:-1],3))
    F = list(spaces(n))
    fact = 1
    for i in range(1,n+1):
        fact *= i
    assert len(F)*fact==orth(n)
    directions = []
    for t in T:
        directions.append([(a,b,1<<c) for a,b,c in permutations((*t,n-1),3)])
    hist = Counter()
    atom = {}
    for w in range(1<<len(T)):
        m = [[(1<<i if i==j else 0) for j in E] for i in E]
        for k,D in enumerate(directions):
            if w>>k&1:
                for a,b,c in D:
                    m[a][b] ^= c
        assert all(total(m[i])==1<<i for i in E)
        # Build every operator by binary addition of previous rows.
        vecs = [[0]*n]
        for row in m:
            vecs += [[a^b for a,b in zip(vec,row)] for vec in vecs]
        assert all(vecs[1<<i][j]==vecs[1<<j][i] for i in E for j in E)
        rank = []
        K = []
        for x,M in enumerate(vecs):
            err = []
            for y,mxy in enumerate(M):
                e = total(M[j] for j in E if mxy>>j&1)^mxy
                assert not (e>>y)&1
                err.append(e)
            assert all((err[i]>>j&1)==(err[j]>>i&1) for i,j in combinations(E,2))
            K.append(err)
            rank.append(bitrank(err))
        r = sum((1<<n)-(1<<(n-k)) for k in rank)
        hist[r] += 1
        if not r:
            continue
        assert 64*r>=27*(1<<(2*n))
        if 64*r==27*(1<<(2*n)):
            assert Counter(rank)=={0:7<<(n-4),2:9<<(n-4)}
            # The radical is the common period space of the K map here.
            centre = [z for z in range(1<<n)
                      if all(K[z^x]==K[x] for x in range(1<<n))]
            assert bitrank(centre)==n-4
            assert len(centre)==1<<(n-4)
            # Check the quotient has two complementary planes of good selectors.
            good = [x for x,k in enumerate(rank) if not k]
            outside = [x for x in good if x not in centre]
            p = outside[0]
            h = [x for x in good if x^p in good]
            j = [x for x in good if x in centre or x not in h]
            assert len(h)==len(j)==1<<(n-2)
            assert bitrank(h)==bitrank(j)==n-2 and bitrank(h+j)==n
            if w==3:
                atom = dict(n=n,d=w,good=good,centre=centre,planes=[h,j],ranks=rank,columns=K)
        else:
            assert 128*r>=57*(1<<(2*n))
    assert hist[0]==len(F)
    assert hist[27*(1<<(2*n-6))]==(orth(n)//(72*math.factorial(n-5)) if n>=5 else 0)
    print('Rank',n,'ordered orthogonal frames',orth(n),'detection numerators',sorted(hist.items()))
    return dict(n=n,hist=sorted(hist.items()),order=orth(n),denominator=1<<(2*n),sample=atom)
def tensor(a,b):
    return ((a if b&1 else 0) | (4*a if b&2 else 0))
def fibres():
    # Enumerate all 2^20 systems after fixing the leading outer product.
    blocks = []
    for p,q in product(range(16),repeat=2):
        blocks.append([tensor(a,b)^(p if b&1 else 0)^(q if b&2 else 0)
                       for a,b in product(range(4),repeat=2)])
    hist = Counter()
    for u in blocks:
        for v in blocks:
            cnt = [0]*16
            for a in range(4):
                for b in range(4):
                    # transpose only the addresses so that v contributes
                    # the linear term in a.
                    cnt[u[4*a+b]^v[a+4*b]^tensor(b,a)] += 1
            hist.update(cnt)
    assert sum(hist.values())==1<<20 and max(hist)==7 and hist[7]==16
    print('Four-equation system sizes',sorted(hist.items()))
    return sorted(hist.items())
out = dict(candidates=[table(n) for n in [4,5,6]],fibres=fibres())
data = json.dumps(out,separators=(',',':'),sort_keys=True)+'\n'
path = Path('counts.json')
if '--record' in sys.argv:
    path.write_text(data)
assert path.read_text()==data

# Independently count unordered orthogonal planes with disjoint supports.
for r,want in zip((5,6,7,8),(0,20,210,6720)):
    even = [x for x in range(1,1<<r) if x.bit_count()%2==0]
    planes = [(x,y,x|y) for x,y in combinations(even,2) if y<(x^y) and (x&y).bit_count()%2]
    support = Counter(a for x,y,a in planes)
    assert all(support[a]==((3**a.bit_count()-3)//24 if a.bit_count()%2 else 0)
               for a in range(1<<r))
    pairs = sum(s*t for a,s in support.items() for b,t in support.items() if not a&b)//2
    count = pairs*orth(r-4)//math.factorial(r-5)
    assert count==want
    print('Basis-pass extremizers',r,count)
