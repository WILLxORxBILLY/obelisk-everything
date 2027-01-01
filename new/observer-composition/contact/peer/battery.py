"""The native acceptance battery: does the independent four-mark contact model embed in the actual fixtures?
(my code, Jan 1 2027). Usage: python3 -I battery.py [--write]
Parts: A the rank-eight 7 -> 39 -> 103 -> 71 -> 7 selection; B PairFold (Blueprint 15/16, cube chart); C the rank-six
twins' hit 7 -> 39 with R; D the actors of Report 19's 512-phase transport.
Inputs, read as data from pinned peer files (no peer code is run):
 - the rank-eight comparison columns J8 = (22,41,73,134,97,146,148,104), least-significant-bit first, and the two
   resident sets E (bit axes) and U (14,13,11,7,16,32,64,128): Origin REPORT-57.md at 2b239121;
 - the e-block of the native table in Origin next/Actual8.obl at 2b239121 (checked equal to J8 below);
 - the square, its targets x = 7, y = 39 and held pair R = {3, 35}: Origin REPORT-58.md at 2b239121.
The signed structure of a real charge algebra on this chart is a quadratic refinement q of the comparison form
(g_p^2 = (-1)^q(p), q(a+b) = q(a)+q(b)+B(a,b)); the 256 refinements are q_c(p) = sum c_i p_i + (J-edges inside p)."""
import sys; sys.dont_write_bytecode = True
import os, itertools, json, subprocess, re
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE); sys.path.insert(0, os.path.join(HERE, '..', 'checks'))
import numpy as np
import clifford as c
import obl_eval2 as ev
ROOT = os.path.dirname(os.path.dirname(HERE)); ORIGIN = '2b239121e8c720454ac3caf33610ecc093173ab5'
ok_all = True; out = {}
def report(name, cond, extra=""):
    global ok_all
    ok_all &= bool(cond); print(f"{'PASS' if cond else 'FAIL'}  {name}{(': ' + extra) if extra else ''}")
J8 = [22, 41, 73, 134, 97, 146, 148, 104]
Jm = [[J8[j] >> i & 1 for j in range(8)] for i in range(8)]
# ---- 0. the pinned sources say what this script assumes ----
def blob(path): return subprocess.run(['git', 'cat-file', 'blob', f'{ORIGIN}:{path}'], cwd=ROOT, capture_output=True, text=True, check=True).stdout
r57, r58, a8 = blob('new/relational-origin/REPORT-57.md'), blob('new/relational-origin/REPORT-58.md'), blob('new/relational-origin/next/Actual8.obl')
ports = [p.strip() for p in re.search(r'port \[(.*?)\]', a8).group(1).split(',')]
D = json.loads(re.search(r'compare = (\[\[.*?\]\])', a8).group(1)); ei = [ports.index(f'e{i}') for i in range(8)]
report("pinned sources: REPORT-57 states J8 and the U frame; REPORT-58 states x = 7, y = 39, R = {3,35}; the e-block of Actual8.obl's native table is J8",
       '$J_8=(22,41,73,134,97,146,148,104)$' in r57 and '14,13,11,7' in r57 and '$x=7,y=39$' in r58 and '$R=\\{3,35\\}$' in r58
       and [sum(D[ei[j]][ei[i]] << j for j in range(8)) for i in range(8)] == J8)
def B(x, y):
    """the comparison x^T J8 y over F2"""
    acc = 0
    for i in range(8):
        if x >> i & 1: acc ^= J8[i]
    return bin(acc & y).count('1') % 2
T = lambda a, x: x ^ a if B(a, x) else x
E_res = [1 << i for i in range(8)]; U_res = [14, 13, 11, 7, 16, 32, 64, 128]
# ---- 1. the square ----
sq = [(7, 39)]; x, y = 7, 39; acts = []
for v in (64, 32, 64, 32):
    assert B(v, y) == 1; x, y = y, T(v, y); sq.append((x, y)); acts.append(v)
