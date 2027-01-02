"""Build Common_16_Forced.obl: the link theorem's part 6 in one source (closure/midnight/MIDNIGHT-FOUNDATION.md): where the two
supports share a case, every order of productive sends ends at the same two supports (the end is forced), yet the first send
is not.  Where they share none, the order can decide (part 7): the control.  Written without the Framework session's code.
Link (P1 to P5): a send from S to R on question q commits when S forces q to v and some case of R answers v; it makes R into
the cases of R that answer v; it is productive when R changes.  A run takes productive sends until none is left.
Banks: the runtime (16 cases, the Boolean functions on two bits; 4 questions, the value at each input; supports = the 81
answer profiles); three bits (8 cases; the 7 parities; any nonempty support); the Lean Disagree model (3 cases, 2 questions).
Cases: every run of every runtime pair with two or more productive first sends (agreeing and disagreeing), every run of every
three-bit pair with no common case, |A| + |B| <= 3 and two or more runs, and the two runs of Disagree.
canonical run: always take the least productive send, in the fixed order (direction, question, answer).
Writes Common_16_Forced.obl and replay.json.  One model; no reserved or retired names."""
import itertools, json, collections
from functools import lru_cache
def bank(N, Q, ask):
    def sends(A, B):
        out = []
        for d, S, R in ((0, A, B), (1, B, A)):
            for q in Q:
                vs = {ask(q, x) for x in range(N) if S >> x & 1}
                if len(vs) == 1:
                    v = vs.pop(); keep = sum(1 << x for x in range(N) if R >> x & 1 and ask(q, x) == v)
                    if keep and keep != R: out.append((d, q, v, keep))
        return sorted(out)
    def refused(A, B):                         # a send the sender could make but the receiver would keep no case of
        for d, S, R in ((0, A, B), (1, B, A)):
            for q in Q:
                vs = {ask(q, x) for x in range(N) if S >> x & 1}
                if len(vs) == 1:
                    v = vs.pop()
                    if not any(R >> x & 1 and ask(q, x) == v for x in range(N)): return 1
        return 0
    @lru_cache(None)
    def runs(A, B):
        m = sends(A, B)
        if not m: return [((), (A, B))]
        return [(((d, q, v),) + r, e) for d, q, v, k in m for r, e in (runs(A, k) if d == 0 else runs(k, B))]
    def joint(A, B):                           # each side keeps the cases that fit every answer forced by either side
        F = {}
        for S in (A, B):
            for q in Q:
                vs = {ask(q, x) for x in range(N) if S >> x & 1}
                if len(vs) == 1: F.setdefault(q, set()).add(vs.pop())
        fit = lambda x: all(ask(q, x) in v and len(v) == 1 for q, v in F.items())
        return (sum(1 << x for x in range(N) if A >> x & 1 and fit(x)), sum(1 << x for x in range(N) if B >> x & 1 and fit(x)))
    return sends, refused, runs, joint
askR = lambda q, f: (f >> q) & 1
RT = bank(16, range(4), askR)
PROF = [sum(1 << f for f in range(16) if all(v is None or askR(q, f) == v for q, v in enumerate(p))) for p in itertools.product([None, 0, 1], repeat=4)]
ask3 = lambda q, x: bin(q & x).count('1') & 1
TB = bank(8, range(1, 8), ask3)
DIS = {(0, 2): 1, (1, 1): 1}
DG = bank(3, range(2), lambda q, x: DIS.get((q, x), 0))
groups = []
for A in PROF:
    for B in PROF:
        if len(RT[0](A, B)) >= 2: groups.append(('r', RT, A, B))
for A in range(1, 256):
    for B in range(1, 256):
        if not A & B and bin(A).count('1') + bin(B).count('1') <= 3 and len(TB[2](A, B)) >= 2: groups.append(('g', TB, A, B))
