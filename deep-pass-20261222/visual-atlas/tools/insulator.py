"""An insulator of free fermions, cut in three: the numbers of Theorems 12 and 13 of GAUSSIAN.md, and the data of the exhibit on papers.html. Needs numpy
(tools/requirements.txt), and about six minutes. Run by hand; tools/check.py tests the result with its own code, without numpy.

The insulator has two orbitals at each place of a square lattice and the bands h(q) = sin qx sx + sin qy sy + (m + cos qx + cos qy) sz. The lower band is filled.
For 0 < |m| < 2 its Chern number is the sign of m, and for |m| > 2 it is 0.

  sheets  an open square with 28 places a side, cut into three equal sectors ('star') or into one half and two quarters ('T'). For each place: its contour
          (Definition 4), its share of the trace of the three products (16 Im tr p_AB p_BC p_CA, a third for each corner of a triangle), the orbital f for which
          the twist is least, and its partner g: T f = s g, T* g = s f with the least singular value s
  curve   the same insulator on a square with periodic edges, cut into one half and two quarters. Nothing happens on an edge there, and the four points where
          three regions meet are alike. GM2 divided by 4, for two sizes: where the two agree, the size does not matter
  least   how small can GM2 be at one meeting point with Chern number 1? By Brown, Douglas and Fillmore the twist of every such insulator is, in some basis of its
          filled orbitals, the same one up to a compact operator. So take one chain of orbitals n = 0, 1, 2, ... with this index: a = the Toeplitz matrix of
          cos^2(3t/4) on |t| < 2 pi/3, b and c the same, turned by thirds. Then change the first R orbitals, in all ways that keep the index, the symmetry of the three parties and the reflection, and go down.
          An AI referee did the same with its own program and without these symmetries, and found the same number. That no insulator has less is not proved"""
import os, sys, time
import numpy as np
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from common import *

OM, LOW = np.exp(2j * np.pi / 3), np.log(2) / 8
SX, SY, SZ = np.array([[0, 1], [1, 0]], complex), np.array([[0, -1j], [1j, 0]]), np.diag([1., -1]).astype(complex)
logdet = lambda M: float(np.linalg.slogdet(M)[1])
whole = lambda v: [int(round(float(x) * 1e6)) for x in v]                    # in millionths


def sheet(L, m):
    """orthonormal filled orbitals of the open square, one in each column"""
    H, at = np.zeros((2 * L * L,) * 2, complex), lambda x, y: 2 * (x * L + y)
    for x in range(L):
        for y in range(L):
            i = at(x, y)
            H[i:i + 2, i:i + 2] += m * SZ
            for dx, dy, s in ((1, 0, SX), (0, 1, SY)):
                if x + dx < L and y + dy < L:
                    j, hop = at(x + dx, y + dy), (SZ - 1j * s) / 2
                    H[j:j + 2, i:i + 2] += hop
                    H[i:i + 2, j:j + 2] += hop.conj().T
    e, U = np.linalg.eigh(H)
    return U[:, e < 0]


def torus(M, m):
    """the projection onto the lower band with periodic edges, by a Fourier sum"""
    q = 2 * np.pi * np.arange(M) / M
    qx, qy = np.meshgrid(q, q, indexing='ij')
    d = np.stack([np.sin(qx), np.sin(qy), m + np.cos(qx) + np.cos(qy)])
    d = d / np.sqrt((d ** 2).sum(0))
    T = sum(np.einsum('xy,ab->xyab', np.fft.ifft2(d[k]), s) for k, s in enumerate((SX, SY, SZ))) * (-.5)
    T[0, 0] += np.eye(2) / 2
    i = (np.arange(M)[:, None] - np.arange(M)[None, :]) % M
    return T[i[:, None, :, None], i[None, :, None, :]].transpose(0, 1, 4, 2, 3, 5).reshape(2 * M * M, 2 * M * M)