report("the actual square: starting from the hit (7, 39), residents 64, 32, 64, 32 act effectively and return to (7, 39) through 103 and 71; 32 and 64 are mutually silent (commuting turns)",
       [p[1] for p in sq] == [39, 103, 71, 7, 39] and B(32, 64) == 0 and B(3, 35) == 1 and 32 in E_res and 32 in U_res and 64 in E_res and 64 in U_res)
# ---- 2. receipts with four independent grades, and their cross matrices ----
receipts = {'(7,39)': (7, 39), '(39,103)': (39, 103), '(103,71)': (103, 71), '(71,7)': (71, 7), 'R=(3,35)': (3, 35)}
def rank(vs):
    rows = list(vs); rk = 0
    for bit in range(8):
        piv = next((r for r in rows if r >> bit & 1), None)
        if piv is None: continue
        rows = [r ^ piv if r >> bit & 1 else r for r in rows if r != piv]; rk += 1
    return rk
pairs = {}
for (n1, (p, q)), (n2, (r, s)) in itertools.combinations(receipts.items(), 2):
    rk = rank([p, q, r, s]); M = (B(p, r), B(p, s), B(q, r), B(q, s))
    cls = None if rk < 4 else 'commute' if M == (0, 0, 0, 0) else 'anticommute' if M == (1, 1, 1, 1) else 'noncommuting'
    pairs[f'{n1} & {n2}'] = {'rank': rk, 'M': M, 'class': cls, 'native actor comparison': B(p ^ q, r ^ s)}
indep = {k: v for k, v in pairs.items() if v['rank'] == 4}
report("receipts: the four receipts of the square span only three dimensions together with each other; four independent grades need the held pair R with a receipt of actor 64",
       sorted(indep) == ['(39,103) & R=(3,35)', '(71,7) & R=(3,35)'], "; ".join(f"{k}: rank {v['rank']}, M = {''.join(map(str, v['M']))}, class {v['class']}" for k, v in pairs.items()))
out['pairs'] = {k: {**v, 'M': ''.join(map(str, v['M']))} for k, v in pairs.items()}
# ---- 3. signed structures ----
def q_c(cvec, p): return (sum(cvec[i] for i in range(8) if p >> i & 1) + sum(Jm[i][j] for i in range(8) for j in range(i) if p >> i & 1 and p >> j & 1)) % 2
refs = list(itertools.product((0, 1), repeat=8))
assert all(q_c(cv, a ^ b) == (q_c(cv, a) + q_c(cv, b) + B(a, b)) % 2 for cv in refs[:16] for a in range(0, 256, 7) for b in range(0, 256, 11))
versions = [7, 39, 103, 71, 3, 35]
def involutive_parents(cv): return all(q_c(cv, v) == 0 for v in versions)
uniform = {w: [cv for cv in refs if len({q_c(cv, r) for r in res}) == 1] for w, res in (('E', E_res), ('U', U_res))}
good = [cv for cv in refs if involutive_parents(cv)]
report("signed structures: a hit x -> x+v always gives q(x+v) = q(x) + q(v) + 1, so the two versions of a hit have equal squares exactly when the actor is odd (q(v) = 1)",
       all(q_c(cv, x ^ v) == (q_c(cv, x) + q_c(cv, v) + 1) % 2 for cv in refs for (x, _), v in zip(sq, acts)))
report("signed structures: exactly two refinements give all residents one square in E (all even, all odd), and the same two in U",
       sorted(uniform['E']) == sorted(uniform['U']) == [(0,) * 8, (1,) * 8])
sq_of = {name: {w: [q_c(cv, v) for v in versions] for w, cv in (('all residents even', (0,) * 8), ('all residents odd', (1,) * 8))} for name in ['q']}
report("countermodel: under both resident-uniform structures the actual versions 7, 39, 103, 71, 3, 35 are not all involutions: with residents even, each hit joins an even and an odd version; with residents odd, every version is odd (g^2 = -1)",
       [q_c((0,) * 8, v) for v in versions] == [0, 1, 0, 1, 1, 0] and [q_c((1,) * 8, v) for v in versions] == [1, 1, 1, 1, 1, 1],
       f"q(7,39,103,71,3,35) = {[q_c((0,)*8, v) for v in versions]} (residents even), {[q_c((1,)*8, v) for v in versions]} (residents odd)")
