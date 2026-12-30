"""Independent checks. Python 3.11+, no packages. Archive programs are not executed."""
from fractions import Fraction as Q
from itertools import combinations, permutations, product
from math import prod, log, log1p, sqrt
from collections import Counter


# Rigorous bounds on logarithms via range reduction and a geometric series tail.
def logbounds(x):
    assert x >= 1
    j = x.numerator.bit_length() - x.denominator.bit_length()
    if x < 2**j:
        j -= 1
    def unit(w):
        assert 1 <= w <= 2
        v = (w-1)/(w+1)
        lo = sum(2*v**i/i for i in range(1, 49, 2))
        return lo, lo+2*v**49/(49*(1-v*v))
    return tuple(j*a+b for a,b in zip(unit(Q(2)), unit(x/2**j)))


def root_upper(x,k):
    assert 0 <= x <= 1
    a,b = 0, 10**17
    while b-a > 1:
        mid = (a+b)//2
        if Q(mid,10**17)**k >= x:
            b = mid
        else:
            a = mid
    return Q(b,10**17)


def scalar():
    cases = [(m,2,v) for m,v in enumerate((143,272,342,408,471,530),5)]
    for m,k,threshold in cases+[(3,3,367),(4,3,687),(3,2,16),(4,2,181)]:
        q = Q(m+1)
        lo,hi = [v*q/m for v in logbounds(q)]
        a,b = [min(1/(2*q),1/(k*(k+1)*z)) for z in (hi,lo)]
        V = logbounds(m/a)[1]
        if k == 2 and m < 5:
            y = root_upper(b/(m*(1-b)),k)
            B = 1+(1-b)*k*(1-y)*(1-(k-1)*b/2)
            lower = lo*B-V-1+a/2
        else:
            lower = lo-V-1+(k*lo-Q(1,2))*(1-root_upper(b/m,k))-Q(1,k*(k+1))
        assert lower > Q(threshold,1000)
        print('localization m k',m,k,'rational lower bound',int(lower*10**8),'/ 10^8')


def groups():
    for name,G,mul in [('C6',list(range(6)),lambda a,b:(a+b)%6),
                       ('S3',list(permutations(range(3))),lambda a,b:tuple(a[j] for j in b))]:
        e = G[0]
        assert any(mul(x,y)!=mul(y,x) for x in G for y in G) == (name=='S3')
        words = list(product(G,repeat=3))
        def test(w):
            x,y,z = w
            return mul(mul(x,y),z)==e
        centers = [w for w in words if test(w)]
        assert len(centers)==36
        for a,b in [(0,1),(1,1),(3,4),(2,5)]:
            for w in words:
                num = sum(prod((6*a if x==y else 0)+b-a for x,y in zip(w,c)) for c in centers)
                assert num == 36*(b**3+(6*test(w)-1)*a**3)
        print(name,len(centers),'centers x',len(words),'outputs x 4 radii exact')
    f = lambda r: ((1+r)*log1p(r)+(1-r)*log1p(-r))/2
    a,b = .5,1.
    for _ in range(50):
        r = (a+b)/2
        if r*log((1+r)/(1-r))/2 > 3*f(r):
            b = r
        else:
            a = r
    tau = a**3
    exec_opt = (3*f(a)-f(tau))/log(2)
    print('binary triple floating transition',round(tau,10),'execution',round(exec_opt,6))
    for t,expected in zip((.0001,.001,.01,.1,.5),(.004664,.021676,.101166,.477380,1.374574)):
        alt = (3*f(t**(1/3))-f(t))/log(2)
        assert abs(alt-expected)<5e-7
        print(t,'Wyner, alternative, ratio',round((3*t*f(a)/tau-f(t))/log(2),6),
              round(alt,6),round(exec_opt/alt,5))


# Signed Gauss sum. Each row contains only monomials x_i*x_j with i<j.
# Summing out x_i,x_j replaces x_i*x_j + x_i*f + x_j*g by f*g
# and multiplies the normalized sum by 1/2. Bit n is the constant 1.
def signed(rows):
    n = len(rows)
    unit = 1<<n
    linear = 0
    power = 0
    for i in range(n):
        if not rows[i]:
            continue
        j = (rows[i]&-rows[i]).bit_length()-1
        left = (rows[i]^(1<<j)) | (unit if linear>>i&1 else 0)
        right = rows[j] | (unit if linear>>j&1 else 0)
        rows[i] = rows[j] = 0
        linear &= ~((1<<i)|(1<<j))
        for k in range(i+1,j):
            if rows[k]>>j&1:
                rows[k] ^= 1<<j
                right |= 1<<k
        power += 1
        while left:
            a = left & -left
            left ^= a
            v = right
            while v:
                b = v & -v
                v ^= b
                if a==b:
                    linear ^= a
                elif max(a,b)==unit:
                    linear ^= min(a,b)
                else:
                    rows[min(a,b).bit_length()-1] ^= max(a,b)
    if linear & (unit-1):
        return 0
    return Q(-1 if linear else 1,1<<power)


def rank(rows):
    pivots = {}
    for v in rows:
        while v:
            i = v.bit_length()
            if i not in pivots:
                pivots[i] = v
                break
            v ^= pivots[i]
    return len(pivots)


def partitions(n,p=(0,)):
    if len(p)==n:
        yield p
    else:
        for i in range(max(p)+2):
            yield from partitions(n,p+(i,))


