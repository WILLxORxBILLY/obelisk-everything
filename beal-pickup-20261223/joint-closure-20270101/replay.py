"""Replacement is not retrieval: exact replay (integers only; no floating point, no probability).
Charge algebra: twisted group algebra on F2^8 with e_a e_b = (-1)^beta(a,b) e_(a xor b),
beta(a,b) = sum_{i>j} a_i b_j w_ij; commutation form w(a,b) = beta(a,b) + beta(b,a).
Generators x,y,z,w = bits 0..3 (x,y anticommute; z,w anticommute); the 2x2 cross matrix M gives
w(x,z)=M11, w(x,w)=M12, w(y,z)=M21, w(y,w)=M22.  Bits 4..7 extend the form to a nondegenerate one
([[Om, I],[I, 0]]), so the centre is exactly the scalars.  Unnormalized lifts U = a x + b y,
V = c z + d w (U^2 = V^2 = 2); normalization by sqrt(2) is a positive scalar and changes no relation.
Images of a history (word): G = full conjugation action, L = literal operator up to the positive
normalization, and the word itself.  Comparator Phi(h, r) = s when L(h) = s L(r), s = +-1 (the
two-sector recombination of COHERENT-CONTACT-COVER section 5 reads s, if its control is supplied)."""
import itertools, json, hashlib, sys
from fractions import Fraction as Fr
N = 8
def make_omega(M):
    w = [[0] * N for _ in range(N)]
    def s(i, j, v): w[i][j] = w[j][i] = v
    s(0, 1, 1); s(2, 3, 1)
    s(0, 2, M[0][0]); s(0, 3, M[0][1]); s(1, 2, M[1][0]); s(1, 3, M[1][1])
    for i in range(4): s(4 + i, i, 1)
    return w
def rank_f2(w):
    rows = [sum(w[i][j] << j for j in range(N)) for i in range(N)]; r = 0
    for c in range(N):
        piv = next((i for i in range(r, N) if rows[i] >> c & 1), None)
        if piv is None: continue
        rows[r], rows[piv] = rows[piv], rows[r]
        for i in range(N):
            if i != r and rows[i] >> c & 1: rows[i] ^= rows[r]
        r += 1
    return r
def beta(a, b, w):
    s = 0
    for i in range(N):
        if a >> i & 1:
            for j in range(i):
                if b >> j & 1 and w[i][j]: s ^= 1
    return s
def mul(X, Y, w):
    out = {}
    for a, xa in X.items():
        for b, yb in Y.items():
            c = a ^ b; out[c] = out.get(c, 0) + (-1 if beta(a, b, w) else 1) * xa * yb
    return {k: v for k, v in out.items() if v}
def neg(X): return {k: -v for k, v in X.items()}
def scal(X):  # is X a scalar multiple of 1?
    return all(k == 0 for k in X)
def prod(word, w):
    out = {0: 1}
    for u in word: out = mul(out, u, w)
    return out
def proportional(X, Y):
    """X = s Y with s a nonzero rational? return s or None"""
    if set(X) != set(Y): return None
    ratios = {Fr(X[k], Y[k]) for k in X}
    return ratios.pop() if len(ratios) == 1 else None
def same_G(X, Y, w):
    """Ad(X) = Ad(Y) <=> X Y^-1 central <=> X Y' central, Y' = reverse-product inverse up to positive scalar.
    Here we test directly: X commutes-up-to-Y relation via X g X^-1 = Y g Y^-1 for every generator g,
    i.e. (X g Ybar) proportional-positive to (g X Ybar)... implemented as: Z = X * inv(Y) central."""
    return None
GEN = [{1 << i: 1} for i in range(N)]
def central(Z, w):
    return all(mul(Z, g, w) == mul(g, Z, w) for g in GEN)

results = {"patterns": [], "controls": {}}
all_ok = True
for bits in itertools.product((0, 1), repeat=4):
    M = [[bits[0], bits[1]], [bits[2], bits[3]]]
    w = make_omega(M); assert rank_f2(w) == N          # nondegenerate: centre = scalars
    constant = len(set(bits)) == 1
    rec = {"M": M, "constant": constant}
    rels, gsame = set(), set()
    for a, b, c, d in itertools.product((1, -1), repeat=4):
        U = {1: a, 2: b}; V = {4: c, 8: d}
        assert mul(U, U, w) == {0: 2} and mul(V, V, w) == {0: 2}
        UV, VU = mul(U, V, w), mul(V, U, w)
        assert sorted(UV) == sorted(VU) == [5, 6, 9, 10]          # four distinct grades x+z, x+w, y+z, y+w
        lam = proportional(UV, VU); rels.add(lam)
        # conjugation equality: Z = UV (VU)^-1 ; (VU)^-1 = U^-1 V^-1 = (U/2)(V/2), so Z ~ UV U V (positive factor 1/4)
        Z = mul(mul(UV, U, w), V, w)
        gsame.add(central(Z, w))
        # the four coefficient ratios are (-1)^M_ij
        sgn = {5: (-1) ** M[0][0], 9: (-1) ** M[0][1], 6: (-1) ** M[1][0], 10: (-1) ** M[1][1]}
        assert all(Fr(UV[k], VU[k]) == sgn[k] for k in UV)
    rec["literal_relation_UV_vs_VU"] = sorted(str(x) for x in rels)
    rec["same_signed_action_for_both_orders"] = sorted(gsame)
    ok = (constant and rels == {Fr((-1) ** bits[0])} and gsame == {True}) or (not constant and rels == {None} and gsame == {False})
    rec["claim_holds"] = ok; all_ok &= ok
    if bits == (0, 0, 0, 0): rec["chronology"] = "silent sides: UV = VU; the order is neither retrievable nor needed"
    elif bits == (1, 1, 1, 1): rec["chronology"] = "all-one: UV = -VU, same signed action; the order is one retained-phase bit"
    else: rec["chronology"] = "mixed: the signed actions of UV and VU differ; an ordinary signed readout reads the order"
    results["patterns"].append(rec)
