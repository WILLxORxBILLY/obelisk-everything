"""Common positive words, exact delays and constructive upper bounds."""
from collections import Counter, deque
from itertools import combinations

def graph(n, mask):
    rows = [0] * n
    for b, (i, j) in enumerate(combinations(range(n), 2)):
        if (mask >> b) & 1:
            rows[i] |= 1 << j
            rows[j] |= 1 << i
    return tuple(rows)

def hit(M, i, j):
    return (M[i] >> j) & 1

def turn(M, i, j):
    assert hit(M, i, j)
    change = M[i] ^ (1 << j)
    out = list(M)
    out[j] ^= change
    while change:
        x = change & -change
        out[x.bit_length()-1] ^= 1 << j
        change ^= x
    return tuple(out)

def row_distance(M, i, j):
    # Rooted at the changed turn. Running XOR gives Mv in Gray-code order.
    best = len(M)+1
    v = mv = 0
    for t in range(1, 1 << len(M)):
        bit = t & -t
        v ^= bit
        mv ^= M[bit.bit_length()-1]
        if ((v >> j) & 1) or ((mv >> i) & 1):
            best = min(best, (v | mv).bit_count())
    return best

def construct(old, new, i, j):
    n = len(old)
    k = next(k for k in range(n) if k != j and hit(old, i, k))
    other = [l for l in range(n) if l not in (i,j,k)]
    def count(a,b):
        return sum(hit(new,i,l)==a and hit(new,k,l)==b for l in other)
    word = []
    def both(a,b):
        nonlocal old, new
        old, new = turn(old,a,b), turn(new,a,b)
        word.append((a,b))
    if count(1,0) < count(1,1):
        both(i,k)
    if hit(new,k,j):
        both(i,j)
    assert hit(old,k,j) and not hit(new,k,j)
    if count(0,1) > count(1,1):
        both(k,i)
    assert len(word) <= 3
    switches = len(word)
    for l in other:
        if hit(new,k,l):
            if not hit(new,i,l):
                both(k,l)
            both(i,l)
    assert len(word)-switches <= n-3
    assert new[k]==1<<i and old[k]==(1<<i | 1<<j)
    assert turn(new,k,i)==new and turn(old,k,i)!=old
    assert len(word)+1 <= n
    return len(word)+1

def shortest(old, new):
    # BFS by word length until one after-graph has two distinct before-graphs.
    queue = deque([(old,new,0)])
    seen = {new:old}
    while queue:
        u,v,h = queue.popleft()
        for i in range(len(u)):
            common = u[i] & v[i]
            while common:
                b = common & -common
                common ^= b
                j = b.bit_length()-1
                u1,v1 = turn(u,i,j),turn(v,i,j)
                if v1 not in seen:
                    seen[v1] = u1
                    queue.append((u1,v1,h+1))
                elif seen[v1]!=u1:
                    return h+1
    raise AssertionError('no collision found')

def check(n):
    lengths = Counter()
    made = Counter()
    worst = {}
    i,j = 0,1
    for mask in range(1,1 << (n*(n-1)//2),2):
        old = graph(n,mask)
        new = turn(old,i,j)
        if old==new:
            continue
        assert turn(new,i,j)==old
        d = row_distance(new,i,j)
        upper = construct(old,new,i,j)
        h = shortest(old,new)
        assert d<=2*h+1 and h<=upper<=n
        lengths[h] += 1
        made[upper] += 1
        worst.setdefault(h,(mask,i,j,d))
    print('vertices',n,'changing turns',sum(lengths.values()))
    print('minimum horizons',sorted(lengths.items()),'construction',sorted(made.items()))
    print('first worst (mask,i,j,d)',worst[max(lengths)])

def example():
    old = graph(6,1859)
    new = turn(old,0,1)
    def pair(M):
        a = turn(M,0,1)
        return turn(a,1,5), turn(turn(a,1,0),1,3)
    x,y = pair(old)
    u,v = pair(new)
    assert hit(x,0,2) != hit(y,0,2) and u==v
    assert shortest(old,new)==3

if __name__=='__main__':
    example()
    assert 5**16 * 12**3 < 8**16
    # Every ordered turn can be relabeled to 0 -> 1.
    for n in range(3,7):
        check(n)