groups.append(('l', DG, 0b001, 0b110))
rows, names = [], []
for tag, (sends, refused, runs, joint), A, B in groups:
    R = runs(A, B); can = R[0]                 # runs are listed least send first, so R[0] is the canonical run
    assert can[0][0] == tuple(sends(A, B)[0][:3])
    for k, (seq, e) in enumerate(R):
        rows.append({'rt': int(tag == 'r'), 'lean': int(tag == 'l'), 'agree': int(bool(A & B)),
                     'endc': int(e == can[1]), 'firstc': int(seq[0] == can[0][0]), 'endj': int(e == joint(A, B)),
                     'refd': refused(*e), 'len2': int(len(seq) >= 2)})
        names.append(f'{tag}{A}_{B}_{k}')
READS = ['rt', 'lean', 'agree', 'endc', 'firstc', 'endj', 'refd', 'len2']
J_ = ['# Part 6.  Where the supports share a case, every order ends where the canonical order ends: the end is forced.',
      'prove force(agree, 1, endc, 1)',
      '#   That end is the joint state: each side keeps the cases that fit every answer forced by either side.',
      'prove force(agree, 1, endj, 1)',
      '#   No send is ever refused there (part 4).',
      'prove force(agree, 1, refd, 0)',
      '#   The act is not forced: some orders begin with another send than the canonical one.',
      'refute force(agree, 1, firstc, 1)',
      'refute force(agree, 1, firstc, 0)',
      '# In the runtime, pairs with no common case also end alike (part 7: 0 of 4,160 depend on the order), though the first',
      '#   send is still free: sharing a case is enough, not needed.',
      'prove force(change(rt, other(agree, one)), 1, endc, 1)',
      'refute force(change(rt, other(agree, one)), 1, firstc, 1)',
      '#   There a send is refused at every end, yet the end is forced: refusal alone does not let the order decide.',
      'prove force(change(rt, other(agree, one)), 1, refd, 1)',
      '# Control 1.  Three bits, no common case: the order decides the end, and every run stops at a refused send.',
      'refute force(rt, 0, endc, 1)',
      'refute force(rt, 0, endc, 0)',
      'prove force(rt, 0, refd, 1)',
      'prove force(rt, 0, agree, 0)',
      '# Control 2.  The Lean Disagree model (MidnightLink.lean): its two runs end apart, each after one send.',
      'refute force(lean, 1, endc, 1)',
      'refute force(lean, 1, endc, 0)',
      'prove force(lean, 1, len2, 0)']
hdr = ['# The shared link\'s end is forced; the act is not (link theorem, part 6).  Agent-written, 2027-01-02.  Generated by gen18.py.',
       '# Eight words only.  One model.  A case is one run of productive sends, in one order, until none is left.',
       '#   r<A>_<B>_<k>: the runtime (16 Boolean functions on two bits, the value at each input as the 4 questions, the 81 answer',
       '#   profiles as supports), every pair with two or more productive first sends.  g<A>_<B>_<k>: three bits, the 7 parities,',
       '#   pairs with no common case, |A| + |B| <= 3, two or more runs.  l1_6_<k>: the Lean Disagree model.  A, B as bitmasks.',
       '# Reads: rt = runtime; lean = Disagree; agree = the supports share a case; endc = the run ends where the canonical run',
       '#   ends (always the least send, by direction, question, answer); firstc = it begins with the canonical first send;',
       '#   endj = it ends at the joint state; refd = at its end some send is refused; len2 = it has two or more sends.']
def line(k): return f'read {k} = [' + ','.join(str(r[k]) for r in rows) + ']'
txt = '\n'.join(hdr + ['model Forced { case [' + ', '.join(names) + '] }', 'read one = [' + ','.join('1' for _ in rows) + ']'] + [line(k) for k in READS] + J_) + '\n'
open('Common_16_Forced.obl', 'w').write(txt)
json.dump({'cases': names, 'rows': rows}, open('replay.json', 'w'), indent=0)
c = collections.Counter((r['rt'], r['lean'], r['agree'], r['endc'], r['firstc'], r['endj'], r['refd']) for r in rows)
print(len(rows), 'cases;', sum(1 for j in J_ if not j.startswith('#')), 'judgments')
for k, v in sorted(c.items()): print('  (rt, lean, agree, endc, firstc, endj, refd) =', k, ':', v)
