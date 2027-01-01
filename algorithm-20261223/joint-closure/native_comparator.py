"""Native replay of the literal comparator question (my code, Jan 1 2027). Usage: python3 -I native_comparator.py [--write]
(--write saves the .obl fixtures and the JSON; without it they are compared with the saved copies).
Writes .obl fixtures into native/ and runs them through checks/obl_eval2.py (my evaluator of the DICTIONARY.md words).
The .obl text computes the F18 endpoints with `turn`, the comparisons with `compare`, and the phase register with
`other`/`change`. Columns that are *supplied* (not computed natively) are named so: the issue record (the public command
list) and the exact literal/signed reference classes from clifford.py. Every native column is checked against the exact
arithmetic, and every judgment is stated in both polarities where a polarity is meaningful."""
import sys; sys.dont_write_bytecode = True
import os, itertools, math, json
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE); sys.path.insert(0, os.path.join(HERE, '..', 'checks'))
import numpy as np
import clifford as c
import obl_eval2 as ev
NAT = os.path.join(HERE, 'native'); os.makedirs(NAT, exist_ok=True)
ok_all = True; summary = {}
def report(name, cond, extra=""):
    global ok_all
    ok_all &= bool(cond); print(f"{'PASS' if cond else 'FAIL'}  {name}{(': ' + extra) if extra else ''}")
WRITE = '--write' in sys.argv
def run(fname, text):
    path = os.path.join(NAT, fname)
    if WRITE: open(path, 'w').write(text)
    else: report(f"{fname} in native/ is exactly the generated program", os.path.exists(path) and open(path).read() == text)
    p = ev.Prog(text); res = p.run()
    held = sum(1 for r in res if r[2] is True); bad = [r for r in res if r[2] is not True]
    return p, res, held, bad
def col(xs): return '[' + ','.join(str(int(x)) for x in xs) + ']'
def lit_key(A, d):
    A = np.array(A); e = d
    while e >= 2 and np.all(A % 2 == 0): A = A // 2; e -= 2
    return (e, tuple(int(x) for x in A))
def proj(k):
    e, A = k; fz = next(x for x in A if x); s = 1 if fz > 0 else -1
    return (e, tuple(s * x for x in A))

# ================= 1. Discriminator.obl: 16 cross patterns side by side =================
pats = list(itertools.product((0, 1), repeat=4))
ports = [f"{v}_{k}" for k in range(1, 17) for v in "xyzw"]
n = len(ports); D = [[0] * n for _ in range(n)]
for k, M in enumerate(pats):
    b = 4 * k; D[b][b + 1] = D[b + 1][b] = 1; D[b + 2][b + 3] = D[b + 3][b + 2] = 1
    for (i, j), v in zip([(0, 2), (0, 3), (1, 2), (1, 3)], M): D[b + i][b + j] = D[b + j][b + i] = v
cls = []
for M in pats:   # exact class from the twisted algebra, as in cover_replay.py
    om = [[0] * 4 for _ in range(4)]; om[0][1] = om[1][0] = om[2][3] = om[3][2] = 1
    for (i, j), v in zip([(0, 2), (0, 3), (1, 2), (1, 3)], M): om[i][j] = om[j][i] = v
    ch = c.Chart(4, om); U = ch.mono(1) + ch.mono(2); V = ch.mono(4) + ch.mono(8)
    UV, VU = ch.mul(U, V), ch.mul(V, U)
    cls.append(0 if np.array_equal(UV, VU) else 1 if np.array_equal(UV, -VU) else 2)
scal = [int(x < 2) for x in cls]
L = ["# Discriminator.obl - new code (Jan 1 2027), not a historical record. Sixteen copies of two contacts x-y and z-w,",
     "# one copy per cross pattern M = (xz, xw, yz, yw). The comparison table is block diagonal, so copies never interact.",
     "model Discriminator {", "  port [" + ", ".join(ports) + "]", "  compare = " + json.dumps(D).replace(' ', ''), "}"]
for k in range(1, 17):
    L += [f"ab_{k} = other(x_{k},y_{k})", f"cd_{k} = other(z_{k},w_{k})"]
for v in "xyab":
    nm = {'x': 'x', 'y': 'y', 'a': 'ab', 'b': 'ab'}[v]