def cut(L, kind):
    """the party of each place, and its distance from the centre"""
    c = (L - 1) / 2
    x, y = np.meshgrid(np.arange(L) - c, np.arange(L) - c, indexing='ij')
    s = (((np.degrees(np.arctan2(y, x)) - 90 + 1e-9) % 360) // 120).astype(int) if kind == 'star' else np.where(y > 0, 0, np.where(x < 0, 1, 2))
    return s.ravel(), np.hypot(x, y).ravel()


def blocks(P, s):
    """the matrix N of Theorem 1 (b), and its diagonal blocks"""
    Q, same = np.eye(len(P)) - 2 * P, s[:, None] == s[None, :]
    off = np.where(same, 0, Q)
    S = off @ off / 2
    N = np.where(same, np.eye(len(P)) - S, S)                              # the blocks beside the diagonal are 2 P_XW P_WY
    return N, [np.where(s == k)[0] for k in range(3)]


def value(P, s):
    N, I = blocks(P, s)
    return .5 * (sum(logdet(N[np.ix_(i, i)]) for i in I) - logdet(N))


def contour(P, s):
    N, I = blocks(P, s)
    def diagonal(M):
        e, V = np.linalg.eigh(M)
        return (np.abs(V) ** 2 * np.log(e)).sum(1)
    g = -diagonal(N)
    for i in I:
        g[i] += diagonal(N[np.ix_(i, i)])
    return .5 * g


def triangles(P, s):
    I = [np.where(s == k)[0] for k in range(3)]
    b = [P[np.ix_(I[k], I[(k + 1) % 3])] for k in range(3)]
    t = np.zeros(len(P))
    for k in range(3):
        t[I[k]] = np.einsum('ij,ji->i', b[k] @ b[(k + 1) % 3], b[(k + 2) % 3]).imag * 16 / 3
    return t


def sheets(L, masses):
    out = {}
    for m in masses:
        F = sheet(L, m)
        P, place = F @ F.conj().T, lambda v: v.reshape(-1, 2).sum(1)
        for kind in ('star', 'T'):
            s, r = cut(L, kind)
            s2 = np.repeat(s, 2)
            u, sv, vh = np.linalg.svd(F.conj().T @ ((OM ** s2)[:, None] * F))
            f, g = place(abs(F @ vh[-1].conj()) ** 2), place(abs(F @ u[:, -1]) ** 2)
            gm, tri, mid = place(contour(P, s2)), place(triangles(P, s2)), r <= L / 4
            if f[mid].sum() < g[mid].sum():                                # the one at the meeting point first
                f, g = g, f
            out['%s|%g' % (kind, m)] = dict(
                least=[float('%.3g' % v) for v in sv[::-1][:3]], gm=whole(gm), tri=whole(tri), f=whole(f), g=whole(g),
                sums=dict(all=round(value(P, s2), 9), gm=round(float(gm.sum()), 9), mid=round(float(gm[mid].sum()), 7), tri=round(float(tri[mid].sum()), 7),
                          f=[round(float(f[s == k].sum()), 6) for k in range(3)], g=[round(float(g[s == k].sum()), 6) for k in range(3)], fmid=round(float(f[mid].sum()), 5), gmid=round(float(g[mid].sum()), 5)))
            print(kind, m, 'least singular values', sv[::-1][:2].round(5), 'middle %.5f edge %.5f' % (gm[mid].sum() / LOW, gm[~mid].sum() / LOW), 'triangles %.5f' % (tri[mid].sum() * 1.5 * np.pi), flush=True)
    return dict(side=L, cut={k: ''.join(map(str, cut(L, k)[0])) for k in ('star', 'T')}, maps=out)


def curve(sizes):
    m = [k / 20 for k in range(1, 61) if k != 40]                         # at m = 2 the gap closes
    out = dict(m=m, sizes=list(sizes), T=[[round(value(torus(M, v), np.repeat(cut(M, 'T')[0], 2)) / 4, 8) for v in m] for M in sizes])
    out['small'] = dict(side=8, m=1.65, all=value(torus(8, 1.65), np.repeat(cut(8, 'T')[0], 2)))
    out['best'] = dict(m=1.65, all=[[M, round(value(torus(M, 1.65), np.repeat(cut(M, 'T')[0], 2)), 9)] for M in (16, 24, 32, 40)])
    print('m = 1.65, all four points, in units of (1/8) log 2:', *('%d: %.5f' % (M, v / LOW) for M, v in out['best']['all']), flush=True)
    return out


def entropy(C):
    p = np.clip(np.linalg.eigvalsh(C), 1e-15, 1 - 1e-15)
    return float(-(p * np.log(p) + (1 - p) * np.log(1 - p)).sum())


def markov(M, masses):
    """the Markov gap of each pair of parties on the torus, in units of (1/3) log 2. At least half of one is expected for each meeting point, so two for the four"""
    out = []
    for m in masses:
        P, s = torus(M, m), np.repeat(cut(M, 'T')[0], 2)
        for A, B in ((0, 1), (1, 2), (2, 0)):
            i, n = np.concatenate([np.where(s == A)[0], np.where(s == B)[0]]), int((s == A).sum())
            C = P[np.ix_(i, i)]
            w, U = np.linalg.eigh(C)
            w = np.clip(w, 0, 1)
            R = (U * np.sqrt(w * (1 - w))) @ U.conj().T
            big = np.block([[C[:n, :n], R[:n, :n]], [R[:n, :n], np.eye(n) - C[:n, :n]]])
            out.append(round((entropy(big) - entropy(C[:n, :n]) - entropy(C[n:, n:]) + entropy(C)) / (np.log(2) / 3), 4))
    return dict(side=M, m=list(masses), gaps=out)


# ------------------------------------------------------------------------------------------------ the least value at one meeting point
def chain(N):
    """a, b, c of the chain, and the turn D with b = D^s a D^-s"""
    d = np.arange(N)[:, None] - np.arange(N)[None, :]
    with np.errstate(divide='ignore', invalid='ignore'):
        a = np.where(d == 0, 1 / 3, -9 / (8 * np.pi) * np.sin(2 * np.pi * d / 3) / (d * (d * d - 2.25)))
    return a


def triple(a):
    D = OM ** np.arange(len(a))
    return [a + 0j] + [(D[:, None] ** k) * a * (D.conj()[None, :] ** k) for k in (1, 2)]


def gm(x, slope=False):
    """GM2 of three positive matrices with the sum 1, by Theorem 6, and its derivatives"""
    n, I = len(x[0]), np.eye(len(x[0]))
    D = [2 * v @ v - 2 * v + I for v in x]
    M = sum(np.kron(s, v) for s, v in zip((SX, SY, SZ), x))
    f = .5 * sum(map(logdet, D)) - logdet(M)
    if not slope:
        return f
    R, G = np.linalg.inv(M).reshape(2, n, 2, n), []
    for v, d, s in zip(x, D, (SX, SY, SZ)):
        g, t = np.linalg.solve(d, 2 * v - I), np.einsum('injm,ji->nm', R, s)
        G.append((g + g.conj().T - t - t.conj().T) / 2)
    return f, G


def down(N, R, seconds, seed=None):
    """quasi-Newton steps on V -> U V, where V holds the roots of a, b, c one below the other and U is a unitary matrix on the first R places of the three. The
    three-fold symmetry and the reflection are kept, so that a stays real and b and c are a, turned"""
    a0 = chain(N)
    far = gm(triple(a0)) / 2                                               # the other end of the chain is not touched; both ends are alike at the start
    e, W = np.linalg.eigh(a0)
    root = (W * np.sqrt(np.clip(e, 0, None))) @ W.T
    V = np.vstack(triple(root))
    L = np.concatenate([np.arange(R) + k * N for k in range(3)])
    ph, roll = np.tile(OM ** np.arange(R), 3), np.r_[2 * R:3 * R, 0:2 * R]
    flip = np.r_[0:R, 2 * R:3 * R, R:2 * R]
    turn = lambda g: (ph[:, None] * ph.conj()[None, :]) * g[np.ix_(roll, roll)]
    def sym(g):
        h = turn(g)
        g = (g + h + turn(h)) / 3
        g = (g + g.conj()[np.ix_(flip, flip)]) / 2
        return (g - g.conj().T) / 2
    def fun(V):
        p = [V[k * N:(k + 1) * N] for k in range(3)]
        f, G = gm([v.conj().T @ v for v in p], True)
        X = np.vstack([v @ g for v, g in zip(p, G)]) * 2
        return f - far, sym(X[L] @ V[L].conj().T)
    def step(d, t):
        w, Q = np.linalg.eigh(-1j * d)
        U = V.copy()
        U[L] = (Q * np.exp(1j * t * w)) @ Q.conj().T @ V[L]
        return U
    if seed is not None:
        r = np.random.default_rng(seed)
        V = step(sym(r.normal(size=(3 * R, 3 * R)) + 1j * r.normal(size=(3 * R, 3 * R))) * .8, 1.)
    dot = lambda x, y: np.vdot(x, y).real
    f, g = fun(V)
    start, S, Y, t0, old = f, [], [], time.time(), [f]
    while time.time() - t0 < seconds and dot(g, g) > 1e-20 and (len(old) < 401 or old[-401] - f > 1e-14):
        q, al = g.copy(), []
        for s, y in zip(S[::-1], Y[::-1]):
            z = dot(s, q) / dot(s, y)
            al.append(z)
            q = q - z * y
        if S:
            q = q * (dot(S[-1], Y[-1]) / dot(Y[-1], Y[-1]))
        for s, y, z in zip(S, Y, al[::-1]):
            q = q + s * (z - dot(y, q) / dot(s, y))
        d = sym(-q)
        if dot(g, d) >= 0:
            d, S, Y = -g, [], []
        t = 1. if S else min(1., .2 / np.sqrt(dot(g, g)))
        while True:
            U = step(d, t)
            f1, g1 = fun(U)
            if f1 <= f + 1e-4 * t * dot(g, d) or t < 1e-10:
                break
            t /= 2
        s, y = t * d, g1 - g
        if dot(s, y) > 1e-18:
            S, Y = (S + [s])[-25:], (Y + [y])[-25:]
        V, f, g = U, f1, g1
        old.append(f)
    p = V[:N]
    return f, start, (p.conj().T @ p).real


def least():
    f, start, a = down(36, 10, 110)
    print('least value at one end: %.7f, that is %.5f of (1/8) log 2; before: %.5f' % (f, f / LOW, start / LOW), flush=True)
    tries = []
    for seed in range(12):
        v, s0, _ = down(24, 7, 9, seed)
        tries.append([round(s0 / LOW, 3), round(v / LOW, 5)])
        print('start', tries[-1][0], 'end', tries[-1][1], flush=True)
    x = triple(a)
    u, sv, vh = np.linalg.svd(x[0] + OM * x[1] + OM ** 2 * x[2])           # the twist; the kernel vector of the end that was changed is at the first orbitals
    left, right = u[:, -1], vh[-1].conj()
    near = min(((v, w) for v, w in ((left, x[0] + OM * x[1] + OM ** 2 * x[2]), (right, x[0] + OM ** 2 * x[1] + OM * x[2]))), key=lambda q: (np.arange(len(a)) * abs(q[0]) ** 2).sum())
    half = float((abs(near[1] @ near[0]) ** 2).sum())
    print('least singular values of the twist', sv[::-1][:3].round(6), 'and the square of the length of the other image: %.5f' % half, flush=True)
    return dict(size=len(a), changed=10, value=round(f, 7), start=round(start, 7), half=round(half, 5), tries=tries, rows=[[round(float(v), 9) for v in a[i, :i + 1]] for i in range(len(a))])


if __name__ == '__main__':
    t0 = time.time()
    data = dict(unit=LOW, bound=.5 * np.log(125 / 108), **sheets(28, (1, 1.65, -1, 2.5)), curve=curve((24, 32)), markov=markov(24, (1, 1.2, 1.3, 1.34, 1.4, 1.5, 1.65)), least=least())
    p = write_js('insulator.js', 'insulator', data, 'An insulator cut in three, in numbers.')
    print('%s, %d kB, %.0f s' % (rel(p), os.path.getsize(p) // 1024, time.time() - t0))
