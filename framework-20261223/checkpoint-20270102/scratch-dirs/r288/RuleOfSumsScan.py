#!/usr/bin/env python3
"""Step 288 (Maldacena session, Jan 2, 2027). An outside attack, at Billy's "Attack rule of sums", on the rule of sums of Pusey's steps
446, 450 and 454 ("ways add with their signs"), from the register's own acts (step 256). Works in the signed words of the register:
parents multiply with the sign beta (squares -1, or +1), and two things that are other anticommute.
A. As an act (446): the act with counts, (u + v w) s (u - v w), is u^2 s + u v ([w, s] - [s, w]) - v^2 [[w, s], w], made words with
   weights. Under all of it, each making counted once, the makings of each meaning add up to nothing with their signs, so all of it
   gives only s left alone. The weights are put in.
B. As a reading (454): comparing two ways of one meaning reads the sign of their product, which means nothing, so no act makes it
   (RuleOfSums.pair_is_unmade); it is still read by comparing (step 256: the value stays native). Adding those answers over all pairs
   gives the square of the signed sum (pairs_square).
C. Which readings that add over pairs: g(1) (n+^2 + n-^2) + 2 g(-1) n+ n- (pair_reading); the square of the signed sum needs an opposite
   pair to count minus (square_needs_minus); counting every pair alike gives the square of the count, in which no signs show.
Prints OK lines; exits 1 on any failure. Deterministic."""
import itertools, random, sys
fails = 0
def check(c, msg):
    global fails
    if not c: fails += 1; print("FAIL", msg)
def world(m, sqneg):
    LO = int("01" * m, 2)
    B = lambda u, v: bin(u & (((v & LO) << 1) | ((v >> 1) & LO))).count("1") & 1
    def beta(u, v):
        s = 0
        for i in range(2 * m):
            if u >> i & 1:
                for j in range(2 * m):
                    if v >> j & 1 and ((sqneg and i == j) or (i % 2 == 1 and j == i - 1)): s ^= 1
        return s
    def mul(a, b):
        o = {}
        for s, x in a.items():
            for t, y in b.items(): o[s ^ t] = o.get(s ^ t, 0) + x * y * (-1 if beta(s, t) else 1)
        return {k: v for k, v in o.items() if v}
    return B, mul
def word(mul, parents):
    """the signed product of a list of parents, in order"""
    e = {0: 1}
    for p in parents: e = mul(e, {p: 1})
    return e
def made(B, parents):
    acc = parents[0]
    for p in parents[1:]:
        if not B(acc, p): return False
        acc ^= p
    return True
def add(*terms):
    o = {}
    for c, e in terms:
        for k, v in e.items(): o[k] = o.get(k, 0) + c * v
    return {k: v for k, v in o.items() if v}
# ---------------- A ----------------
okA = 0; nA = 0; madeok = True; once = True
for sqneg in (True, False):
    B, mul = world(3, sqneg)
    for w, s in itertools.product(range(1, 64), repeat=2):
        if not B(w, s): continue
        ws, sw, wsw = word(mul, [w, s]), word(mul, [s, w]), word(mul, [w, s, w])
        madeok &= made(B, [w, s]) and made(B, [s, w]) and made(B, [w, s, w])      # [w, s], [s, w], [[w, s], w]
        for u, v in itertools.product(range(-3, 4), repeat=2):
            lhs = mul(mul(add((u, {0: 1}), (v, {w: 1})), {s: 1}), add((u, {0: 1}), (-v, {w: 1})))
            rhs = add((u * u, {s: 1}), (u * v, ws), (-u * v, sw), (-v * v, wsw))
            okA += lhs == rhs; nA += 1
    # under all of it, from {w, s}, each making counted once (makings are trees): depth 1, meaning w + s; depth 2, meaning s
    flat = lambda t: (t,) if isinstance(t, int) else flat(t[0]) + flat(t[1])
    w, s = next((w, s) for w in range(1, 64) for s in range(1, 64) if B(w, s))
    things = [(w, w), (s, s)]; layer = list(things)
    for _ in range(2):
        new = [(a[0] ^ b[0], (a[1], b[1])) for a in things for b in things if B(a[0], b[0]) and (a in layer or b in layer)]
        things += new; layer = new
    for mean, want in ((w ^ s, 2), (s, 4)):
        mk = [t for m_, t in things if m_ == mean and not isinstance(t, int)]
        once &= len(mk) == want and sum(word(mul, list(flat(t)))[mean] for t in mk) == 0