for nm, base in [("XALL", "x"), ("YALL", "y"), ("ABALL", "ab")]:
    L.append(f"{nm}_1 = {base}_1")
    for k in range(2, 17): L.append(f"{nm}_{k} = other({nm}_{k-1},{base}_{k})")
L += ["case zs = [" + ",".join(f"z_{k}" for k in range(1, 17)) + "]",
      "case ws = [" + ",".join(f"w_{k}" for k in range(1, 17)) + "]",
      "case cds = [" + ",".join(f"cd_{k}" for k in range(1, 17)) + "]",
      "read pair = compare(ABALL_16, cds)      # native: the two contact actors compared",
      "read xz = compare(XALL_16, zs)", "read xw = compare(XALL_16, ws)", "read yz = compare(YALL_16, zs)", "read yw = compare(YALL_16, ws)",
      "read cls = " + col(cls) + "      # supplied: exact class 0 commute, 1 anticommute, 2 noncommuting (cover_replay.py)",
      "read scalar = " + col(scal) + "   # supplied: UV is a scalar multiple of VU",
      "prove covers([xz,xw,yz,yw], cls)", "refute covers(pair, cls)", "refute covers(pair, scalar)",
      "refute covers([xz,xw,yz], cls)", "refute covers([xz,xw,yw], cls)", "refute covers([xz,yz,yw], cls)", "refute covers([xw,yz,yw], cls)",
      "prove force(pair, 1, cls, 2)", "refute force(pair, 1, cls, \"free\")",
      "prove force(pair, 0, cls, \"free\")", "refute force(pair, 0, cls, 2)",
      "prove derive([xz,xw,yz,yw], scalar)",
      "prove build([xz,xw,yz,yw], [scalar], 2)", "refute build([xz,xw,yz,yw], [scalar], 1)"]
p, res, held, bad = run("Discriminator.obl", "\n".join(L) + "\n")
nat_ok = (p.env['pair'][1] == [sum(M) % 2 for M in pats] and
          [p.env[k][1] for k in ('xz', 'xw', 'yz', 'yw')] == [[M[t] for M in pats] for t in range(4)])
report("Discriminator.obl: native compare of the two contact actors returns the parity of M; the four parent comparisons return M itself",
       nat_ok)
report("Discriminator.obl: the four parent comparisons determine the class, the actor comparison does not, no three parent comparisons do; odd native parity forces noncommuting, native silence (0) leaves it free; 'UV scalar multiple of VU' costs exactly 2 change operations",
       not bad and held == len(res), f"{held} of {len(res)} judgments hold")
summary['Discriminator.obl'] = (held, len(res))

# ================= 2. ComparatorL.obl: two disjoint contacts in the all-anticommuting chart =================
ch4 = c.Chart(4)
ua, ub = c.lift_vec(ch4, 0, 1, 1, 1), c.lift_vec(ch4, 2, 3, 1, 1)
ALLPOS = "[[0,1,1,1],[1,0,1,1],[1,1,0,1],[1,1,1,0]]"
def word_lit(w, lifts):
    A = ch4.mono(0)
    for l in w: A = ch4.mul(A, lifts[l])
    return lit_key(A, len(w))
def nf_phase(w):
    """z in (-1)^z u_a^x1 u_b^x2 for word w over {1: a, 0: b}; both keys are canonical, so compare exactly"""
    e, A = word_lit(w, {1: ua, 0: ub})
    e2, B = word_lit([1] * (sum(w) % 2) + [0] * ((len(w) - sum(w)) % 2), {1: ua, 0: ub})
    if (e, A) == (e2, B): return 0
    if (e, A) == (e2, tuple(-x for x in B)): return 1
    raise AssertionError((w, e, e2))
