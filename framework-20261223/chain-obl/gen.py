"""Writes the chain as .obl text. It only writes judgments; obelisk-lang decides them.
Where a judgment's mode (prove/refute) depends on a value, this script computes the expected
value itself, so a disagreement with the language makes the run fail."""
import itertools, os
OUT = os.path.dirname(os.path.abspath(__file__))

def B2(s, t):  # comparison on two other pairs (ports p1-p2 and p3-p4), masks over ports
    b = lambda m, i: (m >> i) & 1
    return (b(s,0)&b(t,1) ^ b(s,1)&b(t,0) ^ b(s,2)&b(t,3) ^ b(s,3)&b(t,2))
def T2(a, x): return x ^ a if B2(a, x) else x

TWO = """model TwoPairs {
  port [p1, p2, p3, p4]
  compare = [[0, 1, 0, 0], [1, 0, 0, 0], [0, 0, 0, 1], [0, 0, 1, 0]]
}
"""
def profiles():
    lines = ["v0 = other(p1, p1)"]
    ports = ["p1", "p2", "p3", "p4"]
    for m in range(1, 16):
        names = [ports[i] for i in range(4) if (m >> i) & 1]
        e = names[0]
        for n in names[1:]: e = f"other({e}, {n})"
        lines.append(f"v{m} = {e}" if len(names) > 1 else f"v{m} = other({e}, v0)")
    lines.append("read zero = v0")
    return "\n".join(lines) + "\n"
def turnexpr(a, x): return f"turn(v{a}, {x})"

def eq_block(tag, P, Q, equal):
    mode = "prove" if equal else "refute"
    return f"z_{tag} = other({P}, {Q})\nread r_{tag} = z_{tag}\n{mode} force(zero, 0, r_{tag}, 0)\n"

files = {}

# Step 3 / 44: the crossing law, exhaustively on two pairs
s = ["# Step 3 and 44: crossing law T_a T_q T_a = T_{T_a q}, every a, q, x on two other pairs\n", TWO, profiles()]
k = 0
for a in range(1, 16):
    for q in range(1, 16):
        for x in range(16):
            P = turnexpr(a, turnexpr(q, turnexpr(a, f"v{x}")))
            Q = f"turn({turnexpr(a, f'v{q}')}, v{x})"
            s.append(eq_block(k, P, Q, True)); k += 1
files["03_crossing_law.obl"] = "".join(s)

# Step 4 (form), 32, 33, 44, 47: the turn fixes silent targets, moves other targets by a,
# is an involution, and the turn by the target moves every enabled actor a to a + x
s = ["# Steps 4, 32, 33, 46, 47: what a turn does, every actor and target on two other pairs\n", TWO, profiles()]
k = 0
for a in range(1, 16):
    for x in range(16):
        s.append(eq_block(k, turnexpr(a, turnexpr(a, f"v{x}")), f"v{x}", True)); k += 1  # involution
        s.append(eq_block(k, turnexpr(a, f"v{x}"), f"other(v{x}, v{a})", B2(a, x) == 1)); k += 1  # moves iff other
        s.append(eq_block(k, turnexpr(a, f"v{x}"), f"v{x}", B2(a, x) == 0)); k += 1  # fixes iff silent
files["04_turn.obl"] = "".join(s)

# Step 1 and 6: one other pair, its four profiles, comparison through produce, charge = other
PAIR = """model Pair {
  port [a, b]
  compare = [[0, 1], [1, 0]]
}
q0 = other(a, a)
qa = other(a, q0)
qb = other(b, q0)
qab = other(a, b)
read zero = q0
"""
s = ["# Steps 1 and 6: one other pair gives four profiles; produce(x, y) = B(x, y)(x + y) shows\n# which pairs are other; charge (fusion) is other on profiles with unit q0\n", PAIR]
P = {"q0": 0, "qa": 1, "qb": 2, "qab": 3}
def Bp(s_, t): return ((s_ & 1) & ((t >> 1) & 1)) ^ (((s_ >> 1) & 1) & (t & 1))
k = 0
for n1, m1 in P.items():
    for n2, m2 in P.items():
        s.append(eq_block(k, n1, n2, m1 == m2)); k += 1                           # four distinct profiles
        prod = (m1 ^ m2) if Bp(m1, m2) else 0
        name = [n for n, m in P.items() if m == prod][0]
        s.append(eq_block(k, f"produce({n1}, {n2})", name, True)); k += 1            # comparison
        fus = [n for n, m in P.items() if m == m1 ^ m2][0]
        s.append(eq_block(k, f"other({n1}, {n2})", fus, True)); k += 1             # fusion = other