check(okA == nA, "the act with counts is the weighted sum of four made words"); check(madeok, "the four words are made")
check(once, "all of it, each making once: the makings of w + s (two) and of s at depth 2 (four) add up to nothing")
# which (u, v) does the register give, taking each word once with a sign: |u^2| = |u v| = |v^2| for the nonzero ones
print(f"OK A: the act with counts of step 446, (u + v w) s (u - v w), is u^2 s + u v ([w, s] - [s, w]) - v^2 [[w, s], w] in all {nA} cases (every w"
      " other to s in the world of three pairs, u and v from -3 to 3, squares -1 and +1), and the four words are made. But under all of it, each"
      " making counted once, the two makings of w + s ([w, s] and [s, w]) and the four of s at depth 2 ([[w, s], w], [w, [s, w]], [w, [w, s]],"
      " [[s, w], w]) add up to nothing with their signs: all of it gives the act with counts only as (u, v) = (1, 0), s left alone (step 26d)."
      " Any other act with counts needs weights on makings, a line followed or counts kept: they are put in, not made")
# ---------------- B ----------------
rng = random.Random(288); okB = 0; nB = 0; unmade = True
for sqneg in (True, False):
    B, mul = world(2, sqneg)
    start = [1, 2, 4, 8, 5]; things = [(p, (p,)) for p in start]
    for _ in range(2):
        things += [(a[0] ^ b[0], a[1] + b[1]) for a in things for b in things if B(a[0], b[0])]
    bym = {}
    for mean, par in things: bym.setdefault(mean, []).append(par)
    for mean, pars in bym.items():
        if len(pars) < 2 or mean == 0: continue
        for _ in range(3):
            ways = rng.sample(pars, min(len(pars), rng.randint(2, 6)))
            signs = []
            for wy in ways:
                e = word(mul, list(wy)); assert list(e) == [mean]; signs.append(e[mean])
            # comparing way i with way j: the sign of the product of way i and the reverse of way j (a thing times a thing of one meaning)
            ans = []
            for i, a in enumerate(ways):
                for j, b in enumerate(ways):
                    e = mul(word(mul, list(a)), word(mul, list(reversed(b))))
                    assert list(e) == [0]
                    sq = mul(word(mul, list(b)), word(mul, list(reversed(b))))[0]
                    ans.append(e[0] * sq)                            # normalised so that a way compared with itself answers 1
                    unmade &= not made(B, list(a) + list(reversed(b)))
            okB += all(x == si * sj for x, (si, sj) in zip(ans, itertools.product(signs, repeat=2))) and sum(ans) == sum(signs) ** 2; nB += 1
check(okB == nB, "pair answers are relative signs; their sum is the square"); check(unmade, "a pair of ways of one meaning is never made")
print(f"OK B: on {nB} lists of made words of one meaning (start 1, 2, 4, 8, 5 of two pairs and a link, to depth 2, squares -1 and +1): comparing"
      " way i with way j reads the sign of their product, which means nothing, and is the product of their signs; the joined word is never made"
      " (pair_is_unmade); the answers over all pairs add up to the square of the signed sum (pairs_square)")
# ---------------- C ----------------
okC = True; cnt = 0
for n in range(0, 9):
    for signs in itertools.product((1, -1), repeat=n):
        npl, nmi = signs.count(1), signs.count(-1); cnt += 1
        for g1, gm in ((1, -1), (1, 1), (1, 0), (2, -3)):
            val = sum(g1 if a * b == 1 else gm for a in signs for b in signs)
            okC &= val == g1 * (npl ** 2 + nmi ** 2) + 2 * gm * npl * nmi
        okC &= sum(a * b for a in signs for b in signs) == sum(signs) ** 2
        okC &= sum(1 for a in signs for b in signs) == n ** 2
check(okC, "pair readings")
print(f"OK C: on all {cnt} lists of up to 8 signed ways, a reading that adds g(answer) over pairs is g(1) (n+^2 + n-^2) + 2 g(-1) n+ n- (pair_reading)."
      " Adding comparing's own answers (g(-1) = -1) gives the square of the signed sum; counting every pair alike (g = 1) gives the square of the"
      " count, in which no sign shows; counting agreements only (g(-1) = 0) gives n+^2 + n-^2. So 'no sums' in step 454 is the rule of sums squared:"
      " what is put in is that an opposite pair counts minus one")
print("ALL OK" if fails == 0 else f"{fails} FAILURES"); sys.exit(1 if fails else 0)