report("the structures that do make all six actual versions involutions exist (q(32) = q(64) = 1, q(7) = q(3) = 0) but none gives all residents one square: they tell residents apart by their square",
       len(good) > 0 and not any(cv in uniform['E'] or cv in uniform['U'] for cv in good) and all(q_c(cv, 32) == 1 and q_c(cv, 64) == 1 for cv in good),
       f"{len(good)} of 256")
ones = {c_: sum(q_c(cv, p_) for p_ in range(256)) for c_, cv in (('even', (0,) * 8), ('odd', (1,) * 8))}
arf = {cv: sum(q_c(cv, p_) for p_ in range(256)) for cv in refs}
report("both resident-uniform structures have Arf invariant 0 (q = 1 on 120 of 256 profiles), like 136 of the 256 refinements, so the chart's own symmetries do not prefer either; native judgments read only profiles and the comparison, never q",
       ones == {'even': 120, 'odd': 120} and sum(1 for v in arf.values() if v == 120) == 136 and sum(1 for v in arf.values() if v == 136) == 120)
out['refinements'] = {'uniform_E': [''.join(map(str, v)) for v in uniform['E']], 'uniform_U': [''.join(map(str, v)) for v in uniform['U']], 'involutive_versions': len(good)}
# ---- 4. exact algebra: the parent-sum lift of the actual hit (7,39) ----
def chart(cv):
    om = [[Jm[i][j] for j in range(8)] for i in range(8)]
    ch = c.Chart(8, om)
    # generator squares: g_i^2 = (-1)^c_i; add the diagonal to the cocycle eps(S,T) += sum_i c_i S_i T_i
    diag = np.array([[sum(cv[i] for i in range(8) if S >> i & 1 and T_ >> i & 1) % 2 for T_ in range(256)] for S in range(256)], dtype=np.int8)
    ch.eps = (ch.eps + diag) % 2; ch.sgn = 1 - 2 * ch.eps.astype(np.int64)
    return ch
lift_ok = True; rows = []
for label, cv in (('residents even', (0,) * 8), ('residents odd', (1,) * 8), ('versions involutive', good[0])):
    ch = chart(cv)
    gx, gy = ch.mono(7), ch.mono(39)
    sqx, sqy = ch.mul(gx, gx)[0], ch.mul(gy, gy)[0]
    u = gx + gy; u2 = ch.mul(u, u)                                   # (sqrt2 u)^2 = 2 u^2
    rev = lambda A: np.array([A[S] * ch.sgn[S, S] for S in range(256)])   # g_S^{-1} = g_S / g_S^2 for a basis element
    ustar_u = ch.mul(np.array([u[S] * (1 if ch.mul(ch.mono(S), ch.mono(S))[0] == 1 else -1) for S in range(256)]), u)
    unit = np.count_nonzero(ustar_u[1:]) == 0 and ustar_u[0] == 2
    invol = np.count_nonzero(u2[1:]) == 0 and u2[0] == 2
    nil = np.count_nonzero(u2) == 0
    rows.append((label, int(sqx), int(sqy), 'u^2 = 0 (nilpotent)' if nil else f'u^2 = {u2[0]//2}' if np.count_nonzero(u2[1:]) == 0 else 'u^2 not scalar', 'unitary' if unit else 'not unitary'))
    if label == 'residents even': lift_ok &= nil and not unit and (sqx, sqy) == (1, -1)
    if label == 'residents odd': lift_ok &= unit and u2[0] == -2 and (sqx, sqy) == (-1, -1)
    if label == 'versions involutive': lift_ok &= unit and invol and (sqx, sqy) == (1, 1)
report("exact algebra (256-dimensional charge algebra on J8): the real lift (g_7 + g_39)/sqrt2 of the actual hit is nilpotent when residents are even, a unitary square root of -1 when residents are odd, and a unit involution only under a resident-distinguishing structure",
       lift_ok, "; ".join(f"{r[0]}: g_7^2 = {r[1]}, g_39^2 = {r[2]}, {r[3]}, {r[4]}" for r in rows))
