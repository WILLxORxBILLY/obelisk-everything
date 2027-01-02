import random
m = 3; LO = int("01" * m, 2)
B = lambda u, v: bin(u & (((v & LO) << 1) | ((v >> 1) & LO))).count("1") & 1
T = lambda s, t: t ^ (s if B(s, t) else 0)
def walk(W, x):
    node = x
    for s in W: node = T(node, s)
    return node
def form(W, x):
    def on_path(i):
        node = x
        for s in W[:i]: node ^= s
        return node
    def left(i):
        node = W[i]
        for s in W[i + 1:]: node = T(node, s)
        return node
    qs = [B(on_path(i), W[i]) for i in range(len(W))]; pi = [1]
    for v in qs: pi.append(pi[-1] & v)
    ends = [left(i) for i in range(len(W))] + [on_path(len(W))]
    return pi, [ends[0]] + [ends[k] ^ ends[k + 1] for k in range(len(W))]
rng = random.Random(90)
def basis(vs):
    bs = []
    for v in vs:
        r = v
        for b in bs: r = min(r, r ^ b)
        if r: bs.append(r)
    return bs
while True:
    P = [rng.randrange(1, 64) for _ in range(2)]; Q = [rng.randrange(1, 64)]
    if len(basis(P + Q)) < 3: continue
    xs = {}
    for x in range(64): xs.setdefault(tuple(B(b, x) for b in P + Q), x)
    cases = sorted(xs); terms = {(k, l): [] for k in range(3) for l in range(2)}; rd = []
    for y in cases:
        x = xs[y]; pi, D = form(P, x); rho, E = form(Q, x)
        for (k, l) in terms: terms[(k, l)].append(pi[k] & rho[l] & B(D[k], E[l]))
        rd.append(B(walk(P, x), walk(Q, x)))
    onlyP = [terms[(0, 0)][i] ^ terms[(1, 0)][i] ^ terms[(2, 0)][i] for i in range(8)]
    if len(set(rd[i] ^ onlyP[i] for i in range(8))) == 2 and any(terms[(k, 1)][i] for k in (1, 2) for i in range(8)): break
names = ["y" + "".join(map(str, y)) for y in cases]
def x_of(rs):
    e = rs[0]
    for r in rs[1:]: e = f"other({e}, {r})"
    return e
allt = [f"t{k}{l}" for k in range(3) for l in range(2)]
L = ['# Step 284. Billy, Jan 2: "READ ALL ... DO A MASSIVE BREAKTHROUGH" (hard problem 2, the bill where both sides pay).',
     f'# World of three pairs. Two walks from x, both paying: x turns {P[0]} and that thing turns {P[1]}; x turns {Q[0]}. Compared. Cases: the',
     '#   eight patterns of x\'s answers to the three fixed things. tkl = pi_k rho_l B(Delta_k, E_l): pi, rho the two walks\' prefix products of',
     '#   their paid questions, Delta, E the changes of what each walk is left with (step 284\'s normal form). other() adds (xor).',
     '# With one read, the number in a judgment is its value; with a list, the group of cases that read alike, numbered as they first come up.',
     'model BothPay {', '  case [' + ", ".join(names) + ']', '}', 'read unit = [1, 1, 1, 1, 1, 1, 1, 1]', f'read reading = {rd}']
L += [f'read t{k}{l} = {terms[(k, l)]}' for k in range(3) for l in range(2)]
L += ['# the reading is the sum of the six terms', f'prove force(unit, 1, other(reading, {x_of(allt)}), 0)',
      '# the first walk\'s terms alone (l = 0) are not the reading: the products of both walks are needed', f'prove force(unit, 1, other(reading, {x_of(["t00", "t10", "t20"])}), "free")']
open("<repo>/framework-20261223/checks/obl/90m_both_pay.obl", "w").write("\n".join(L) + "\n"); print("walks", P, Q)