for Lw in range(2, 6):
    words = list(itertools.product((1, 0), repeat=Lw))
    lit = [nf_phase(w) for w in words]
    formula_ok = all(z == sum((1 - w[s]) * w[t] for t in range(Lw) for s in range(t)) % 2 for w, z in zip(words, lit))
    rev = [nf_phase(w[::-1]) for w in words]
    flip_ok = all((a ^ b) == (sum(w) * (Lw - sum(w))) % 2 for w, a, b in zip(words, lit, rev))
    T = [f"# Comparator{Lw}.obl - new code. Cases: all {2**Lw} issued words of length {Lw} over two disjoint contacts a = g1-g2, b = g3-g4",
         "# in the all-anticommuting four-mark chart. The record c_t (1 = a issued at slot t) is the public command list: supplied.",
         "model AllPositive {", "  port [g1,g2,g3,g4]", f"  compare = {ALLPOS}", "}",
         "a = other(g1,g2)", "b = other(g3,g4)", "case bs = [b]", "read ab = compare(a, bs)   # native comparison of the two actors",
         "prove force(ab, 0, ab, 0)", "refute force(ab, 1, ab, 1)"]
    name = lambda t: 'a' if t else 'b'
    for k, w in enumerate(words):
        for i in range(1, 5):
            e = f"g{i}"
            for l in w: e = f"turn({name(l)},{e})"
            T.append(f"p_{k}_{i} = {e}")
            e2 = f"g{i}"
            for l in w[::-1]: e2 = f"turn({name(l)},{e2})"
            T.append(f"q_{k}_{i} = {e2}")
            e3 = f"p_{k}_{i}"
            for l in w[::-1]: e3 = f"turn({name(l)},{e3})"
            T.append(f"h_{k}_{i} = {e3}")
    for i in range(1, 5):
        for pre in "pqh":
            T.append(f"case {pre}img{i} = [" + ",".join(f"{pre}_{k}_{i}" for k in range(len(words))) + "]")
        for j in range(1, 5):
            T += [f"read e_{i}_{j} = compare(g{j}, pimg{i})", f"read r_{i}_{j} = compare(g{j}, qimg{i})", f"read back_{i}_{j} = compare(g{j}, himg{i})"]
    E = "[" + ",".join(f"e_{i}_{j}" for i in range(1, 5) for j in range(1, 5)) + "]"
    R = "[" + ",".join(f"r_{i}_{j}" for i in range(1, 5) for j in range(1, 5)) + "]"
    C = "[" + ",".join(f"c_{t}" for t in range(1, Lw + 1)) + "]"
    T.append("read one = " + col([1] * len(words)))
    for t in range(1, Lw + 1): T.append(f"read c_{t} = " + col([w[t - 1] for w in words]) + "   # supplied: issue record")
    for t in range(1, Lw + 1): T.append(f"read n_{t} = other(c_{t}, one)")
    T.append("read s_1 = n_1")       # running count of b issued so far, mod 2
    T.append("read z_2 = change(s_1, c_2)")
    for t in range(2, Lw):
        T.append(f"read s_{t} = other(s_{t-1}, n_{t})"); T.append(f"read z_{t+1} = other(z_{t}, change(s_{t}, c_{t+1}))")
    T += ["read lit = " + col(lit) + "   # supplied: exact literal phase z in (-1)^z u_a^x1 u_b^x2 (clifford.py)",
          "read litrev = " + col(rev) + "   # supplied: same for the reversed word",
          "read flip = other(lit, litrev)",
          f"prove covers({C}, lit)", f"prove covers(z_{Lw}, lit)", f"prove covers(lit, z_{Lw})",
          f"refute covers({E}, lit)", f"prove derive({C}, lit)",
          f"prove build({C}, [lit], {Lw // 2})", f"refute build({C}, [lit], {Lw // 2 - 1})",
          f"prove covers({E}, {R})", f"prove covers({R}, {E})", f"prove covers({E}, flip)", f"prove covers({C}, flip)"]
    # force status on every endpoint class, both polarities
    endcls = {}; order = []
    Ew = []
    for w in words:
        # grade endpoint: a transposes marks 1,2; b transposes 3,4
        key = (sum(w) % 2, (len(w) - sum(w)) % 2); Ew.append(key)
        if key not in endcls: endcls[key] = len(order); order.append(key)
    for key in order:
        vals = {z for k_, z in zip(Ew, lit) if k_ == key}; i = endcls[key]
        if len(vals) == 2: T += [f"prove force({E}, {i}, lit, \"free\")", f"refute force({E}, {i}, lit, 0)", f"refute force({E}, {i}, lit, 1)"]
        else: v, = vals; T += [f"prove force({E}, {i}, lit, {v})", f"refute force({E}, {i}, lit, \"free\")"]
    p, res, held, bad = run(f"Comparator{Lw}.obl", "\n".join(T) + "\n")
    nat = (p.env[f'z_{Lw}'][1] == lit and all(p.env[f'e_{i}_{j}'][1] == p.env[f'r_{i}_{j}'][1] for i in range(1, 5) for j in range(1, 5))
           and all(p.env[f'back_{i}_{j}'][1] == [int(i != j)] * len(words) for i in range(1, 5) for j in range(1, 5)))
    report(f"Comparator{Lw}.obl: the native other/change register equals the exact literal phase on all {2**Lw} words; the phase is sum_(s<t)(1+c_s)c_t; reversal keeps every endpoint and flips the phase iff n_a n_b is odd (which the endpoint does show); the reversed word returns every start",
           nat and formula_ok and flip_ok)
    report(f"Comparator{Lw}.obl: the record covers the phase, the F18 endpoint does not; exact product price floor(L/2) = {Lw//2} (and not {Lw//2-1}); force status of every endpoint class in both polarities; native actor comparison a.b = 0 (silent) although the lifts anticommute",
           not bad and held == len(res), f"{held} of {len(res)} judgments hold")
    summary[f'Comparator{Lw}.obl'] = (held, len(res))

