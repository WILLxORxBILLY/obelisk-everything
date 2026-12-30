# run by wholecheck.py: floating test at random pairs
r = np.random.default_rng(int(sys.argv[3]) if len(sys.argv) > 3 else 1); kf = float(k)
def pts(n):
    s0 = 1+r.exponential(1, n)*r.choice([.02, .2, 1, 3], size=n); s = (s0+1)*r.random(n)**r.choice([.4, 1, 3], size=n); q = (s0-1)*r.random(n)**r.choice([.4, 1, 3], size=n); u = r.random(n); s = np.where(u < .35, q, s); q = np.where(u < .15, s0-1, q); s = np.where(u < .15, s0-1, s)
    return np.stack([s0+s, s0-s, -s0-q, -s0+q], 1)
def data(X, U):
    n = len(X); N = np.linalg.norm(X, axis=1); d = X/N[:, None]; w = 2/N; P = (N*N-4)/2; x = 1+X; m1, m2 = x[:, 0]*-x[:, 2], x[:, 1]*-x[:, 3]; Pp = np.maximum(P, 1e-300); th = {'T': 2*m2/Pp, 'H': (m1-m2)/Pp}; th['O'] = 1-th['T']-th['H']
    dg = lambda v: np.einsum('nia,na,nja->nij', U, v.astype(complex), U.conj()); E = d*d-.25; E3 = d*E; E3 = E3-E3.mean(1, keepdims=True)
    return dict(N=N, w=w, P=P, th=th, m1=m1, m2=m2, r=np.sqrt(np.maximum(m1*m2, 0)), tau=(d**3).sum(1), x=dg(x), v={'X': dg(d), 'E': dg(E), 'E3': dg(E3)}, W=w)
def ev(rows, D):  # value of each row function (scalar part)
    o = []
    for kd, l, p in rows:
        z = D['w']**p*np.prod([D['th'][c] for c in l], axis=0) if l else D['w']**p
        o.append(z*(D['tau'] if kd == 'tau' else 1.))
    return np.array(o)
n = 4000; Xa, Xb = pts(n), pts(n); hr = lambda: np.linalg.qr(r.normal(size=(n, 4, 4))+1j*r.normal(size=(n, 4, 4)))[0]
A, B = data(Xa, hr()), data(Xb, hr()); M = A['x']@B['x']; ei = np.linalg.eigvals(M); nn = (A['N']*B['N'])**2; ab = np.abs(ei); LL = ((ab**2).sum(1)-(.25-kf)*ab.sum(1)**2)/nn
tr = lambda Z: np.einsum('nii->n', Z).real; ip = lambda Y, Z: np.einsum('nij,nji->n', Y, Z).real
t = tr(M)/(A['N']*B['N']); M2 = M@M; p2 = tr(M2)/nn; p3 = tr(M2@M)/nn**1.5; c = ip(A['v']['X'], B['v']['X']); s = (1+c)/2
h2, e2, h3, e3 = (t*t+p2)/2, (t*t-p2)/2, (t**3+3*t*p2+2*p3)/6, (t**3-3*t*p2+2*p3)/6; s21 = t*h2-h3
# explicit kernels of the higher blocks
def pol(A1, B1, C1, D1):
    T = ip; Z = lambda P, Q, R, S: np.einsum('nij,njk,nkl,nli->n', P, Q, R, S).real; g = lambda A, B: (tr(A)[:, None, None]*B+tr(B)[:, None, None]*A+A@B+B@A)/2; s0 = lambda A, B: (tr(A)*tr(B)+ip(A, B))/2; tl = lambda G: G-(np.einsum('nii->n', G)/4)[:, None, None]*np.eye(4)
    return (T(A1, C1)*T(B1, D1)+T(A1, D1)*T(B1, C1)+Z(A1, C1, B1, D1)+Z(A1, D1, B1, C1))/4-s0(A1, B1)*s0(C1, D1)/10-ip(tl(g(A1, B1)), tl(g(C1, D1)))/6