results["sixteen_patterns_ok"] = all_ok

# controls on the all-one chart (two disjoint contacts in one all-anticommuting chart) and the silent chart
def controls(bits, name):
    M = [[bits[0], bits[1]], [bits[2], bits[3]]]; w = make_omega(M)
    U = {1: 1, 2: 1}; V = {4: 1, 8: 1}; Un = {1: -1, 2: -1}     # Un: opposite signed action word (same conjugation)
    h, r, r_sub = [U, V], [U, V], [V, U]
    L = lambda word: prod(word, w)
    Phi = lambda h, r: proportional(L(h), L(r))
    def G_equal(h1, h2):
        X, Y = L(h1), L(h2)
        Yinv_rev = prod([{k: v for k, v in u.items()} for u in reversed([u for u in h2])], w)  # u^-1 = u/2 for each letter
        return central(mul(X, Yinv_rev, w), w)
    c = {}
    c["genuine: Phi(UV, reference UV)"] = str(Phi(h, r))
    c["reversed judgment: Phi(VU, reference UV)"] = str(Phi([V, U], r))
    c["substituted reference with the same signed action: G(VU) = G(UV)"] = G_equal(r_sub, r)
    c["substituted reference: Phi(UV, reference VU)"] = str(Phi(h, r_sub))
    c["opposite signed action word: G((-U)V) = G(UV)"] = G_equal([Un, V], h)
    c["opposite signed action word: Phi((-U)V, reference UV)"] = str(Phi([Un, V], r))
    c["no-action world: Phi(empty, empty)"] = str(Phi([], []))
    c["insertion: Phi(U U V, reference V) (U U = 2, a positive scalar)"] = str(Phi([U, U, V], [V]))
    c["commutative record (multiset of letter names) separates UV from VU"] = sorted(["U", "V"]) != sorted(["V", "U"])
    c["note"] = "Phi values are ratios of unnormalized products; a positive ratio (e.g. 2 from U U = 2) is +1 after the positive sqrt(2) normalization"
    results["controls"][name] = c
controls((1, 1, 1, 1), "all-one (disjoint supports in one anticommuting chart)")
controls((0, 0, 0, 0), "all-zero (genuinely silent sides)")

# retrieval of the actual history: fibre sizes of the literal image over the alphabet {U, V} (all-one chart)
w = make_omega([[1, 1], [1, 1]]); U = {1: 1, 2: 1}; V = {4: 1, 8: 1}
fib = {}
for ell in range(0, 11):
    classes = {}
    for word in itertools.product((0, 1), repeat=ell):
        X = prod([U if t == 0 else V for t in word], w)
        key = tuple(sorted((k, Fr(v, 1) / (2 ** (ell // 2))) for k, v in X.items()))  # divide the positive normalization 2^(ell/2) (ell even) or 2^((ell-1)/2)
        classes[key] = classes.get(key, 0) + 1
    fib[ell] = {"words": 2 ** ell, "literal classes": len(classes), "largest fibre": max(classes.values()),
                "bits needed to retrieve the word from its literal image (exact, pigeonhole)": (max(classes.values()) - 1).bit_length()}
results["history_fibres_all_one_chart"] = fib

# B16 (Beal session): the power-mean record as a fixed image.  Forced side: section 1 (decoder, m < 21).
# Replacement witnesses: every Lean-checked partner has the record of its short list and a different length.
sys.path.insert(0, '..')
known = json.load(open('../b16_highs_found.json')) + [json.load(open('../b16_hunt_found_m40.json')), json.load(open('../b16_hunt_found_m47.json'))]
from b16_decoder import record as b16_record, decode as b16_decode
b16 = []
for k in known:
    A, B = k["A"], k["B"]
    same = all(Fr(sum(a ** j for a in A), 7) == Fr(sum(b ** j for b in B), len(B)) for j in range(1, 7))
    dA, dB = b16_decode(b16_record(A, 7), 7), b16_decode(b16_record(B, 7), 7)
    b16.append({"short": A, "partner_length": len(B), "same power means 1..6": same,
                "decoder answer on A": str(dA), "decoder answer on B": str(dB), "same answer (so wrong on one of them)": dA == dB})
results["b16_replacement_witnesses"] = b16
results["b16_record_is_commutative"] = "the record of a union is the count-weighted sum of records; the join lemma (lean/B16SevenFinal.lean, extend) composes replacement witnesses"
json.dump(results, open("replay.json", "w"), indent=1, default=str)
print("sixteen cross patterns: proportional by a scalar iff M constant (lambda = (-1)^M), conjugations equal iff M constant:", all_ok)
for name, c in results["controls"].items():
    print("controls,", name)
    for k, v in c.items(): print("   ", k, "->", v)
print("history fibres (all-one chart):", {l: (f["literal classes"], f["largest fibre"], f["bits needed to retrieve the word from its literal image (exact, pigeonhole)"]) for l, f in fib.items()})
print("B16 replacement witnesses: all share the record of their short list:", all(x["same power means 1..6"] for x in b16), "; lengths", sorted(x["partner_length"] for x in b16))
print("the moments-only decoder gives A and its partner the same answer in every case (so it is wrong on one):", all(x["same answer (so wrong on one of them)"] for x in b16), "; answers", sorted({x["decoder answer on A"] for x in b16}))