# ================= 3. Worlds.obl: no action, substituted source, opposite signed action =================
ustar = c.lift_vec(ch4, 0, 1, 1, -1)              # a* = (g1 - g2)/sqrt2: same F18 profile as a, different signed action
lifts = {0: None, 1: ua, 2: ustar, 3: ub}        # 0 = no contact issued in this slot
words = list(itertools.product(range(4), repeat=2))
def wl(w):
    A = ch4.mono(0); d = 0
    for l in w:
        if l: A = ch4.mul(A, lifts[l]); d += 1
    return lit_key(A, d)
lk = [wl(w) for w in words]; pk = [proj(k) for k in lk]
ids = lambda xs: [list(dict.fromkeys(xs)).index(x) for x in xs]
litc, sgnc = ids(lk), ids(pk)
prof = [[{0: 0, 1: 1, 2: 1, 3: 2}[l] for l in w] for w in words]
bill = [sum(1 for l in w if l) for w in words]
T = ["# Worlds.obl - new code. Slot letters: 0 no contact, 1 a, 2 a* (same profile as a, opposite parent sign), 3 b.",
     "model AllPositive {", "  port [g1,g2,g3,g4]", f"  compare = {ALLPOS}", "}", "a = other(g1,g2)", "b = other(g3,g4)"]
for k, w in enumerate(words):
    for i in range(1, 5):
        e = f"g{i}"
        for l in w:
            if l in (1, 2): e = f"turn(a,{e})"
            elif l == 3: e = f"turn(b,{e})"
        T.append(f"p_{k}_{i} = {e}")
for i in range(1, 5):
    T.append(f"case img{i} = [" + ",".join(f"p_{k}_{i}" for k in range(len(words))) + "]")
    for j in range(1, 5): T.append(f"read e_{i}_{j} = compare(g{j}, img{i})")
E = "[" + ",".join(f"e_{i}_{j}" for i in range(1, 5) for j in range(1, 5)) + "]"
T += ["read pr1 = " + col([x[0] for x in prof]) + "   # supplied: profile record (a and a* both read as a)",
      "read pr2 = " + col([x[1] for x in prof]),
      "read src1 = " + col([w[0] for w in words]) + "   # supplied: source record (which attached contact acted)",
      "read src2 = " + col([w[1] for w in words]),
      "read lit = " + col(litc) + "   # supplied: exact literal class", "read sgn = " + col(sgnc) + "   # supplied: exact signed-action class",
      "read bill = " + col(bill) + "   # supplied: number of contacts issued",
      f"refute covers({E}, lit)", f"refute covers({E}, sgn)", f"refute covers({E}, bill)",
      "refute covers([pr1,pr2], lit)", "refute covers([pr1,pr2], sgn)", "prove covers([src1,src2], lit)", "prove covers([src1,src2], sgn)",
      "prove covers([pr1,pr2], bill)", f"prove force({E}, 0, lit, \"free\")", f"refute force({E}, 0, lit, 0)"]