va, vb = A['v'], B['v']; k84 = {('XX', 'XX'): pol(va['X'], va['X'], vb['X'], vb['X']), ('XX', 'EX'): pol(va['X'], va['X'], vb['X'], vb['E']), ('EX', 'XX'): pol(va['X'], va['E'], vb['X'], vb['X']), ('EX', 'EX'): pol(va['X'], va['E'], vb['X'], vb['E'])}
val = lambda f, D: {kd: sum(float(cf)*D['w']**p*(D['tau'] if kd == 'tau' else 1) for (q, l, p), cf in f.items() if q == kd) for kd in {q for q, _, _ in f}}
def part(n_, B_):
    o = 0
    for bl, f, g, cf in INV[n_]:
        if bl != B_: continue
        a, b = val(f, A), val(g, B)
        if B_ == '0': o = o+float(cf)*sum(a.values())*sum(b.values())
        elif B_ == '15': o = o+float(cf)*sum(a[x]*b[y]*ip(va[x], vb[y]) for x in a for y in b)
        elif B_ == '84': o = o+float(cf)*sum(a[x]*b[y]*k84[x, y] for x in a for y in b)
    return o
k20 = e2-part('e2', '0')-part('e2', '15'); k300 = h3-sum(part('h3', b) for b in ('0', '15', '84')); k265 = s21-sum(part('s21', b) for b in ('0', '15', '84'))-1.5*A['w']*B['w']*k20
print('float: e3 identity error %.1e' % abs(e3-part('e3', '0')-part('e3', '15')).max())
tot = 0
for bl, (rows, Mx_) in MAT.items():
    G_ = np.array([[float(x) for x in rr] for rr in Mx_]); fa, fb = ev(rows, A), ev(rows, B); knd = [q[0] for q in rows]; ker = {'20': lambda i, j: k20, '300': lambda i, j: k300, '265': lambda i, j: k265, '0': lambda i, j: 1., '15': lambda i, j: ip(va[i], vb[j]), '84': lambda i, j: k84[i, j]}[bl]
    for i in sorted(set(knd)):
        for j in sorted(set(knd)):
            I = [u for u, z_ in enumerate(knd) if z_ == i]; J = [u for u, z_ in enumerate(knd) if z_ == j]; tot = tot+np.einsum('an,ab,bn->n', fa[I], G_[np.ix_(I, J)], fb[J])*ker(i, j)
# the same kernel from the weights with TRUE bounds E_i (not their lower bounds): K_true
K = 0; Kt = {}
for kl, part_, name, i, j, num in C['weights']:
    if part_ == 'R': continue
    Kk, Ll = kl; v = num/den; f = lambda a, b, i, j: A['th'][a]*A['w']**i*B['th'][b]*B['w']**j; W_ = f(Kk, Ll, i, j)*v
    if not (Kk == Ll and i == j): W_ = W_+f(Ll, Kk, j, i)*v
    a_, b_, cM, cQ = map(float, TY[name[:2]]); Et = a_*p2+b_*t*t-(cM*(A['m1']*B['m1']+A['m2']*B['m2'])+cQ*A['r']*B['r'])/nn; K = K+W_*(s if part_ == 's' else 1-s)*Et; Kt[name[:2]] = max(Kt.get(name[:2], -9), (Et-LL).max())
vt_ = float(V)*(A['w']*B['w'])**2/16
print('float: each used bound <= L (largest excess):', {q: '%.1e' % x for q, x in sorted(Kt.items())})
print('float: weighted true bounds <= L, largest excess %.1e' % (K-LL).max()); print('float: blocks + V <= weighted true bounds, largest excess %.1e ; mean gap %.3f of mean L %.3f' % ((tot+vt_-K).max(), (K-tot-vt_).mean(), LL.mean()))
