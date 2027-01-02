"""Build Common_15_Kept.obl: completion by a law that singles out nothing, on every disagreeing three-bit link whose end
depends on the order (symmetry law, part 4; closure/symmetry/SYMMETRY-LAW.md).  Written without the Framework session's code.
Link (closure/midnight premises P1 to P5): cases {0,1}^3; a question is a nonzero parity; supports A, B are nonempty sets of
cases with no case in common.  A send from S to R on a half-space H (the cases giving one answer to one question) is a move
when S lies in H and R meets H; it is productive when R does not already lie in H; it makes R into R & H.  Sends made at once:
each receiver keeps the cases that fit all of its sends; the step is refused if a side would keep none.
Symmetries (premise S), found here as all permutations of the 8 cases that carry the 14 half-spaces to half-spaces (the affine
group, 1,344), optionally with the exchange of the two roles.  Variants: full (affine x roles), affine, linear x roles
(those that fix case 0), translations x roles.
A law singles out nothing when it commutes with every symmetry.  kept = some end is fixed by every symmetry that fixes the
state.  nf = some law that singles out nothing completes: it makes a union of orbits of productive sends at once, the step is
not refused, and from there the same holds, down to a state with no productive send.  lab = with one end of a least end orbit
supplied as a label (the symmetries must then fix it too), such a law completes.
Writes Common_15_Kept.obl and replay.json.  One model; no reserved or retired names."""
import itertools, json, collections, sys
sys.setrecursionlimit(10000)
ask = lambda q, x: bin(q & x).count('1') & 1
HALF = [sum(1 << x for x in range(8) if ask(q, x) == v) for q in range(1, 8) for v in (0, 1)]
HS = set(HALF); assert len(HS) == 14
def img(p, m): return sum(1 << p[x] for x in range(8) if m >> x & 1)
AFF = [p for p in itertools.permutations(range(8)) if all(img(p, h) in HS for h in HALF)]
assert len(AFF) == 1344
LIN = [p for p in AFF if p[0] == 0]; TRA = [p for p in AFF if all(p[x] ^ x == p[0] for x in range(8))]
assert len(LIN) == 168 and len(TRA) == 8
def sends(s):
    A, B = s; out = []
    for d, S, R in ((0, A, B), (1, B, A)):
        for h in HALF:
            if S & ~h == 0 and R & h and R & ~h & 255: out.append((d, h))
    return out
def step(s, U):
    A, B = s
    for d, h in U:
        if d == 0: B &= h
        else: A &= h
    return None if not A or not B else (A, B)
TM = {}
def ends(s):
    if s not in TM:
        m = sends(s); TM[s] = frozenset([s]) if not m else frozenset().union(*(ends(step(s, [x])) for x in m))
    return TM[s]
class Sym:
    def __init__(self, perms, roles):
        self.G = [(p, r) for p in perms for r in ((0, 1) if roles else (0,))]; self.nf = {}; self.nfl = {}
        self.I = [[img(p, m) for m in range(256)] for p, _ in self.G]
    def act(self, k, s):
        a, b = self.I[k][s[0]], self.I[k][s[1]]
        return (b, a) if self.G[k][1] else (a, b)
    def actm(self, k, m):
        d, h = m; return (d ^ self.G[k][1], self.I[k][h])
    def stab(self, s): return [k for k in range(len(self.G)) if self.act(k, s) == s]
    def orbs(self, items, H):
        seen, out = set(), []
        for m in items:
            if m in seen: continue
            o = frozenset(self.actm(k, m) for k in H) | {m}; seen |= o; out.append(o)
        return out
    def kept(self, s):
        H = self.stab(s); return any(all(self.act(k, e) == e for k in H) for e in ends(s))
    def NF(self, s, lab=None):
        memo = self.nf if lab is None else self.nfl
        key = s if lab is None else (s, lab)
        if key in memo: return memo[key]
        pr = sends(s); ok = not pr
        if pr:
            H = [k for k in self.stab(s) if lab is None or self.act(k, lab) == lab]
            O = self.orbs(pr, H)
            for n in range(1, len(O) + 1):
                for c in itertools.combinations(O, n):
                    t = step(s, frozenset().union(*c))
                    if t is not None and t != s and self.NF(t, lab): ok = True; break
                if ok: break
        memo[key] = ok; return ok
    def least_end_orbit(self, s):
        H = self.stab(s); T = sorted(ends(s)); seen, out = set(), []
        for e in T:
            if e in seen: continue
            o = {self.act(k, e) for k in H} | {e}; seen |= o; out.append(o)
        k = min(len(o) for o in out); return k, [o for o in out if len(o) == k], len(out)