p, res, held, bad = run("Worlds.obl", "\n".join(T) + "\n")
# the no-action world shares its endpoint with aa, a*a*, bb, aa*, a*a; aa, a*a*, bb even share its literal element
same_as_none = [w for w, l in zip(words, lk) if l == lk[0]]
report("Worlds.obl: the no-action world has the same endpoint as five two-contact words and the same literal element as aa, a*a*, bb; only the record (bill) shows that acts occurred; a substituted source a* with the same profile is invisible to the endpoint and to the profile record, visible to the source record; a.b and a*.b have opposite signed actions",
       not bad and held == len(res) and sorted(same_as_none) == [(0, 0), (1, 1), (2, 2), (3, 3)] and sgnc[words.index((1, 3))] != sgnc[words.index((2, 3))],
       f"{held} of {len(res)} judgments hold")
summary['Worlds.obl'] = (held, len(res))

# ================= 4. LevelsK4.obl: grade, signed and literal levels on K4, words of length 3 =================
E4 = [(i, j) for i in range(4) for j in range(i + 1, 4)]
ul = [c.lift_vec(ch4, i, j, 1, 1) for i, j in E4]
sa = [c.signed_action(ch4, i, j, 1, 1) for i, j in E4]
words = [w for w in itertools.product(range(7), repeat=3) if all(w[t] == 6 or all(x != 6 for x in w[:t]) for t in range(3)) and list(w) == sorted(w, key=lambda x: x == 6)]
def lit3(w):
    A = ch4.mono(0); d = 0
    for l in w:
        if l < 6: A = ch4.mul(A, ul[l]); d += 1
    return lit_key(A, d)
def sgn3(w):
    g = tuple((k, 1) for k in range(4))
    for l in w:
        if l < 6: g = c.compose_signed(g, sa[l])
    return g
lk = [lit3(w) for w in words]; sg = [sgn3(w) for w in words]; gr = [tuple(k for k, _ in g) for g in sg]
assert all(proj(a) == proj(b) for a, b in zip(lk, lk)) and len(set(pk_ := [proj(k) for k in lk])) == len(set(sg))
T = ["# LevelsK4.obl - new code. Cases: all 259 words of length 0 to 3 over the six contacts of K4 (letter 6 = no contact), all-anticommuting chart.",
     "model AllPositive {", "  port [g1,g2,g3,g4]", f"  compare = {ALLPOS}", "}"]
for k, (i, j) in enumerate(E4): T.append(f"a{k} = other(g{i+1},g{j+1})")
for k, w in enumerate(words):
    for i in range(1, 5):
        e = f"g{i}"
        for l in w:
            if l < 6: e = f"turn(a{l},{e})"
        T.append(f"p_{k}_{i} = {e}")
for i in range(1, 5):
    T.append(f"case img{i} = [" + ",".join(f"p_{k}_{i}" for k in range(len(words))) + "]")
    for j in range(1, 5): T.append(f"read e_{i}_{j} = compare(g{j}, img{i})")
E = "[" + ",".join(f"e_{i}_{j}" for i in range(1, 5) for j in range(1, 5)) + "]"
T += ["read grade = " + col(ids(gr)) + "   # supplied: exact grade permutation class",
      "read sgn = " + col(ids(sg)) + "   # supplied: exact signed-action class", "read lit = " + col(ids(lk)) + "   # supplied: exact literal class",
      "read w1 = " + col([w[0] for w in words]), "read w2 = " + col([w[1] for w in words]), "read w3 = " + col([w[2] for w in words]),
      f"prove covers({E}, grade)", f"prove covers(grade, {E})", f"refute covers({E}, sgn)", f"refute covers({E}, lit)",
      "refute covers(sgn, lit)", "prove covers(lit, sgn)", "prove covers([w1,w2,w3], lit)"]
p, res, held, bad = run("LevelsK4.obl", "\n".join(T) + "\n")
report("LevelsK4.obl: the native F18 endpoint is exactly the grade permutation (24 classes); it misses the signed action and the literal element; up to length 3 the signed action still misses the literal sign (braid words); the issue record determines everything",
       not bad and held == len(res) and len(set(gr)) == 24, f"{held} of {len(res)} judgments hold; words up to length 3 reach {len(set(gr))} grade, {len(set(sg))} signed, {len(set(lk))} literal classes")
summary['LevelsK4.obl'] = (held, len(res))

# ================= 5. Report 19 theorem 19.1 on the cover: compiler obligation per contract =================
def moore(states, letters, step, obs):
    part = {s: obs(s) for s in states}
    while True:
        new = {s: (part[s],) + tuple(part[step(s, a)] for a in letters) for s in states}
        lab = {v: i for i, v in enumerate(dict.fromkeys(new[s] for s in states))}
        new = {s: lab[new[s]] for s in states}
        if len(set(new.values())) == len(set(part.values())): return new
        part = new