files["01_four_distinctions_and_charge.obl"] = "".join(s)

# Step 24 / 43: order of other turns matters, of silent turns does not
s = ["# Steps 24 and 43: other turns do not commute; silent turns do\n", TWO, profiles()]
k = 0
for a in range(1, 16):
    for b in range(1, 16):
        for x in range(16):
            same = T2(a, T2(b, x)) == T2(b, T2(a, x))
            s.append(eq_block(k, turnexpr(a, turnexpr(b, f"v{x}")), turnexpr(b, turnexpr(a, f"v{x}")), same)); k += 1
files["24_order.obl"] = "".join(s)

# Step 7: the four Force answers on one fibre each
files["07_force_statuses.obl"] = """# Step 7: Force returns one of four statuses, the four subsets of {0, 1} attained on a fibre
model Bank {
  case [c0, c1, c2, c3]
}
read W = [0, 0, 1, 1]
read q_is = [1, 1, 0, 1]
read q_isnot = [0, 0, 1, 1]
read q_both = [0, 1, 0, 0]
# fibre W = 0 is {c0, c1}
prove force(W, 0, q_is, 1)
prove force(W, 0, q_isnot, 0)
prove force(W, 0, q_both, "free")
# fibre W = 2 is empty
prove force(W, 2, q_both, "infeasible")
"""

# Steps 8, 26, 28, 39: signed words. Bits are checked on a one-case bank: force(flat, 0, [s], v).
ONE = "model One {\n  case [c0]\n}\nread flat = [0]\n"
def sign_check(tag, wexpr, val):
    return f"word w_{tag} = {wexpr}\ns_{tag} = enact(w_{tag}, \"sign\")\nread r_{tag} = [s_{tag}]\nprove force(flat, 0, r_{tag}, {val})\n"
letters = {"I": (0, 0), "X": (1, 0), "Z": (0, 1), "J": (1, 1)}
def word_sign_of_product(seq):  # product of real one-cell words X^x Z^z, sign of the result
    x, z, p = 0, 0, 0
    for L in seq:
        u, v = letters[L]
        p = (p + 2 * (z & u)) % 4
        x ^= u; z ^= v
    return p // 2
s = ["# Steps 8, 26, 28 and 39: signed words. XZ = -ZX, squares, the quaternion case, and the\n# cocycle: the sign of a product is associative and its antisymmetric part is the comparison\n", ONE]
for L in letters: s.append(f"word {L}1 = word(\"{L}\")\n")
k = 0
for A_ in letters:
    for B_ in letters:
        s.append(sign_check(k, f"enact({A_}1, {B_}1, I1)", word_sign_of_product([A_, B_]))); k += 1
for A_ in letters:
    for B_ in letters:
        for C_ in letters:
            s.append(sign_check(k, f"enact(enact({A_}1, {B_}1, I1), {C_}1, I1)", word_sign_of_product([A_, B_, C_]))); k += 1
            s.append(sign_check(k, f"enact({A_}1, enact({B_}1, {C_}1, I1), I1)", word_sign_of_product([A_, B_, C_]))); k += 1
s.append("word iX = word(\"iX\")\nword iZ = word(\"iZ\")\n")
s.append(sign_check(k, "enact(iX, iX, I1)", 1)); k += 1
s.append(sign_check(k, "enact(iZ, iZ, I1)", 1)); k += 1
s.append(sign_check(k, "enact(enact(iX, iZ, I1), enact(iX, iZ, I1), I1)", 1)); k += 1
s.append(sign_check(k, "enact(X1, X1, I1)", 0)); k += 1
s.append(sign_check(k, "enact(Z1, Z1, I1)", 0)); k += 1
s.append(sign_check(k, "enact(J1, J1, I1)", 1)); k += 1
files["08_signed_words.obl"] = "".join(s)

# Steps 10, 19, 30: covers = derive (with the language's constant) for every 2-column record on 4 cases
def col(m, n): return "[" + ", ".join(str((m >> i) & 1) for i in range(n)) + "]"
def covers(cols, q, n):
    for i in range(n):
        for j in range(n):
            if all(((c >> i) & 1) == ((c >> j) & 1) for c in cols) and ((q >> i) & 1) != ((q >> j) & 1): return False
    return True
