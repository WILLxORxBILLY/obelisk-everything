"""Rational boundary coordinates for the passive grid. See BOUNDARY.md."""
from math import comb, lcm, prod
import json
from carry import Grid, decompose, np, here
from repair import params
from impulse import wanted
from wedge import slow
from slowbasis import inverse


def height(n):
    # Upper bound for the original maximal minors, in raw density coordinates.
    N = n * (n + 1)
    m = N - 1
    L = lcm(*range(1, 2*n, 2))
    c = comb(2*n, n)
    c //= c & -c
    W = (n+1)*(n+2)*(n-1)//2
    # Chebyshev polynomials for [−12,0]. Use their monic integral recurrence.
    def bits(x):return (x-1).bit_length()
    d1 = (m+3*n*(n+1))*bits(L)+n*(n+1)*bits(c)
    d2 = n*(n+1)*bits(prod(range(1,2*n,2)))
    return 1 + m*bits(4*n*N) + (8*W+4)//5 + min(d1,d2)


def slow_basis(g, a, hot):
    # Normalize by the first two blocks and one curvature coordinate.
    n = g.n
    Z, G, X, sites = slow(n, a+1, True)
    ix = {s:i for i,s in enumerate(sites)}
    embed = np.vstack([np.eye(2*n,dtype='int64'),X])[[ix[s] for s in g.host.sites]]
    m = 2**(a+1)
    A = np.vstack([Z, (Z@G%m)[:-1], Z[hot:hot+1]@G%m@G%m]) % m
    B = np.eye(2*n,dtype='int64')
    den = 1<<a
    cost = 0
    # Row and column Smith steps. Keep inputs with one common denominator.
    for j in range(2*n):
        R = A[j:,j:]
        f = R & -R
        f[f==0] = m
        u,v = np.unravel_index(f.argmin(), f.shape)
        e = int(f[u,v])
        assert e<=den
        cost += e.bit_length()-1
        for M in (A,B):
            M[:,[j,v+j]] = M[:,[v+j,j]]
        A[[j,u+j]] = A[[u+j,j]]
        # Row operations need not be recorded since the output is re-read below.
        A[j] = A[j]*pow(int(A[j,j]//e),-1,m)%m
        A[j+1:] = (A[j+1:]-(A[j+1:,j:j+1]//e)*A[j])%m
        b = A[j:j+1,j+1:]//e
        B[:,j+1:] = (B[:,j+1:]-B[:,j:j+1]*b)%m
        A[j,j+1:] = 0
        B[:,j] = B[:,j]*(den//e)%m
    lift = embed@B % m
    T = g.trace(lift)
    assert not np.any(T%den)
    T = T//den%2
    b = inverse(np.vstack([T[0],T[1,:-1],T[2,hot:hot+1]]),2)
    assert not np.any(T[3:])
    target = np.zeros((n,2*n),dtype='int64')
    target[:,-1] = wanted(n)
    assert np.array_equal(T[2]@b%2,target)
    return lift@b%m, cost


def select(g, L):
    # Choose actual omitted bins in time order, in batches.
    n = g.n
    eta = L.shape[0]
    block = np.vstack([np.eye(n-1,dtype='int64'),np.ones((1,n-1),dtype='int64')])
    P = np.zeros((eta,0),dtype='int64')
    omit = []
    for t in range(n):
        if len(omit)==eta:break
        y = np.zeros((n,n,n-1),dtype='int64')
        y[t] = block
        candidates = L@g.repair(y)[1]%2
        if not t:
            candidates[:,np.flatnonzero(wanted(n))[0]] = 0
        M = np.hstack([P,candidates])
        j = np.flatnonzero(decompose(M)[0].any(axis=1))
        omit.extend((t+2,int(k-len(P.T))) for k in j[len(P.T):])
        P = M[:,j]
    assert len(omit)==eta
    return omit


def setup(n):
    assert n>=9 and n%2
    b = max(1, ((n-1)&-(n-1)).bit_length()-2)
    a = 6+b+n.bit_length()-1
    assert 4*n*(1<<(a+3))**2<2**62
    den = 1<<a
    g = Grid(n,a+1)
    stop = params(n)['fast']+3
    hot = int(np.flatnonzero(wanted(n))[0])
    slowcols,cost = slow_basis(g,a,hot)
    # Y C^j X=0 mod 4 at every fast order. Kill the slow part by C^3.
    x = g.E
    y = g.trace(x)[2:]
    assert not np.any(y%2)
    r,e = g.repair(y//2%2)
    assert not e.any()
    x = x+2*r
    for _ in range(3): x = g.C@x%g.mod
    X = x*(den//4)%g.mod
    y = g.trace(X)
    assert not np.any(y%den)
    Y = y[2:]//den%2
    A = g.repair(Y)[1]
    _,K,L = decompose(A)
    eta = L.shape[0]
    omit = select(g,L)
    if any(t!=2 for t,_ in omit):
        stop = params(n)['fast']+n+2
    Z = np.zeros((n+2,n,eta),dtype='int64')
    for i,(t,j) in enumerate(omit):
        Z[t,j,i] = 1
        Z[t,-1,i] = -1
    M = np.hstack([A,g.repair(Z[2:]%2)[1]])
    J,ker,check = decompose(M)
    assert not check.size and not np.any(ker[g.defect:])
    assert ker.shape[1]==eta
    W = np.zeros((n,n,1),dtype='int64')
    W[0,:,0] = wanted(n)

    def early(y,free=None):
        # Full vector of supplied early bits. Entries at omitted bins arbitrary.
        T = y[2:].copy()
        if free is not None:T ^= W@free[-1:]
        j = J@g.repair(T)[1]%2
        if free is not None:j ^= ker@free[:-1]%2
        T ^= (Y@j[:g.defect]+Z[2:]@j[g.defect:])%2
        u,err = g.repair(T)
        assert not err.any()
        x = (X@j[:g.defect]+den*u)%g.mod
        o = g.Y@x%g.mod//den
        v = g.Y@(g.C@x%g.mod)%g.mod//den
        z = np.vstack([o^y[0],(v^y[1])[:-1]])
        x = x+slowcols[:,:-1]@z
        if free is not None:x += slowcols[:,-1:]@free[-1:]
        return x%g.mod

    def later(x):
        for _ in range(n+2):x = g.C@x%g.mod
        out = []
        for t in range(n+2,stop+1):
            out.append((g.Y@x%g.mod//den)[:-1])
            x = g.C@x%g.mod
        return np.vstack(out)

    U = early(np.zeros((n+2,n,eta+1),dtype='int64'),np.eye(eta+1,dtype='int64'))
    F = later(U)
    sel = np.flatnonzero(decompose(F.T)[0].any(axis=1))
    assert len(sel)==eta+1
    late = [(int(k//(n-1))+n+2,int(k%(n-1))) for k in sel]
    # Keep the first eta columns fast at the first digit.
    flag = F[sel]
    T = inverse(flag,2)
    def repair(y,z):
        u = early(y)
        return (u+U@(T@(later(u)[sel]^z)%2))%g.mod
    return g, den, cost+2*g.defect, omit, late, flag, repair


def transport(g,mod):
    # No stack construction. An arbitrary-width modular evaluation of host links.
    if mod.bit_length()<=31:
        rows,cols,vals = [],[],[]
        pos = {u:i for i,u in enumerate(g.host.sites)}
        for (u,v),f in g.host.links.items():
            for x,y in ((u,v),(v,u)):
                c = f/g.host.vol[x]
                a = c.numerator*pow(c.denominator,-1,mod)%mod
                i,j = pos[x],pos[y]
                rows.extend((i,i))
                cols.extend((j,i))
                vals.extend((a,-a))
        from scipy.sparse import csr_matrix
        C = csr_matrix((np.array(vals,dtype='int64'),(rows,cols)),shape=(g.N,g.N))
        C.data %= mod
        return lambda x:C@x%mod, lambda x:g.Y@x%mod
    pos = {u:i for i,u in enumerate(g.host.sites)}
    edges = []
    for (u,v),f in g.host.links.items():
        for x,y in ((u,v),(v,u)):
            c = f/g.host.vol[x]
            a = c.numerator*pow(c.denominator,-1,mod)%mod
            edges.append((pos[x],pos[y],a))
    i,j,r = zip(*edges)
    r = np.array(r,dtype=object)[:,None]
    i,j = list(i),list(j)
    def step(x):
        z = np.zeros_like(x)
        np.add.at(z,i,r*(x[j]-x[i]))
        return z%mod
    y,t = g.Y.nonzero()
    v = np.array(g.Y[y,t]).reshape(-1,1).astype(object)
    def read(x):
        z = np.zeros((g.n,x.shape[1]),dtype=object)
        np.add.at(z,y,v*x[t])
        return z%mod
    return step,read


def valuations(A,q):
    B = A.astype(object)%(1<<q)
    out = []
    while B.size and B.any():
        i,j = min(zip(*B.nonzero()),key=lambda ij:int(B[ij])&-int(B[ij]))
        B[[0,i]] = B[[i,0]]
        B[:,[0,j]] = B[:,[j,0]]
        v = int(B[0,0])
        d = v & -v
        out.append(d.bit_length()-1)
        B = (B[1:,1:]-B[1:,:1]//d*pow(v//d,-1,1<<q)*B[:1,1:])%(1<<q)
    return out


def compute(n,q=8,save=False):
    assert q>=1
    g,den,cost,omit,late,flag,repair = setup(n)
    eta = len(omit)
    mod = den<<(q+1)
    dtype = 'int64' if mod.bit_length()<=31 else object
    assert g.N<2**28
    step,read = transport(g,mod)
    def record(x):
        a = x
        y = []
        for j in range(late[-1][0]+1):
            z = read(a)
            assert not np.any(z%den)
            y.append(z//den)
            a = step(a)
        return np.array(y)
    def restrict(y):
        b = np.vstack([y[t,j] for t,j in late])
        e = y[:n+2].copy()
        for t,j in omit:
            e[t,-1] += e[t,j]
            e[t,j] = 0
        return e,b
    x = np.zeros((g.N,eta+1),dtype=dtype)
    I = np.eye(eta+1,dtype='int64')
    # Lift the late unit data. All early coordinates except omit are zero.
    target = np.zeros((late[-1][0]+1,n,eta+1),dtype=dtype)
    for j,(t,k) in enumerate(late):
        target[t,k,j] = 1
        target[t,-1,j] = -1
    err = target.copy()
    for b in range(q+1):
        y,z = restrict(err)
        assert not np.any(y%(1<<b)) and not np.any(z%(1<<b))
        u = repair((y//(1<<b)%2).astype('int64'),(z//(1<<b)%2).astype('int64'))
        x = (x+u.astype(dtype)*(1<<b))%mod
        err = target-record(x)
    y,z = restrict(err)
    assert not np.any(y%(2<<q)) and not np.any(z%(2<<q))
    R = np.array([-err[t,j] for t,j in omit],dtype=dtype).reshape(eta,eta+1)
    S = R@flag
    assert not np.any(S[:,:eta]%2)
    S[:,:eta] //= 2
    S = S%(1<<q)
    h = height(n)
    out = dict(n=n,eta=eta,denominator=den,history_index_bits=cost,omit=omit,late=late,
               flag=flag.tolist(),bits=q,S=S.tolist(),smith=valuations(S,q),
               R=R.tolist(),raw_smith=valuations(R,q+1),height_bits=h,
               decision_bits=h-cost-eta+den.bit_length())
    if save:return out,x,g
    return out


if __name__=='__main__':
    known = {r['n']:r for r in json.loads((here/'residual.json').read_text())}
    results = []
    for n in (9,15,25,27,33,35,39,49,57,75,77,85,87,91,93,95,99,111,115,117,119,123,129):
        ans = compute(n, 80 if n==15 else 8)
        print(n,ans['omit'],ans['late'],ans['S'],ans['smith'],flush=True)
        if n in known:assert ans['smith']==known[n].get('smith',[])
        assert len(ans['smith'])==ans['eta']
        results.append(ans)
    (here/'boundary_records.json').write_text(json.dumps(results,indent=1)+'\n')