# ---- 4a. under the declared charge a single actual contact already contains the scalar -1 ----
chd = chart((1,) * 8); u = chd.mono(7) + chd.mono(39)
els = set(); cur = (chd.mono(0), 0)
for k in range(8):
    A, e = cur; key = (e, tuple(int(x) for x in A))
    if key in els: break
    els.add(key); B2 = chd.mul(A, u); e2 = e + 1
    while e2 >= 2 and np.all(B2 % 2 == 0): B2 //= 2; e2 -= 2
    cur = (B2, e2)
has_minus = (0, tuple(int(x) for x in -chd.mono(0))) in els
report("under Blueprint 16's declared charge (every axis odd), the single actual contact (g_7 + g_39)/sqrt2 generates a group of order 4 containing -1, so the cover's 'trivial kernel with at most one edge' (B3) does not hold for actual receipts there",
       len(els) == 4 and has_minus)
# ---- 4b. the commutator of the two actual independent lifts, in the full algebra ----
ch = chart(good[0]); Uv = ch.mono(3) + ch.mono(35); Vv = ch.mono(39) + ch.mono(103)
K = ch.mul(ch.mul(ch.mul(Uv, Vv), Uv), Vv)                           # 4 UVUV
central = all(np.array_equal(ch.mul(K, ch.mono(1 << i)), ch.mul(ch.mono(1 << i), K)) for i in range(8))
report("the comparison form J8 is nondegenerate (rank 8), so the centre is scalar; the actual lifts of R and (39,103) have a non-scalar, non-central commutator: their conjugations do not commute although the native actor comparison is 0",
       rank([sum(Jm[i][j] << j for j in range(8)) for i in range(8)]) == 8 and np.count_nonzero(K[1:]) > 0 and not central)
# ---- 5. the abstract embedding of the disjoint-contact witness ----
emb = [(p1, p3) for p1 in range(256) for p3 in range(256)
       if rank([p1, 32, p3, 64]) == 4 and all(B(a, b) for a, b in itertools.combinations([p1, p1 ^ 32, p3, p3 ^ 64], 2))]
actual = [(p1, p3) for p1, p3 in emb if {p1, p1 ^ 32} <= set(versions) and {p3, p3 ^ 64} <= set(versions)]
report("as profiles alone, the independent four-mark witness embeds: parents p1, p1+32, p3, p3+64 with all six comparisons 1 and full rank; but no embedding uses only actual retained versions",
       len(emb) > 0 and actual == [], f"{len(emb)} ordered embeddings (p1, p3); {len(actual)} with actual versions")
out['embeddings'] = {'profile_level': len(emb), 'with_actual_versions': len(actual)}
# ---- 6. native replay ----
JM = json.dumps([[Jm[i][j] for j in range(8)] for i in range(8)]).replace(' ', '')
prof = lambda v: '[' + ','.join(str(v >> i & 1) for i in range(8)) + ']'
prog = ["# Square8.obl - new code (Jan 1 2027). The rank-eight chart J8 of Origin REPORT-57 (2b239121); ports are the bit axes.",
        "model Rank8 {", "  port [" + ", ".join(f"e{i} = {prof(1 << i)}" for i in range(8)) + "]", f"  compare = {JM}", "}",
        "p3 = other(e0,e1)", "p7 = other(p3,e2)", "r32 = e5", "r64 = e6", "p35 = other(p3,r32)",
        "p39 = turn(r32, p7)", "p103 = turn(r64, p39)", "p71 = turn(r32, p103)", "p7b = turn(r64, p71)",
        "case one32 = [r32]", "read s = compare(r64, one32)      # the two residents compared",
        "prove force(s, 0, s, 0)", "refute force(s, 1, s, 1)"]
for nm, a, b in (('h1', 'r64', 'p39'), ('h2', 'r32', 'p103'), ('h3', 'r64', 'p71'), ('h0', 'r32', 'p7'), ('hR', 'p3', 'p35')):
    prog += [f"case d_{nm} = [{b}]", f"read {nm} = compare({a}, d_{nm})", f"prove force({nm}, 1, {nm}, 1)", f"refute force({nm}, 0, {nm}, 0)"]