s = ["# Steps 10, 19 and 30: a record recovers a question exactly when the question is derivable\n# from it by other and change; every two-column record and every question on four cases\n",
     "model Bank {\n  case [c0, c1, c2, c3]\n}\n"]
for m in range(16): s.append(f"read c{m} = {col(m, 4)}\n")
for a in range(16):
    for b in range(a, 16):
        for q in range(16):
            mode = "prove" if covers([a, b], q, 4) else "refute"
            s.append(f"{mode} covers([c{a}, c{b}], c{q})\n{mode} derive([c{a}, c{b}], c{q})\n")
files["10_30_recover_derive.obl"] = "".join(s)

# Step 21 and 29: cost is the number of paid crossings; the bank already holds the constant
def mc(f, n):
    N = 1 << n; full = (1 << N) - 1
    inputs = [sum(1 << c for c in range(N) if (c >> i) & 1) for i in range(n)]
    def span(gens):
        S = {0}
        for g in gens: S |= {s_ ^ g for s_ in S}
        return S
    base = inputs + [full]
    level = [tuple(base)]
    for k in range(0, 4):
        for gens in level:
            if f in span(gens): return k
        nxt = []
        for gens in level:
            A = span(gens)
            for a_ in A:
                for b_ in A:
                    nxt.append(gens + (a_ & b_,))
        level = list({tuple(sorted(set(g))): g for g in nxt}.values())
    return 99
for n in (2, 3):
    N = 1 << n
    s = [f"# Step 21 and 29: every function of {n} inputs, built with its least number of paid crossings\n",
         "model Bank {\n  case [" + ", ".join(f"c{i}" for i in range(N)) + "]\n}\n"]
    ins = [sum(1 << c for c in range(N) if (c >> i) & 1) for i in range(n)]
    for i, m in enumerate(ins): s.append(f"read x{i} = {col(m, N)}\n")
    X = "[" + ", ".join(f"x{i}" for i in range(n)) + "]"
    for f in range(1 << N):
        c = mc(f, n)
        s.append(f"read f{f} = {col(f, N)}\nprove build({X}, [f{f}], {c})\n")
        if c > 0: s.append(f"refute build({X}, [f{f}], {c - 1})\n")
    files[f"21_cost_{n}inputs.obl"] = "".join(s)

# Step 35, 36, 37, 38: communication, one-way message, conservation, gauge loops
files["35_38_communication_conservation_gauge.obl"] = """# Steps 35 to 38: communication, message, conservation and gauge as recovery judgments
model Bank {
  case [c0, c1, c2, c3, c4, c5, c6, c7]
}
# 35: A holds x, B holds y; their XOR is forced only jointly
read x = [0, 1, 0, 1, 0, 1, 0, 1]
read y = [0, 0, 1, 1, 0, 0, 1, 1]
read xy = [0, 1, 1, 0, 0, 1, 1, 0]
prove covers([x, y], xy)
refute covers([x], xy)
refute covers([y], xy)
# 37: a non-injective update u keeps every distinction only with a transcript of size = largest fibre (2)
read u = [0, 0, 1, 1, 0, 0, 1, 1]
read t = [0, 1, 0, 1, 0, 1, 0, 1]
read state0 = [0, 1, 0, 1, 0, 1, 0, 1]
read state1 = [0, 0, 1, 1, 0, 0, 1, 1]
read state2 = [0, 0, 0, 0, 1, 1, 1, 1]
read hi = [0, 0, 0, 0, 1, 1, 1, 1]
refute covers([u, hi], state0)
prove covers([u, hi, t], state0)
# 38: edge labels on a triangle (cases = the 8 labellings); the Wilson loop recovers the gauge class
read e01 = [0, 1, 0, 1, 0, 1, 0, 1]
read e12 = [0, 0, 1, 1, 0, 0, 1, 1]
read e02 = [0, 0, 0, 0, 1, 1, 1, 1]
read loop = [0, 1, 1, 0, 1, 0, 0, 1]
read gauge_class = GAUGE
prove covers(loop, gauge_class)
prove covers(gauge_class, loop)
refute covers(e01, gauge_class)
refute covers([e01, e12], gauge_class)
"""
# Step 31: identity. A and B have the same comparison row (both touch only C); the language gives
# them the same profile, so no comparison can recover which of the two is which. C differs.
files["31_identity.obl"] = """# Step 31: a name survives comparison exactly when no other port has the same row
model Star {
  port [A, B, C]
  compare = [[0, 0, 1], [0, 0, 1], [1, 1, 0]]
}
q0 = other(A, A)
read zero = q0
d_ab = other(A, B)
d_ac = other(A, C)
read r_ab = d_ab
read r_ac = d_ac
prove force(zero, 0, r_ab, 0)
refute force(zero, 0, r_ac, 0)
read which = [0, 1, 0]
read seen_A = A
refute covers(seen_A, which)
"""
# gauge class of each labelling (bit0 = e01, bit1 = e12, bit2 = e02), computed as orbits under
# adding g(x) + g(y) on every edge, numbered by first appearance
edges = [(0, 1), (1, 2), (0, 2)]
def act(lab, g):
    out = lab
    for i, (x_, y_) in enumerate(edges):
        if ((g >> x_) & 1) ^ ((g >> y_) & 1): out ^= 1 << i
    return out