V = {'F': Sym(AFF, True), 'A': Sym(AFF, False), 'L': Sym(LIN, True), 'T': Sym(TRA, True)}
SUP = range(1, 256)
cases = [(A, B) for A in SUP for B in SUP if not A & B and len(ends((A, B))) > 1]
assert len(cases) == 5504
rows, names = [], []
for s in cases:
    r = {}
    for v, M in V.items():
        r['kept' + v] = int(M.kept(s)); r['nf' + v] = int(M.NF(s))
    F = V['F']; k, least, nob = F.least_end_orbit(s)
    r['lab'] = int(r['keptF'] or any(F.NF(s, e) for o in least for e in o))
    r['oneorb'] = int(not r['keptF'] and nob == 1)
    for b, n in ((1, 2), (2, 3), (3, 4), (4, 6), (5, 7)): r[f'lo{n}'] = int(not r['keptF'] and k == n)
    rows.append(r); names.append('p%d_%d' % s)
READS = ['keptF', 'nfF', 'keptA', 'nfA', 'keptL', 'nfL', 'keptT', 'nfT', 'lab', 'oneorb', 'lo2', 'lo3', 'lo4', 'lo6', 'lo7']
J_ = ['# Part 4 with the full symmetry (affine maps and the exchange of roles): a law that singles out nothing completes exactly',
      '#   when some end is kept.  Both kinds occur.',
      'prove force(one, 1, other(nfF, keptF), 0)',
      'prove covers([keptF], nfF)',
      'refute force(one, 1, keptF, 1)',
      'refute force(one, 1, keptF, 0)',
      '# The same without the exchange of roles.',
      'prove force(one, 1, other(nfA, keptA), 0)',
      '# Control 1, the linear maps and roles (336 maps): "only if" still holds, "if" fails (kept end, yet no completion).',
      'prove force(nfL, 1, keptL, 1)',
      'refute force(keptL, 1, nfL, 1)',
      'refute covers([keptL], nfL)',
      '# Fewer symmetries keep more: a kept end under the full set is kept under the linear maps, not the other way.',
      'prove force(keptF, 1, keptL, 1)',
      'refute force(keptL, 1, keptF, 1)',
      '# Control 2, translations and roles (16 maps): every such link has a kept end, and completes.',
      'prove force(one, 1, keptT, 1)',
      'prove force(one, 1, nfT, 1)',
      '# Part 5: where no end is kept, one end of a least orbit, supplied as a label, is enough to complete.',
      'prove force(one, 1, lab, 1)',
      '# Part 6: where no end is kept, the ends form one orbit in some links (equal weights forced) and several in others.',
      'refute force(nfF, 0, oneorb, 1)',
      'refute force(nfF, 0, oneorb, 0)',
      '# The least end orbit where no end is kept is 2, 3, 4, 6 or 7 (log2 of it is the least supplied name).',
      'prove force(nfF, 0, other(other(other(other(lo2, lo3), lo4), lo6), lo7), 1)',
      'refute force(nfF, 0, lo2, 0)',
      'refute force(nfF, 0, lo7, 0)']
hdr = ['# Completion by a law that singles out nothing, on a shared link (symmetry law, part 4).  Agent-written, 2027-01-02.  Generated by gen17.py.',
       '# Eight words only.  One model.  Cases p<A>_<B>: the 5,504 pairs of supports on three bits with no case in common whose end',
       '#   depends on the order (A, B as bitmasks of the cases).  Sends as in closure/midnight (P1 to P5); sends made at once are',
       '#   refused if a side would keep no case.  Symmetries: F = affine maps and the exchange of roles (2,688); A = affine maps (1,344);',
       '#   L = linear maps and roles (336); T = translations and roles (16).  keptX = some end is fixed by every X-symmetry that fixes',
       '#   the pair; nfX = some law that singles out nothing (under X) completes, making unions of orbits of sends at once.',
       '#   lab = with one end of a least F-orbit supplied, such a law completes; oneorb = no kept end and all ends in one F-orbit;',
       '#   lo<n> = no kept end and the least F-orbit of ends has n ends.']
def line(k): return f'read {k} = [' + ','.join(str(r[k]) for r in rows) + ']'
txt = '\n'.join(hdr + ['model Kept { case [' + ', '.join(names) + '] }', 'read one = [' + ','.join('1' for _ in rows) + ']'] + [line(k) for k in READS] + J_) + '\n'
open('Common_15_Kept.obl', 'w').write(txt)
json.dump({'cases': names, 'rows': rows}, open('replay.json', 'w'), indent=0)
C = lambda f: sum(1 for r in rows if f(r))
print(len(rows), 'cases;', sum(1 for j in J_ if not j.startswith('#')), 'judgments')
print('full: kept', C(lambda r: r['keptF']), 'no kept', C(lambda r: not r['keptF']), 'no completion', C(lambda r: not r['nfF']))
print('affine: kept', C(lambda r: r['keptA']), 'no completion', C(lambda r: not r['nfA']))
print('linear: kept', C(lambda r: r['keptL']), 'no kept', C(lambda r: not r['keptL']), 'no completion', C(lambda r: not r['nfL']),
      'kept yet no completion', C(lambda r: r['keptL'] and not r['nfL']))
print('translations: kept', C(lambda r: r['keptT']), 'no completion', C(lambda r: not r['nfT']))
print('label enough', C(lambda r: r['lab']), 'one end orbit', C(lambda r: r['oneorb']),
      'least orbit', {n: C(lambda r, n=n: r[f'lo{n}']) for n in (2, 3, 4, 6, 7)})