prog += ["case back = [p7b]", "read ret = compare(e0, back)   # e0 reads bit pattern of 7 through J8"]
for nm, a, b in (('m1', 'p3', 'p39'), ('m2', 'p3', 'p103'), ('m3', 'p35', 'p39'), ('m4', 'p35', 'p103')):
    prog += [f"case c_{nm} = [{b}]", f"read {nm} = compare({a}, c_{nm})"]
prog += ["case one64 = [r64]", "read act = compare(r32, one64)"]
text = "\n".join(prog) + "\n"
path = os.path.join(HERE, 'native', 'Square8.obl')
if '--write' in sys.argv: open(path, 'w').write(text)
report("native/Square8.obl is exactly the generated program", os.path.exists(path) and open(path).read() == text)
p = ev.Prog(text); res = p.run(); bad = [r for r in res if r[2] is not True]
envp = lambda n: int(''.join(map(str, p.env[n][1]))[::-1], 2)
Mn = tuple(p.env[k][1][0] for k in ('m1', 'm3', 'm2', 'm4'))   # order (3,39), (35,39), (3,103), (35,103), as in the exact tuple
report("native replay: the square's five hits and the silence of 32 and 64 hold as .obl judgments; native turns return 7; the four native parent comparisons of R and (39,103) equal the exact M",
       not bad and len(res) == 12 and envp('p39') == 39 and envp('p103') == 103 and envp('p71') == 71 and envp('p7b') == 7 and Mn == pairs['(39,103) & R=(3,35)']['M'] and p.env['act'][1] == [0],
       f"{len(res) - len(bad)} of {len(res)} judgments hold; native M = {''.join(map(str, Mn))}")

# ================= B. PairFold on the cube chart (Blueprint 15/16 at 5bcfdd53) =================
def blob_at(commit, path): return subprocess.run(['git', 'cat-file', 'blob', f'{commit}:{path}'], cwd=ROOT, capture_output=True, text=True, check=True).stdout
b16 = blob_at('5bcfdd53d1f7b4521da4d7f73e17d8ff9bcbcbcc', 'new/blueprint-aperture/REPORT-16.md')
cube = all(Jm[i][j] == int((i ^ j) in (1, 2, 4)) for i in range(8) for j in range(8))
report("pinned source: Blueprint 16 states the cube chart (B_ij = 1 when i xor j is 1, 2 or 4), the charge 'parity of occupied vertices plus occupied edges', and PairFold's actors 3 and 12; J8 is that cube chart",
       'Charge $q$ is parity of occupied vertices plus occupied edges' in b16 and 'actor 3 for one and 12 for zero' in b16 and cube)
pf = {'actor 3 on tap 1': (3, 1), 'actor 12 on tap 4': (12, 4)}
rec = {k: (x, T(a, x)) for k, (a, x) in pf.items()}
(p_, q_), (r_, s_) = rec['actor 3 on tap 1'], rec['actor 12 on tap 4']
Mpf = (B(p_, r_), B(p_, s_), B(q_, r_), B(q_, s_))
declared = (1,) * 8                      # Blueprint 16's charge = every axis odd = my 'residents odd'
report("PairFold: actor 3 on tap 1 leaves receipt (1,2) and actor 12 on tap 4 leaves (4,8): four independent axes; their cross matrix is 1001, mixed, so the literal lifts do not commute; the native actor comparison B(3,12) is 0",
       (p_, q_, r_, s_) == (1, 2, 4, 8) and Mpf == (1, 0, 0, 1) and B(3, 12) == 0)
report("PairFold signed structure: under Blueprint 16's declared charge the four parents are odd (g^2 = -1); under the residents-even structure they are involutions and (g_1 + g_2)/sqrt2 is a unit involution, because the actors 3 and 12 are odd there",
       [q_c(declared, v) for v in (1, 2, 4, 8)] == [1, 1, 1, 1] and [q_c((0,) * 8, v) for v in (1, 2, 4, 8)] == [0, 0, 0, 0] and q_c((0,) * 8, 3) == 1 and q_c((0,) * 8, 12) == 1)
