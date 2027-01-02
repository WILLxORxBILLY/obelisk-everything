"""Single proof fixture for FOLD. No rank sweeps."""
from carry import Grid, paths, solve, np, json, here
from sympy import symbols, Poly


def polynomial(n):
    # Coefficient array of (2) before synthetic division by T+X.
    t = symbols('t')
    K, m = n-1, n//2
    def poly(f):
        return Poly(f, t, modulus=2)
    U = [poly(0), poly(1)]
    for i in range(n+1):
        U.append(U[-1]*poly(t)+U[-2])
    Q = [u+v for u,v in zip(U,U[1:])]
    def coeff(f,r):
        return np.array([int(f.nth(i)) for i in range(r)]) % 2
    def mul(x,y):
        return np.convolve(x,y)[:m] % 2
    def inv(f):
        return coeff(f.invert(poly(t**m)),m)
    E = np.zeros((n,m),dtype='int64')
    for k in range(n):
        l = K-k
        h = (U[k+1]*U[l]+poly(t**(K-1)))*poly(t+1)
        p = Q[k]*Q[l]
        x = inv(Q[l-1] if l else U[1])
        E += np.outer(coeff(h,n),x)
        E += np.outer(coeff(p,n),mul(x,mul(inv(p),coeff(h,m))))
    E[K,0] += 1
    E %= 2
    B = E[1:].copy()
    for i in reversed(range(K-1)):
        B[i,1:] ^= B[i+1,:-1]
    assert np.array_equal(E[0,1:],B[0,:-1]) and not E[0,0]
    for j,row in enumerate(B.T):
        if j:
            assert np.flatnonzero(row)[0] == n-2-2*j
        else:
            assert not row.any()
    return B.T


def mismatch(g,y):
    # Eliminate the prescribed sums with all common offsets fixed at zero.
    n = g.n
    f = y[:-1].copy()
    f[:,1:] ^= np.cumsum(np.cumsum(y[1:,:-1],axis=1),axis=1)%2
    b = y[0]^f[0]
    for i in range(n):
        b ^= g.depth(i,g.inv[i]@f[:,i]%2)
    D = paths(n+1,n)
    D[-1,-1] = 1
    u = np.eye(n,dtype='int64')[:,0]
    A = []
    for i in range(n):
        A.append(u)
        u = D@u%2
    return (solve(np.array(A).T)@b%2)[1:n//2+1]


def fixture():
    n = 16
    m, K = n//2, n-1
    a = n.bit_length()-1
    g = Grid(n,a+2)
    v = g.C@(g.C@g.E)%2
    moments = []
    for j in range(K):
        sums = v[g.rows].sum(axis=1)%2
        assert (sums == sums[0]).all()
        moments.append(sums[0])
        v = g.C@v%2
    c = np.array(moments)
    P = solve(c[::2])
    c = c@P%2
    B = polynomial(n)
    delta = B@c%2
    wrong = B.copy()
    # Drop the T^K term, keeping the quotient in synthetic division.
    for j in range(m):
        wrong[j,K-1-j] ^= 1
    assert (wrong@c%2)[0,-1] and not delta[0].any()
    assert np.array_equal(np.triu(delta[1:,:-1][:,::-1]),np.eye(m-1))

    # Independent evaluation from v6 conductances, volumes and pooled halves.
    sites = g.host.sites
    pos = {u:i for i,u in enumerate(sites)}
    def tick(z):
        y = np.zeros_like(z)
        for (u,v),f in g.host.links.items():
            for l,r in ((u,v),(v,u)):
                d = f/g.host.vol[l]
                rate = d.numerator*pow(d.denominator,-1,g.mod)%g.mod
                y[pos[l]] += rate*(z[pos[r]]-z[pos[l]])
        return y%g.mod
    def read(z):
        y = np.zeros((n,m),dtype='int64')
        for site,i in pos.items():
            for j in site[1:]:
                y[j] += int(4*n*g.host.vol[site])*z[i]
        assert not (y%2).any()
        return y//2%g.mod

    # C^(2a+4) kills the integral slow projection at this precision.
    # Invert the shift in residue so the high record still starts at c.
    def back(x):
        for row,J in zip(g.rows,g.back):
            for _ in range(a+2):
                x[row] = J@x[row]%2
        return x
    x = back(g.E@P%2)
    for bit in range(1,a+2):
        z = x
        for _ in range(2*a+4):
            z = tick(z)
        state = z
        z = tick(tick(z))
        y = []
        for _ in range(n):
            y.append(read(z))
            z = tick(z)
        y = np.array(y)
        assert not (y%2**bit).any()
        r,bad = g.repair(y>>bit&1)
        if bit<=a:
            assert not bad.any()
            x = (x+(back(r)<<bit))%g.mod
    direct = mismatch(g,y>>bit&1)
    assert np.array_equal(delta,direct)
    # Rational last column from WINDOW. Compute Q_i(C) by its recurrence.
    mod = g.mod
    g.mod = 128
    origin = np.zeros((g.N,m),dtype='int64')
    origin[pos['E',0,0],0] = 1
    for _ in range(7):
        for i in range(1,n):
            p,q = origin,(tick(origin)+origin)%g.mod
            for j in range(1,i):
                p,q = q,(tick(q)+p)%g.mod
            origin = q
    z = tick(tick(origin))
    impulse = []
    for _ in range(n):
        impulse.append(read(z))
        z = tick(z)
    impulse = np.array(impulse)
    assert not (impulse%64).any() and not impulse[1:].any()
    last = mismatch(g,impulse//64)[:,0]
    assert last[0] == 1
    solve(np.column_stack((delta[:,:-1],last)))
    g.mod = mod
    data = dict(last_column_mod128=origin[:,0].tolist(),
                curvature_mod128=impulse[0,:,0].tolist(),last_test=last.tolist(),n=n,modulus=g.mod,c=c.tolist(),polynomial=B.tolist(),
                residual=delta.tolist(),without_wall=(wrong@c%2).tolist(),
                input_density=state.tolist(),sites=sites)
    (here/'fold_data.json').write_text(json.dumps(data,indent=1)+'\n')
    cases = np.arange(16)
    basis = np.zeros((m,len(cases)),dtype='int64')
    basis[-5:-1] = cases >> np.arange(4)[:,None]&1
    obs = delta@basis%2
    def line(name,x):
        return 'read '+name+' = '+json.dumps(x.tolist(),separators=(',',':'))
    src = ['model Reflection { case ['+','.join('u'+str(i) for i in cases)+'] }',
           line('identity',cases),line('before',obs[0])]
    for i in range(1,5):
        src.append(line('fold'+str(i),obs[i]))
    names = ['before']
    for i in range(1,5):
        name = 'fold'+str(i)
        src.append('refute covers(['+','.join(names)+'],'+name+')')
        names.append(name)
    src.append('prove covers(['+','.join(names)+'],identity)')
    # Two independent fast directions, the highest even moment, and the
    # slow column. First test sees only the slow bit.
    bits = cases >> np.arange(4)[:,None]&1
    mix = np.column_stack((delta[:,[6,5,7]],last))@bits%2
    for j in range(m):
        src.append(line('mix'+str(j),mix[j]))
    src.append(line('slow',bits[-1]))
    src.append('prove covers([mix0],slow)')
    src.append('refute covers([mix0,mix1,mix2],identity)')
    src.append('prove covers([mix0,mix1,mix2,mix7],identity)')
    (here/'fold.obl').write_text('\n'.join(src)+'\n')
    print('Host and formula match entrywise at modulus',g.mod)
    print(delta)


if __name__ == '__main__':
    fixture()