rows = []
for gname, es in [("two disjoint edges", [(0, 1), (2, 3)]), ("path P4", [(0, 1), (1, 2), (2, 3)]), ("star K1,3", [(0, 1), (0, 2), (0, 3)]),
                  ("triangle + isolated mark", [(0, 1), (1, 2), (0, 2)]), ("cycle C4", [(0, 1), (1, 2), (2, 3), (0, 3)]), ("K4", E4)]:
    F, d = c.lift_group(ch4, [(i, j, 1, 1) for i, j in es])
    st = [lit_key(F[t], int(d[t])) for t in range(len(F))]; idx = {s: t for t, s in enumerate(st)}
    lv = [c.lift_vec(ch4, i, j, 1, 1) for i, j in es]
    def step(s, a):
        e, A = s; return lit_key(ch4.mul(np.array(A), lv[a]), e + 1)
    # signed action of each literal element from its conjugation of the generators
    def sgn_of(s):
        e, A = s; A = np.array(A); out = []
        Ainv = A.copy()                                   # unit elements of L: inverse = reversed-order word; use A^-1 = A* with g* = g reversed
        rev = np.array([(-1) ** ((bin(S).count('1') * (bin(S).count('1') - 1) // 2) % 2) for S in range(16)])
        Ainv = A * rev
        for k in range(4):
            w = ch4.mul(ch4.mul(A, ch4.mono(1 << k)), Ainv); nz = np.nonzero(w)[0]
            out.append((int(nz[0]).bit_length() - 1, int(np.sign(w[nz[0]]))))
        return tuple(out)
    sg_ = {s: sgn_of(s) for s in st}; gr_ = {s: tuple(k for k, _ in sg_[s]) for s in st}
    ref = {}
    for s in st: ref.setdefault(sg_[s], s)              # supplied reference: first element of each signed class in BFS order
    reply = {s: int(ref[sg_[s]] == s) for s in st}
    letters = range(len(es))
    out = []
    for cname, ob in [("native F18 endpoint", lambda s: gr_[s]), ("plus ordinary signed readout", lambda s: (gr_[s], sg_[s])),
                      ("plus anchored phase reply", lambda s: (gr_[s], sg_[s], reply[s])), ("endpoint plus anchored reply, no signed readout", lambda s: (gr_[s], reply[s]))]:
        P = moore(st, letters, step, ob)
        per = {}
        for s in st: per.setdefault(gr_[s], set()).add(P[s])
        mx = max(len(v) for v in per.values()); out.append((cname, len(set(P.values())), mx, math.ceil(math.log2(mx))))
    comps = components_ = None
    import random
    rng = random.Random(20270101); full = 0; trials = 64
    classes = list(dict.fromkeys(sg_[s] for s in st)); members = {g: [s for s in st if sg_[s] == g] for g in classes}
    for _ in range(trials):
        ref2 = {g: rng.choice(members[g]) for g in classes}
        P2 = moore(st, letters, step, lambda s: (gr_[s], int(ref2[sg_[s]] == s)))
        full += len(set(P2.values())) == len(st)
    out.append(("anchored reply alone, random references", full, trials, None))
    # sharp countermodel: a reference set invariant under left multiplication by a non-scalar involution k of trivial grade
    one = st[idx[lit_key(ch4.mono(0), 0)]]; mone = lit_key(-ch4.mono(0), 0)
    def lmul(k_, s_):
        return lit_key(ch4.mul(np.array(k_[1]), np.array(s_[1])), k_[0] + s_[0])
    ks = [k_ for k_ in st if gr_[k_] == gr_[one] and k_ not in (one, mone) and lmul(k_, k_) == one]
    inv_note = None
    if ks:
        k_ = ks[0]; ref3 = {}
        for s_ in st:
            g = sg_[s_]
            if g in ref3: continue
            ref3[g] = s_; ref3[sg_[lmul(k_, s_)]] = lmul(k_, s_)
        assert all(lmul(k_, ref3[g]) in ref3.values() for g in ref3)
        P3 = moore(st, letters, step, lambda s: (gr_[s], int(ref3[sg_[s]] == s)))
        inv_note = (len(ks), len(set(P3.values())))
    out.append(("anchored reply alone, reference invariant under a grade-trivial involution", inv_note, None, None))
    rows.append((gname, len(st), out))
report("theorem 19.1 on the cover: with the native endpoint as old name, the minimum extra fixed width is 0 for native-only continuations, sum b_i(n_i-1) with signed readout, and 1 + sum b_i(n_i-1) with an anchored phase reply (>= 2 edges); an anchored reply without signed readout separates everything for random references but not for a reference invariant under a grade-trivial involution",
       all(r[2][0][3] == 0 for r in rows) and [r[2][2][3] for r in rows] == [1, 1, 1, 3, 1, 4] and [r[2][1][3] for r in rows] == [0, 0, 0, 2, 0, 3]
       and all(r[2][5][1] is None or r[2][5][1][1] < r[1] for r in rows) and any(r[2][5][1] is not None for r in rows),
       "; ".join(f"{g} (|L| = {n_}): " + ", ".join((f"{cn} -> {pc} classes, width {wb}" if wb is not None else f"{cn}: all classes separated in {pc} of {mx} draws" if mx is not None else f"{cn}: " + ("no such involution" if pc is None else f"{pc[0]} such involutions; the first leaves {pc[1]} classes")) for cn, pc, mx, wb in o) for g, n_, o in rows))
summary['width'] = rows

# ================= 6. compiler error and game loss with paid resources =================
game = {}
for Lw in range(2, 7):
    words = list(itertools.product((1, 0), repeat=Lw)); cls_ = {}
    for w in words: cls_.setdefault((sum(w) % 2, (Lw - sum(w)) % 2), [0, 0])[sum((1 - w[s_]) * w[t] for t in range(Lw) for s_ in range(t)) % 2] += 1
    game[Lw] = sum(min(v) for v in cls_.values())
report("compiler error on words: the best compiler keeping only the native endpoint must misanswer the literal phase on 1, 2, 6, 12, 28 of the words of length 2..6 over two disjoint contacts (the adversary always wins); the issue record removes every error at floor(L/2) products",
       [game[k] for k in range(2, 7)] == [1, 2, 6, 12, 28], str(game))
miss = {}
for gname, es in [("two disjoint edges", [(0, 1), (2, 3)]), ("K4", E4)]:
    F, d = c.lift_group(ch4, [(i, j, 1, 1) for i, j in es]); st = [lit_key(F[t], int(d[t])) for t in range(len(F))]
    rev = np.array([(-1) ** ((bin(S_).count('1') * (bin(S_).count('1') - 1) // 2) % 2) for S_ in range(16)])
    def sgn_of2(s_):
        e, A = s_; A = np.array(A); o = []
        for k in range(4):
            w = ch4.mul(ch4.mul(A, ch4.mono(1 << k)), A * rev); nz = np.nonzero(w)[0]; o.append((int(nz[0]).bit_length() - 1, int(np.sign(w[nz[0]]))))
        return tuple(o)
    sg2 = {s_: sgn_of2(s_) for s_ in st}; gr2 = {s_: tuple(k for k, _ in sg2[s_]) for s_ in st}
    ref2 = {}
    for s_ in st: ref2.setdefault(proj(s_), s_)
    reply2 = {s_: int(ref2[proj(s_)] == s_) for s_ in st}
    def m_(keyf):
        cl = {}
        for s_ in st: cl.setdefault(keyf(s_), [0, 0])[reply2[s_]] += 1
        return sum(min(v) for v in cl.values())
    miss[gname] = (len(st), m_(lambda s_: gr2[s_]), m_(lambda s_: sg2[s_]), m_(lambda s_: s_))
report("game loss under the anchored comparator: a compiler keeping the native endpoint misanswers half the literal elements (4 of 8; 192 of 384 on K4); adding ordinary signed readout still misanswers half; adding the phase bit (the paid register of section 5) misanswers none",
       miss == {"two disjoint edges": (8, 4, 4, 0), "K4": (384, 192, 192, 0)}, str(miss))
summary['game'] = {'words': game, 'anchored': miss}

if WRITE: json.dump({'judgments': summary}, open(os.path.join(HERE, 'native_comparator.json'), 'w'), indent=1, default=str)
print("PASS" if ok_all else "FAIL")
