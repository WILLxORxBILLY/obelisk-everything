"""Independent attack, written from the definitions. No code taken from the files under test.
An item is a derivation tree: a start item, or (actor, target). Its word is an exact integer/Gaussian-integer matrix.
'Other' is read off the matrices: MN = -NM and MN != 0. Silent: MN = NM."""
import numpy as np, itertools, random
from collections import Counter
rnd = random.Random(20261226)
I2 = np.eye(2, dtype=complex); X = np.array([[0,1],[1,0]], complex); Z = np.diag([1,-1]).astype(complex); Y = 1j*X@Z
key = lambda M: tuple((int(round(v.real)), int(round(v.imag))) for v in M.flatten())
def kron(ms):
    out = np.eye(1, dtype=complex)
    for m in ms: out = np.kron(out, m)
    return out
def rule(name, r):
    """the 4^r words (matrices) of a sign rule"""
    one = dict(real=[I2, X, Z, X@Z], quat=[I2, 1j*X, 1j*Z, (1j*X)@(1j*Z)])
    if name in one: return [kron(c) for c in itertools.product(one[name], repeat=r)]
    P = [I2, X, Y, Z]                                     # 'ilift': i times every nonidentity Pauli word
    return [(1 if all(k == 0 for k in c) else 1j)*kron([P[k] for k in c]) for c in itertools.product(range(4), repeat=r)]
_o = {}; _p = {}; MAT = {}
def reg(M): k = key(M); MAT.setdefault(k, M); return k
def other(a, b):
    if (a, b) not in _o:
        p, q = MAT[a]@MAT[b], MAT[b]@MAT[a]
        if np.array_equal(p, q): _o[a, b] = False
        else: assert np.array_equal(p, -q); _o[a, b] = True
    return _o[a, b]
def mul(a, b):
    if (a, b) not in _p: _p[a, b] = reg(MAT[a]@MAT[b])
    return _p[a, b]
# ---------- run A: explicit trees; every ordered positive pair of items performed ONCE EVER, results added to the world
def tree_world(start, rounds):
    world = [dict(w=w, anc=[n], last=n, first=n, depth=0, leaves=1) for n, w in enumerate(start)]; done = set(); hist = [len(world)]
    for r in range(rounds):
        N = len(world)
        for i in range(N):
            for j in range(N):
                if (i, j) in done or not other(world[i]['w'], world[j]['w']): continue
                done.add((i, j)); a, b = world[i], world[j]
                world.append(dict(w=mul(a['w'], b['w']), anc=sorted(set(a['anc']) | set(b['anc'])), last=b['last'], first=a['first'],
                                  depth=1+max(a['depth'], b['depth']), leaves=a['leaves']+b['leaves']))
        hist.append(len(world))
    return world, hist
# ---------- run B: counts; round n+1 = start + traces of round n (as in Motion.lean)
def count_run(start, rounds, keep='target', law=None):
    cur = Counter(start); out = [cur]
    for _ in range(rounds):
        new = Counter(start)
        for (p, a), k in cur.items():
            for (q, b), l in cur.items():
                if other(p, q): new[mul(p, q), b if keep == 'target' else a] += k*l
        cur = new; out.append(cur)
    return out
Zr = lambda k: np.zeros_like(MAT[k])
def total(items):                                        # exact: opposite words are cancelled in Python integers BEFORE any matrix is added
    d = {}
    for w, k in items:
        n = tuple((-a, -b) for a, b in w)
        if n in d: d[n] -= k
        else: d[w] = d.get(w, 0) + k
    s = np.zeros_like(MAT[next(iter(MAT))]) if not d else 0
    for w, k in d.items():
        assert abs(k) < 2**45; s = s + k*MAT[w]
    return s
eq = lambda a, b: np.array_equal(np.asarray(a), np.asarray(b)) if np.ndim(a) or np.ndim(b) else a == b
half = lambda S, D: (S@D - D@S)/2
if __name__ == '__main__':
    print('1. Is "start + traces of all pairs of the round" the same thing as "each positive pair performed once ever"?')
    ok = True
    for nm in ('real', 'quat'):
        for tr in range(12):
            W = [reg(s*m) for m in rule(nm, 1) for s in (1, -1)]
            st = [rnd.choice(W) for _ in range(rnd.randint(2, 3))]
            world, h = tree_world(st, 3); B = count_run([(w, n) for n, w in enumerate(st)], 3)
            for d in range(4):
                A = Counter((x['w'], x['last']) for x in world if x['depth'] <= d)
                ok &= A == B[d]
    print('   same items, same descent, rounds 0..3, 24 random starts:', ok, '| round number = derivation depth')
    print('2. M1, M2, U1 on random starts with neutral items, copies, opposites; random parts made of several start items')
    for nm, r, tr, rd in (('real',1,150,5),('quat',1,150,5),('real',2,60,4),('quat',2,60,4),('ilift',2,60,4),('real',3,15,3),('quat',3,15,3),('ilift',3,15,3)):
        W = [reg(s*m) for m in rule(nm, r) for s in (1, -1)]; m1 = m2 = True; mv = rev = same = dead = perp = 0
        for _ in range(tr):
            st = [(rnd.choice(W), n) for n in range(rnd.randint(1, 6))]
            if rnd.random() < .5: st += [(st[0][0], len(st))]                       # a copy
            if rnd.random() < .5: st += [(reg(-MAT[st[0][0]]), len(st))]            # an opposite
            part = {n for _, n in st if rnd.random() < .5}; R = count_run(st, rd)
            S = [total((w, k) for (w, a), k in x.items()) for x in R]; T = [total((w, k) for (w, a), k in x.items() if a in part) if any(a in part for (w,a) in x) else np.zeros_like(MAT[W[0]]) for x in R]
            m1 &= all(eq(s, S[0]) for s in S); D = [T[i+1]-T[i] for i in range(rd)]
            m2 &= all(eq(D[i+1], half(S[0], D[i])) for i in range(rd-1)) and eq(D[0], half(S[0], T[0]))
            if np.any(D[0]):
                mv += 1; ip = np.trace(D[0].conj().T@D[2]).real; perp += abs(np.trace(D[0].conj().T@D[1])) < 1e-9
                n0, n2 = np.linalg.norm(D[0]), np.linalg.norm(D[2])
                if n2 == 0: dead += 1
                elif abs(ip + n0*n2) < 1e-9*n0*n2: rev += 1
                elif abs(ip - n0*n2) < 1e-9*n0*n2: same += 1
        print(f'   {nm:5s} {r} pair(s): total kept {m1} | new = half commutator with S {m2} | moving parts {mv}: exactly reversed after two rounds {rev}, exactly repeated {same}, dead {dead}, neither {mv-rev-same-dead} | right angle to the round before {perp}')
