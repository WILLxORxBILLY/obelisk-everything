"""Checks for Memory.md. Integer bit j is the answer to question j."""
from itertools import combinations, product
from collections import Counter

def closure(start, successors):
    seen = {start}
    stack = [start]
    while stack:
        for p in successors(stack.pop()):
            if p not in seen:
                seen.add(p)
                stack.append(p)
    return seen

def raw(T,A,b):
    """Brute force on pairs of future and raw answer row."""
    mask = (1 << len(T[0])) - 1
    def successors(p):
        s, z = p
        for i, t in enumerate(T[s]):
            yield t, A[s][i] ^ (mask if (z >> i)&1 else 0)
    return len(closure((0,b), successors))

def signed(T,A):
    """Signed equations on normalized incoming rows, root is recurrent."""
    mask = (1 << len(T[0])) - 1
    def norm(w): return w ^ (mask if w & 1 else 0)
    vertices = {(t, norm(A[s][i])) for s,row in enumerate(T) for i,t in enumerate(row)}
    p = next(v for v in vertices if v[0]==0)
    sign = {p:0}
    stack = [p]
    balanced = True
    while stack:
        p = stack.pop()
        s,z = p
        for i,t in enumerate(T[s]):
            q = t,norm(A[s][i])
            bit = sign[p] ^ ((z >> i) & 1) ^ (A[s][i]&1)
            if q not in sign:
                sign[q] = bit
                stack.append(q)
            elif sign[q] != bit:
                balanced = False
    assert set(sign)==vertices
    return len(vertices), balanced

def strongly_connected(T):
    return all(len(closure(s,lambda p:T[p]))==len(T) for s in range(len(T)))

def minimal(T,A):
    colors = [0]*len(T)
    for _ in T:
        keys = [(tuple(A[s]),tuple(colors[t] for t in T[s])) for s in range(len(T))]
        colors = [keys.index(k) for k in keys]
    return len(set(colors)) == len(T)

def recurrent_tests(n,repeat):
    counts = Counter()
    for T in product(list(product(range(n),repeat=2)),repeat=n):
        if not strongly_connected(T): continue
        options = list(product([0,2],[0,1])) if repeat else list(product(range(4),repeat=2))
        for A in product(options,repeat=n):
            if not minimal(T,A): continue
            m, balanced = signed(T,A)
            cost = min(raw(T,A,b) for b in range(4))
            assert cost == (m if balanced else 2*m)
            counts[balanced]+=1
    print('futures',n,'repeat required',repeat,'balanced',counts[True],'unbalanced',counts[False])

def reduction(n,edges):
    m = n + len(edges)
    T = [[1+i if i<n else 1 for i in range(m)]] + [[i+1]*m for i in range(m)]
    A = [[0]*m for _ in T]
    mask = (1<<m)-1
    for k,(i,j) in enumerate(edges):
        e = n+k+1
        h = (1<<i)|(1<<(n+k))
        A[e] = [h ^ (mask if (h>>q)&1 else 0) for q in range(m)]
        T[i+1][j]=T[j+1][i]=e
        A[i+1][j]=A[e][j]
        A[j+1][i]=A[e][i]
    assert all(((row[i]>>i)&1)==0 for row in A for i in range(m))
    assert minimal(T,A)
    assert len(closure(0, lambda p:T[p]))==len(T)
    assert len({tuple(a) for a in A})==len(A)
    return T,A

def check_graphs(n):
    count = 0
    rows = 0
    pairs = list(combinations(range(n),2))
    for flags in product([0,1],repeat=len(pairs)):
        E = [e for e,f in zip(pairs,flags) if f]
        if len({i for e in E for i in e}) < n: continue
        T,A = reduction(n,E)
        costs = []
        for b in range(1<<len(T[0])):
            value = raw(T,A,b)
            uncut = sum(((b>>i)^(b>>j))&1==0 for i,j in E)
            optimum_given_vertices = len(T)+uncut
            assert value>=optimum_given_vertices
            if all((b>>i)&1==b&1 for i in range(n,len(T[0]))):
                assert value==optimum_given_vertices
            costs.append(value)
        maxcut = max(sum(p[i]!=p[j] for i,j in E) for p in product((0,1),repeat=n))
        assert min(costs)==1+n+2*len(E)-maxcut
        rows+=len(costs)
        count+=1
        if all(flags): print('complete graph',n,'futures',len(T),'minimum raw',min(costs))
    print('vertices',n,'labeled graphs without isolates',count,'initial rows',rows)

if __name__=='__main__':
    assert __debug__
    for n in (1,2,3):
        recurrent_tests(n,n==3)
    for n in (2,3,4):
        check_graphs(n)

def replay_specialization(n):
    """Every ordered zero-diagonal E, C initially zero."""
    mask=(1<<n)-1
    def norm(row): return row ^ (mask if row&1 else 0)
    hist=Counter()
    for vals in product((0,1),repeat=n*(n-1)):
        it=iter(vals)
        E=[sum((0 if i==j else next(it))<<j for j in range(n)) for i in range(n)]
        cols=[sum(((E[i]>>j)&1)<<i for i in range(n)) for j in range(n)]
        K=[x^y for x,y in zip(E,cols)]
        H=closure(0,lambda z:[z^x for x in cols])
        obs=sorted({norm(z) for z in H})
        T=[[obs.index(norm(z^x)) for x in cols] for z in obs]
        A=[[E[i]^z^(mask if (z>>i)&1 else 0) for i in range(n)] for z in obs]
        assert minimal(T,A)
        m,bal=signed(T,A)
        rowclasses=len({norm(x) for x in K})
        assert m==len(obs)*rowclasses
        value = m if bal else 2*m
        pred = len(H) if rowclasses==1 else 2*len(obs)*rowclasses
        assert value==pred
        assert value==min(raw(T,A,b) for b in range(1<<(n-1)))
        hist[len(obs),value]+=1
    print('replay names',n,'all ordered E, C=0',sum(hist.values()),sorted(hist.items()))

def threshold(d):
    g = d + (d+1)//2 + (d+3)//4
    assert g==max((7*d+3)//4,(7*(d+1)+3)//4-1 if d%2 else 0)
    cols=list(range(1,8))*(d//4)+[[],[1,2,4],[1,2,4,7],list(range(1,7))][d%4]
    assert len(cols)==g
    weights=[sum(bin(x&c).count('1')%2 for c in cols) for x in range(1,8)]
    assert min(weights)==d

if __name__=='__main__':
    for n in (2,3,4):
        replay_specialization(n)
    for d in range(1,257):
        threshold(d)
    print('eight-word threshold and generator weights passed for distance 1 through 256')

def classical_calibration(n):
    """Uniform translated classical pair of local dimension 4^n."""
    q=1<<n
    m=q*q
    def sign(x,p):
        z=((x%q)&(p//q))^((x//q)&(p%q))
        return -1 if bin(z).count('1')%2 else 1
    chars=[[sign(x,p) for p in range(m)] for x in range(m)]
    for d in range(m):
        for x in range(m):
            for y in range(m):
                assert sum(chars[x][p]*chars[y][p^d] for p in range(m)) == (m*chars[x][d] if x==y else 0)
    print('classical full-support calibration, dimension',m,'correlations',m**3)

if __name__=='__main__':
    for n in (1,2,3):
        classical_calibration(n)