def replicas():
    assert signed([6,4,0]) == 0  # triangle
    assert signed([14,12,8,0]) == Q(-1,4)  # complete four
    for n in range(2,6):
        edges = list(combinations(range(n),2))
        count = 0
        for mask in range(1<<len(edges)):
            adj = [0]*n
            selected = [e for k,e in enumerate(edges) if mask>>k&1]
            for i,j in selected:
                adj[i] |= 1<<j
                adj[j] |= 1<<i
            for p in partitions(n):
                r = 1<<max(p)
                if r==1:
                    continue
                shift = [(1<<a)%r for a in p]
                rows = [0]*(r*n)
                for i,j in selected:
                    for t in range(r):
                        rows[i*r+t] ^= (1<<(j*r+t)) ^ (1<<(j*r+(t^shift[i]^shift[j])))
                exponent = 0
                for cut in range(1,r):
                    side = sum(1<<i for i,x in enumerate(shift) if cut&x)
                    exponent += rank(adj[i]&~side for i in range(n) if side>>i&1)
                assert signed(rows)==Q(1,1<<exponent),(n,mask,p)
                count += 1
        print('signed replica vs cut product, qubits',n,'labelled graphs x partitions',count)


def writing():
    # Noncommuting states with spectra (3/4,1/4) and (1/2,1/3,1/6)
    # in distinct bases. Check the index map, which only sees eigenvalues.
    N = 729
    probs = [(Q(3,4),Q(1,4)),(Q(1,2),Q(1,3),Q(1,6))]
    rule = []
    for p in probs:
        events = sorted((l/w,i,l) for i,w in enumerate(p) for l in range(1,N+1))[:N]
        seen = Counter()
        for k,(_,i,l) in enumerate(events,1):
            seen[i] += 1
            assert l==seen[i] and l<=k
            assert all(-1<=seen[j]-k*w<=len(p)*w for j,w in enumerate(p))
        rule.append([(i,l) for _,i,l in events])
    for word in product(range(2),repeat=5):
        paths = [((),k) for k in range(1,N+1)]
        for x in word:
            paths = [(s+(i,),l) for s,k in paths for i,l in [rule[x][k-1]]]
            counts = Counter(s for s,k in paths)
            assert len(set(paths))==N and all(k<=counts[s] for s,k in paths)
    print('sorted rank maps checked on 32 length-five words, all stops, 729 indices')
    # Two noncommuting qubit states with Bloch vectors along x,z.
    # Center at their midpoint. Enumerate projections using squared overlaps.
    c = 1/sqrt(2)
    s = [(1+c/2)/2,(1-c/2)/2]
    lam = [.75,.25]
    C = sum(v*log(v,2) for v in lam)-sum(v*log(v,2) for v in s)
    assert 0<C<1
    for m in range(1,6):
        levels = list(product(range(2),repeat=m))
        limit = N*2**(m*(C+.15))
        cap = {j:int(limit*prod(s[x] for x in j)) for j in levels}
        assert sum(cap.values())<=limit
        paths = [((),k) for k in range(1,N+1)]
        for _ in range(m):
            paths = [(p+(i,),l) for p,k in paths for i,l in [rule[0][k-1]]]
        counts = Counter(p for p,k in paths)
        mass = sum(min(counts[p],cap[j])/N*prod((1+c if a==b else 1-c)/2
                   for a,b in zip(p,j)) for p in levels for j in levels)
        assert 0<mass<=1+1e-12
        print('tilted center floating block',m,'projector budget',sum(cap.values()),'mass',round(mass,7))


def buckets():
    # Rows indexed by destination, entries in {-1,0,1} in transition lists
    # give absent, first or second vertex. Include every pair of actions.
    actions = list(product((-1,0,1),repeat=2))
    for maps in product(actions,repeat=2):
        rows = [[tuple(i for i in range(2) if a[i]==j) for a in maps] for j in range(2)]
        for weights in product((1,2,3),repeat=2):
            levels = {(0,0):[1,1]}
            ceiling = [1,1]
            paths = {sel:[1,1] for sel in product(range(2),repeat=2)}
            for t in range(1,10):
                out = {}
                for c,source in levels.items():
                    for j in range(2):
                        d = (c[0]+(j==0), c[1]+(j==1))
                        item = out.setdefault(d,[0,0])
                        item[j] = max(sum(source[i] for i in row) for row in rows[j])
                levels = out
                ceiling = [weights[j]*max(sum(ceiling[i] for i in row) for row in rows[j])
                           for j in range(2)]
                actual = [0,0]
                for c,item in levels.items():
                    for j in range(2):
                        load = item[j]*weights[0]**c[0]*weights[1]**c[1]
                        assert load<=ceiling[j]
                        actual[j] += load
                for sel,source in paths.items():
                    paths[sel] = [weights[j]*sum(source[i] for i in rows[j][sel[j]])
                                  for j in range(2)]
                    assert all(paths[sel][j]<=actual[j] for j in range(2))
                if maps==((0,1),(1,0)) and weights==(1,1):
                    assert actual==[t,t]
    print('count buckets sandwiched for 81 partial automata x 9 weights x 9 depths x 4 selectors')


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError("assertions required")
    buckets()
    scalar()
    groups()
    writing()
    replicas()