out['pairfold'] = {'receipts': [[p_, q_], [r_, s_]], 'M': ''.join(map(str, Mpf)), 'class': 'noncommuting'}
# ================= C. the rank-six twins (REPORT-57) =================
J6 = [36, 20, 11, 4, 2, 1]
def B6(x, y):
    acc = 0
    for i in range(6):
        if x >> i & 1: acc ^= J6[i]
    return bin(acc & y).count('1') % 2
rank6 = lambda vs: rank(vs)
hit6 = B6(32, 7) == 1 and (7 ^ 32) == 39 and B6(3, 35) == B6(3, 32)
report("rank six: the same hit 7 -> 39 by resident 32; together with R = (3,35) its receipts span only three dimensions, so no independent four-mark witness can be formed there",
       hit6 and rank6([7, 39, 3, 35]) == 3, f"B6(32,7) = {B6(32, 7)}, B6(3,35) = {B6(3, 35)}")
# ================= D. Report 19's 512-phase transport actors =================
cols10 = [36, 20, 11, 4, 2, 1, 128, 64, 512, 256]
def B10(x, y):
    acc = 0
    for i in range(10):
        if x >> i & 1: acc ^= cols10[i]
    return bin(acc & y).count('1') % 2
r19 = blob_at('4c81047f170bcc0ee74dfa3381156a393cdfd3c2', 'new/fork-beal/after/joint/REPORT.md')
acts19 = [140, 538, 553, 708, 884]
report("pinned source: Report 19 states the ten-column form (36,20,11,4,2,1,128,64,512,256) and the five mutually silent transport actors 140, 538, 553, 708, 884; they are mutually silent in that form",
       '$(36,20,11,4,2,1,128,64,512,256)$' in r19 and '$140,538,553,708,884$' in r19 and all(B10(a, b) == 0 for a, b in itertools.combinations(acts19, 2))
       and all(cols10[j] >> i & 1 == cols10[i] >> j & 1 for i in range(10) for j in range(10)))
def rank10(vs):
    rows = list(vs); rk = 0
    for bit in range(10):
        piv = next((r for r in rows if r >> bit & 1), None)
        if piv is None: continue
        rows = [r ^ piv if r >> bit & 1 else r for r in rows if r != piv]; rk += 1
    return rk
amb = {}
for a, b in itertools.combinations(acts19, 2):
    tally = {'commute': 0, 'anticommute': 0, 'noncommuting': 0}
    Pa = [p for p in range(1024) if B10(p, a)]; Pb = [r for r in range(1024) if B10(r, b)]
    for p in Pa[::7]:
        for r in Pb[::7]:
            if rank10([p, a, r, b]) < 4: continue
            M = (B10(p, r), B10(p, r ^ b), B10(p ^ a, r), B10(p ^ a, r ^ b))
            tally['commute' if M == (0, 0, 0, 0) else 'anticommute' if M == (1, 1, 1, 1) else 'noncommuting'] += 1
    amb[f'{a},{b}'] = tally
report("512-phase transport: the fixture exposes the actors but not their parent receipts; for every pair of the five actors, parent factorizations of all three classes exist (commute, anticommute, noncommuting), so the class of the literal lifts is not determined by the fixture (sampled every 7th parent, exact comparisons)",
       all(all(v[k] > 0 for k in v) for v in amb.values()), "; ".join(f"({k}): {v['commute']}/{v['anticommute']}/{v['noncommuting']}" for k, v in amb.items()))
out['transport512'] = amb

jpath = os.path.join(HERE, 'battery.json')
if '--write' in sys.argv: json.dump(out, open(jpath, 'w'), indent=1, sort_keys=True)
report("battery.json is exactly the recomputed data", os.path.exists(jpath) and json.load(open(jpath)) == json.loads(json.dumps(out, sort_keys=True)))
print("PASS" if ok_all else "FAIL")