orbit_of = {}
reps = []
for lab in range(8):
    o = frozenset(act(lab, g) for g in range(8))
    if o not in reps: reps.append(o)
    orbit_of[lab] = reps.index(o)
files["35_38_communication_conservation_gauge.obl"] = files["35_38_communication_conservation_gauge.obl"].replace(
    "GAUGE", "[" + ", ".join(str(orbit_of[l]) for l in range(8)) + "]")
# Step 56: a firing (produce) adds only a sum, so the start fixes the frame; the first pair stays
# three meanings; a mutually other five fills all fifteen meanings of two pairs in one round
s = ["# Step 56: produce(x, y) = B(x, y)(x + y) adds only sums of what exists, on two other pairs.\n"
     "# From the first pair the world stays {a, b, a + b}; a mutually other five fills all fifteen meanings\n", TWO, profiles()]
k = 0
for x in range(16):
    for y in range(16):
        s.append(eq_block(k, f"produce(v{x}, v{y})", f"v{x ^ y if B2(x, y) else 0}", True)); k += 1
for x in (1, 2, 3):
    for y in (1, 2, 3):
        for m in range(4, 16):
            s.append(eq_block(k, f"produce(v{x}, v{y})", f"v{m}", False)); k += 1   # never leaves the pair
FIVE = [1, 2, 7, 11, 15]
assert all(B2(a, b) for a in FIVE for b in FIVE if a != b)
wit = {m: f"v{m}" for m in FIVE}
for i, a in enumerate(FIVE):
    for b in FIVE[i + 1:]:
        wit.setdefault(a ^ b, f"produce(v{a}, v{b})")
assert sorted(wit) == list(range(1, 16))
for m in range(1, 16):
    s.append(eq_block(k, f"v{m}", wit[m], True)); k += 1                             # every meaning reached
files["56_start_fixes_pairs.obl"] = "".join(s)
# Step 65: one named cell forces the other. On two pairs, for each of the 20 planes {a, b, a + b},
# exactly three nonzero meanings are silent to it (produce gives nothing), and they form a plane.
# In step 59's world (u = p1, v = p2, t = v7, W = p4) the complement of the start pair is the ledger.
s = ["# Step 65: a named cell forces its complement. Silence is produce(x, y) = nothing.\n"
     "# For each of the 20 planes on two pairs, exactly three meanings are silent to it, and they form a plane.\n", TWO, profiles()]
k = 0
planes = sorted({tuple(sorted((a, b, a ^ b))) for a in range(1, 16) for b in range(1, 16) if B2(a, b)})
assert len(planes) == 20
for (a, b, c) in planes:
    comp = [m for m in range(1, 16) if not B2(a, m) and not B2(b, m)]
    assert len(comp) == 3 and comp[0] ^ comp[1] == comp[2] and B2(comp[0], comp[1])
    for m in range(1, 16):
        sil = m in comp
        s.append(eq_block(k, f"other(produce(v{a}, v{m}), produce(v{b}, v{m}))", "v0", sil)); k += 1
        if not sil:
            s.append(eq_block(k, f"produce(v{a}, v{m})", "v0", B2(a, m) == 0)); k += 1
# the ledger: t + u + v = p3 and W = p4 span the complement of the start pair {p1, p2}
s.append(eq_block(k, "other(v7, v3)", "v4", True)); k += 1
for m in (4, 8, 12):
    s.append(eq_block(k, f"produce(v1, v{m})", "v0", True)); k += 1
    s.append(eq_block(k, f"produce(v2, v{m})", "v0", True)); k += 1
files["65_cells_forced.obl"] = "".join(s)

for name, text in files.items():
    open(os.path.join(OUT, name), "w").write(text)
print({n: t.count("prove ") + t.count("refute ") for n, t in files.items()})
