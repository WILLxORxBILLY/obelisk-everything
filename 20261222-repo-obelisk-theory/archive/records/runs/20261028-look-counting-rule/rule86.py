"""tracker #86: candidate look-counting rules applied to #81's table and #82's two calendars.

Desk only. Reads committed files only:
  ../20261027-corpus-count/count81.py and corpus-metadata.json (#81), imported unchanged, to build the stands
    exactly as #81 did (W1, omitted anchors in = #81's primary reading; W2, disputed-dropped, shown-only as
    #81's sensitivity readings);
  ../20261027-uneven-spacing/review-probe-supply82.py (#82 reviewer, starscream), imported unchanged with its
    printed table captured, to cross-check this script's gap lists and three of its rules.
Every rule is a function of a stand's sorted distinct dates ONLY (no placement, no text). No rule can raise a
stand's look count, so only stands with at least four distinct dates under #81 are listed per run.
Run: /usr/bin/python3 -I rule86.py > rule86-output.txt
Review errata (starscream, review.md, tracker #86): [F1] Option A over its constant against E at k 3; [F2] the
reviewer's calendars X1-X9 (from review-probe-probe86_adv.py) added to the made-up calendars; [F3] the median
convention named (med; default = statistics.median, the mean of the two middle values) and the lower/upper
conventions run on the acceptance cases; [F5] ties sorted by key, so the output does not depend on
PYTHONHASHSEED (no seed remains); [F6] the 0.50-0.66 band deduplicated by essay set.
"""
import contextlib, hashlib, importlib.util, io, os, statistics as st, sys
from collections import defaultdict
from itertools import combinations

HERE = os.path.dirname(os.path.abspath(__file__))
RUNS = os.path.dirname(HERE)
C81 = os.path.join(RUNS, '20261027-corpus-count', 'count81.py')
JS81 = os.path.join(RUNS, '20261027-corpus-count', 'corpus-metadata.json')
P82 = os.path.join(RUNS, '20261027-uneven-spacing', 'review-probe-supply82.py')
P82OUT = os.path.join(RUNS, '20261027-uneven-spacing', 'review-probe-supply82-output.txt')


def sha(p):
    return hashlib.sha256(open(p, 'rb').read()).hexdigest()


def load(path, name):
    spec = importlib.util.spec_from_file_location(name, path)
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod


c81 = load(C81, 'count81')
_buf = io.StringIO()
with contextlib.redirect_stdout(_buf):
    p82 = load(P82, 'probe82')            # it prints its table at import; captured, compared below
ESS, DOCS = c81.ESS, c81.DOCS


def gaps(ds):
    return [(b - a).days for a, b in zip(ds, ds[1:])]


# ---------------------------------------------------------------- the candidate wordings
# Each takes the sorted distinct dates of one stand and returns its looks: a list of lists of dates (a look
# that merges several dates is a cluster). Dates not in any look are set aside.

def identity(ds):
    return [[d] for d in ds]


def med(xs, conv='mid'):
    """[F3] The median convention, named. 'mid' (the default everywhere, = statistics.median): the mean of the two
    middle values when their number is even. 'low' / 'high': the lower / upper of the two."""
    if conv == 'mid':
        return st.median(xs)
    return st.median_low(xs) if conv == 'low' else st.median_high(xs)


def lead_median(k, iterate=False, conv='mid'):   # (a) the head's earlier lean
    def r(ds):
        ds = list(ds)
        while len(ds) >= 3:
            g = gaps(ds)
            if g[0] >= k * med(g[1:], conv):
                ds = ds[1:]
                if iterate:
                    continue
            break
        return identity(ds)
    return r


def lead_longest(k, iterate=False, both_ends=False):   # (e) proposed here; the reviewer's lead_vs_max
    def r(ds):
        ds = list(ds)
        while len(ds) >= 3:
            g = gaps(ds)
            if g[0] >= k * max(g[1:]):
                ds = ds[1:]
                if iterate:
                    continue
            break
        if both_ends and len(ds) >= 3:
            g = gaps(ds)
            if g[-1] >= k * max(g[:-1]):
                ds = ds[:-1]
        return identity(ds)
    return r


def lead_days(D):                           # (b) fixed day threshold, first essay only
    def r(ds):
        ds = list(ds)
        if len(ds) >= 3 and gaps(ds)[0] >= D:
            ds = ds[1:]
        return identity(ds)
    return r


def segment_days(D):                        # (b') a silence of D days or more anywhere divides the run
    def r(ds):
        segs, cur = [], [ds[0]]
        for a, b in zip(ds, ds[1:]):
            if (b - a).days >= D:
                segs.append(cur)
                cur = [b]
            else:
                cur.append(b)
        segs.append(cur)
        best = max(segs, key=lambda s: (len(s), -s[0].toordinal()))   # longest; earliest on a tie
        return identity(best)
    return r


def fraction(f):                            # (c) the #82 owner's example: a new look only after a gap >= f x longest
    def r(ds):
        if len(ds) < 2:
            return identity(ds)
        thr = f * max(gaps(ds))
        looks = [[ds[0]]]
        for a, b in zip(ds, ds[1:]):
            if (b - a).days >= thr:
                looks.append([b])
            else:
                looks[-1].append(b)
        return looks
    return r


def bursts(d):                              # (d) a look is a maximal cluster of dates with gaps under d days
    def r(ds):
        looks = [[ds[0]]]
        for a, b in zip(ds, ds[1:]):
            if (b - a).days >= d:
                looks.append([b])
            else:
                looks[-1].append(b)
        return looks
    return r


def segment_relative(k, conv='mid'):       # (f) proposed here: a silence k x the run's median gap divides the run
    def r(ds):
        if len(ds) < 3:
            return identity(ds)
        thr = k * med(gaps(ds), conv)
        segs, cur = [], [ds[0]]
        for a, b in zip(ds, ds[1:]):
            if (b - a).days >= thr:
                segs.append(cur)
                cur = [b]
            else:
                cur.append(b)
        segs.append(cur)
        best = max(segs, key=lambda s: (len(s), -s[0].toordinal()))   # longest; earliest on a tie
        return identity(best)
    return r


def dominance(s):                           # (g) proposed here: no window may carry more than s of the run's span
    def r(ds):
        ds = list(ds)
        while len(ds) >= 3:
            g = gaps(ds)
            i = max(range(len(g)), key=lambda j: (g[j], -j))   # longest window; the earliest on a tie
            if g[i] <= s * sum(g):
                break
            left, right = ds[:i + 1], ds[i + 1:]
            ds = left if len(left) > len(right) else right   # the side with more looks; the later on a tie
        return identity(ds)
    return r


WORDINGS = [
    ('I    every date a look (#81)', identity),
    ('a    lead >= 3 x median later', lead_median(3)),
    ('a    lead >= 5 x median later', lead_median(5)),
    ('a    lead >= 10 x median later', lead_median(10)),
    ('b    lead >= 28 days', lead_days(28)),
    ('b    lead >= 42 days', lead_days(42)),
    ('b    lead >= 60 days', lead_days(60)),
    ("b'   split at >= 28 days, longest part", segment_days(28)),
    ("b'   split at >= 42 days, longest part", segment_days(42)),
    ("b'   split at >= 60 days, longest part", segment_days(60)),
    ('c    new look if gap >= 4% longest', fraction(0.04)),
    ('c    new look if gap >= 5% longest', fraction(0.05)),
    ('c    new look if gap >= 6% longest', fraction(0.06)),
    ('c    new look if gap >= 10% longest', fraction(0.10)),
    ('d    bursts, gaps under 2 days', bursts(2)),
    ('d    bursts, gaps under 4 days', bursts(4)),
    ('d    bursts, gaps under 7 days', bursts(7)),
    ('e    lead >= 2 x longest later', lead_longest(2)),
    ('e    lead >= 3 x longest later', lead_longest(3)),
    ('e    lead >= 5 x longest later', lead_longest(5)),
    ('e+   lead or last >= 3 x longest other', lead_longest(3, both_ends=True)),
    ('f    split at >= 5 x median gap, longest part', segment_relative(5)),
    ('f    split at >= 10 x median gap, longest part', segment_relative(10)),
    ('g    no window > 60% of span', dominance(0.60)),
    ('g    no window > 75% of span', dominance(0.75)),
]
SENSITIVITY = [('a it lead >= 5 x median later, repeated', lead_median(5, iterate=True)),
               ('e it lead >= 3 x longest later, repeated', lead_longest(3, iterate=True))]


def apply(rule, v):
    """A stand under a rule: its looks as lists of essay ids, and the look dates (mean of a cluster's dates)."""
    looks = rule(v['dates'])
    out = []
    for cl in looks:
        s = set(cl)
        out.append(sorted(e for e in v['essays'] if ESS[e] in s))
    mid = [sum(d.toordinal() for d in cl) / len(cl) for cl in looks]
    return out, mid, looks


# ---------------------------------------------------------------- supply under a rule (#81's semantics)

def supply(stands, rule, k):
    cand = []
    for key, v in stands.items():
        looks, _, _ = apply(rule, v)
        if len(looks) >= k:
            cand.append((key, looks))
    n_all = len(cand)
    writers = {key[0] for key, _ in cand}
    # literal: whole stands (all their counted essays) pairwise disjoint; exact
    sets = [set(e for l in looks for e in l) for _, looks in cand]
    best = 0

    def rec(i, used, n):
        nonlocal best
        if n + len(sets) - i <= best:
            return
        if i == len(sets):
            best = max(best, n)
            return
        if not (sets[i] & used):
            rec(i + 1, used | sets[i], n + 1)
        rec(i + 1, used, n)
    rec(0, set(), 0)
    literal = best
    # trimmed greedy, exactly #81's order: fewest looks first, then key; earliest free looks
    used, greedy = set(), 0
    for key, looks in sorted(cand, key=lambda kv: (len(kv[1]), kv[0])):
        free = [l for l in looks if not (set(l) & used)]
        if len(free) >= k:
            for l in free[:k]:
                used.update(l)
            greedy += 1
    # trimmed exact: a look is contested if one of its essays sits in another candidate's looks
    owner = defaultdict(set)
    for i, (_, looks) in enumerate(cand):
        for l in looks:
            for e in l:
                owner[e].add(i)
    plan = []
    for i, (_, looks) in enumerate(cand):
        con = [frozenset(l) for l in looks if any(len(owner[e]) > 1 for e in l)]
        plan.append((max(0, k - (len(looks) - len(con))), con))
    bestx = 0

    def rx(i, used, n):
        nonlocal bestx
        if n + len(plan) - i <= bestx:
            return
        if i == len(plan):
            bestx = max(bestx, n)
            return
        need, con = plan[i]
        free = [l for l in con if not (l & used)]
        if len(free) >= need:
            for pick in combinations(free, need):
                u = set(used)
                for l in pick:
                    u |= l
                rx(i + 1, u, n + 1)
                if bestx == len(plan):
                    return
        rx(i + 1, used, n)
    rx(0, set(), 0)
    # trimmed, consecutive: each kept stand uses k looks that are consecutive among its counted looks (exact)
    blocks = [[frozenset(e for l in looks[j:j + k] for e in l) for j in range(len(looks) - k + 1)]
              for _, looks in cand]
    bestc = 0

    def rc(i, used, n):
        nonlocal bestc
        if n + len(blocks) - i <= bestc:
            return
        if i == len(blocks):
            bestc = max(bestc, n)
            return
        for b in blocks[i]:
            if not (b & used):
                rc(i + 1, used | b, n + 1)
                if bestc == len(blocks):
                    return
        rc(i + 1, used, n)
    rc(0, set(), 0)
    per_w = defaultdict(set)
    for key, looks in cand:
        per_w[key[0]].update(e for l in looks for e in l)
    upper = sum(len(es) // k for es in per_w.values())
    side = defaultdict(int)
    for key, _ in cand:
        side['defender' if key[0].startswith('publius') else 'opponent'] += 1
    return dict(all=n_all, literal=literal, greedy=greedy, exact=bestx, consec=bestc, upper=upper, writers=len(writers),
                defender=side['defender'], opponent=side['opponent'])


def short(w):
    return w.replace('publius (', '').replace(')', '').replace('alexander ', '').replace('james ', '') \
            .replace('the federal farmer', 'federal farmer')


def main():
    print('tracker #86 | rule86.py | python', sys.version.split()[0])
    for p in (C81, JS81, P82, P82OUT, os.path.abspath(__file__)):
        print(f'  sha256 {sha(p)}  {os.path.relpath(p, RUNS)}')
    disp = lambda k: 'disputed' in DOCS[k]['flags']
    grains = {
        'clause': {'W1 (primary)': c81.stands(c81.subjects_b('unit'), c81.writer_w1),
                   'W2 pen name': c81.stands(c81.subjects_b('unit'), c81.writer_w2),
                   'W1 disputed dropped': c81.stands(c81.subjects_b('unit'), c81.writer_w1, disp),
                   'W1 shown anchors only': c81.stands(c81.subjects_b('unit', include_omitted=False), c81.writer_w1)},
        'section': {'W1 (primary)': c81.stands(c81.subjects_b('section'), c81.writer_w1),
                    'W2 pen name': c81.stands(c81.subjects_b('section'), c81.writer_w2),
                    'W1 disputed dropped': c81.stands(c81.subjects_b('section'), c81.writer_w1, disp),
                    'W1 shown anchors only': c81.stands(c81.subjects_b('section', include_omitted=False), c81.writer_w1)}}

    # ---- gate G1: identity reproduces #81 RESULTS §3.1 / §3.3 (primary and sensitivity readings); the
    #      shown-only section count at six (4) is from #81 count-output.txt line 180, not in its §3.1
    expect = {('clause', 'W1 (primary)'): (8, 2, 4, 7, 2, 2), ('section', 'W1 (primary)'): (10, 5, 8, 10, 4, 4),
              ('clause', 'W2 pen name'): (9, 5, 5, 8, 3, 5), ('section', 'W2 pen name'): (10, 7, 6, 10, 4, 7),
              ('clause', 'W1 disputed dropped'): (6, 1, 3, 5, 1, 1),
              ('section', 'W1 disputed dropped'): (9, 4, 7, 9, 3, 3),
              ('clause', 'W1 shown anchors only'): (8, 2, 6, 7, 2, 2),
              ('section', 'W1 shown anchors only'): (10, 4, 9, 10, 4, 4)}
    for (g, r), e in expect.items():
        s4, s6 = supply(grains[g][r], identity, 4), supply(grains[g][r], identity, 6)
        got = (s4['all'], s6['all'], s4['literal'], s4['greedy'], s6['literal'], s6['greedy'])
        if got != e or s4['exact'] != s4['greedy'] or s6['exact'] != s6['greedy']:
            sys.exit(f'STOP gate G1: {g} {r} identity gives {got} (exact {s4["exact"]}, {s6["exact"]}), #81 says {e}')
    print('gate G1 passed: the identity rule reproduces #81 §3.1/§3.3 in all 8 readings '
          '(all, literal, trimmed at 4 and 6; trimmed exact = greedy)')

    # ---- gate G2: gap lists and three rules agree with the reviewer's hand-typed probe
    mine = {'clause': sorted(gaps(v['dates']) for v in grains['clause']['W1 (primary)'].values() if v['looks'] >= 4),
            'section': sorted(gaps(v['dates']) for v in grains['section']['W1 (primary)'].values() if v['looks'] >= 4)}
    theirs = {'clause': sorted(g for (l, _), g in p82.RUNS.items() if l == 'clause'),
              'section': sorted(g for (l, _), g in p82.RUNS.items() if l == 'section')}
    if mine != theirs:
        sys.exit('STOP gate G2: gap lists differ from review-probe-supply82.py RUNS')
    for (l, n), g in p82.RUNS.items():
        from datetime import date, timedelta
        ds = [date(1787, 1, 1)]
        for x in g:
            ds.append(ds[-1] + timedelta(days=x))
        pairs = [(p82.lead_vs_max(g), len(lead_longest(3)(ds))), (p82.lead_vs_median(g), len(lead_median(5)(ds))),
                 (p82.fraction(g), len(fraction(0.05)(ds)))]
        if any(a != b for a, b in pairs):
            sys.exit(f'STOP gate G2: {l} {n}: reviewer {[a for a, _ in pairs]} vs mine {[b for _, b in pairs]}')
    if _buf.getvalue() != open(P82OUT).read():
        sys.exit('STOP gate G2: the reviewer probe printed something other than its committed output')
    print('gate G2 passed: 18 gap lists equal review-probe-supply82.py RUNS; its lead_vs_max(3), '
          'lead_vs_median(5), fraction(5%) equal e(3), a(5), c(5%) here; its printed table equals its committed output')

    # ---- #82's two six-look calendars, taken from the json
    st_u = grains['clause']['W1 (primary)']
    tax = next(v for k, v in st_u.items() if k[1] == 'const-p025' and k[0].startswith('publius (alex'))
    app = next(v for k, v in st_u.items() if k[1] == 'const-p004' and k[0].startswith('publius (james'))
    H = {'dates': tax['dates'][:6], 'essays': [e for e in tax['essays'] if ESS[e] in tax['dates'][:6]]}
    Mm = {'dates': app['dates'], 'essays': app['essays']}
    assert gaps(H['dates']) == [15, 16, 4, 1, 3] and gaps(Mm['dates']) == [82, 1, 3, 3, 1]
    print('\n#82 CALENDARS (Hamilton taxing, first six dates 15:16:4:1:3; Madison apportionment 82:1:3:3:1)')
    print(f'{"wording":44s} {"Hamilton":>8s}  {"gaps (look dates; clusters at their mean date)":48s} {"Madison":>7s}  gaps')
    for name, rule in WORDINGS + SENSITIVITY:
        out = []
        for v in (H, Mm):
            looks, mid, _ = apply(rule, v)
            gg = [round(b - a, 1) for a, b in zip(mid, mid[1:])]
            out.append((len(looks), ':'.join(f'{x:g}' for x in gg)))
        print(f'{name:44s} {out[0][0]:8d}  {out[0][1]:48s} {out[1][0]:7d}  {out[1][1]}')

    # ---- parameter windows on the #82 pair
    print('\nPARAMETER WINDOWS on the #82 pair (grid scan; (H, M) = look counts)')
    fams = [('a  lead >= k x median later', lead_median, [x / 100 for x in range(50, 6001)]),
            ('e  lead >= k x longest later', lead_longest, [x / 100 for x in range(50, 6001)]),
            ('b  lead >= D days', lead_days, list(range(1, 121))),
            ("b' split at >= D days", segment_days, list(range(1, 121))),
            ('c  gap >= f x longest (f in %)', lambda f: fraction(f / 100), [x / 100 for x in range(1, 5001)]),
            ('d  bursts under d days', bursts, list(range(1, 31))),
            ('f  split at >= k x median gap', segment_relative, [x / 100 for x in range(50, 6001)]),
            ('g  no window > s of span (s in %)', lambda q: dominance(q / 100), [x / 100 for x in range(100, 10001)])]
    for name, fam, grid in fams:
        seg, cur = [], None
        for p in grid:
            r = fam(p)
            hm = (len(r(H['dates'])), len(r(Mm['dates'])))
            if cur is None or hm != cur[0]:
                if cur:
                    seg.append(cur)
                cur = [hm, p, p]
            else:
                cur[2] = p
        seg.append(cur)
        print(f'  {name}: ' + '; '.join(f'{lo:g}-{hi:g} -> H{hm[0]} M{hm[1]}' for hm, lo, hi in seg))

    # ---- adversarial calendars (made up here; gaps in days): what a wording must do, and what it leaves
    from datetime import date as _d, timedelta as _td
    ADV = [('A1 even weekly, 6 looks', [7, 7, 7, 7, 7]),
           ('A2 Madison: lone, then burst', [82, 1, 3, 3, 1]),
           ('A3 Hamilton: fortnights, then burst', [15, 16, 4, 1, 3]),
           ('A4 two early essays, silence, burst', [20, 62, 1, 3, 3, 1]),
           ('A5 burst, then a lone last essay', [1, 3, 3, 1, 82]),
           ('A6 two bursts, silence between', [1, 2, 60, 1, 2]),
           ('A7 A2 with every gap x3', [246, 3, 9, 9, 3]),
           ('A8 even, every 2 days, 6 looks', [2, 2, 2, 2, 2]),
           ('A9 A3 with every gap x3', [45, 48, 12, 3, 9]),
           # [F2] the reviewer's calendars X1-X9 (starscream, review-probe-probe86_adv.py), copied unchanged
           ('X1 Madison + one essay 4 weeks later', [82, 1, 3, 3, 1, 28]),
           ('X2 Madison + one essay 2 weeks later', [82, 1, 3, 3, 1, 14]),
           ('X3 a week, then every 2 days', [7, 2, 2, 2, 2]),
           ('X4 9 days, then dense (II.1-like)', [9, 1, 3, 1, 2]),
           ('X5 Hamilton taxing, F12 one day later', [14, 16, 4, 1, 3, 3]),
           ('X6 Hamilton taxing, F12 one day earlier', [16, 16, 4, 1, 3, 3]),
           ('X7 Hamilton taxing real (7 dates)', [15, 16, 4, 1, 3, 3]),
           ('X8 lone, silence, burst, mid-silence, burst', [60, 1, 2, 25, 1, 2]),
           ('X9 lone 30, then 10:1:1 (E leaves .83)', [30, 10, 1, 1])]
    print('\nADVERSARIAL CALENDARS (made up here): looks / longest window share of span, per wording')
    print(f'{"calendar":40s} ' + ' '.join(f'{i:>8d}' for i in range(len(WORDINGS))))
    for nm, g in ADV:
        ds = [_d(1787, 1, 1)]
        for x in g:
            ds.append(ds[-1] + _td(days=x))
        v = {'dates': ds, 'essays': []}
        cells = []
        for _, r in WORDINGS:
            looks = r(ds)
            mid = [sum(d.toordinal() for d in cl) / len(cl) for cl in looks]
            gg = [b - a for a, b in zip(mid, mid[1:])]
            cells.append(f'{len(looks):2d}/{max(gg) / sum(gg):.2f}' if gg and sum(gg) else f'{len(looks):2d}/ -  ')
        print(f'{nm:40s} ' + ' '.join(f'{c:>8s}' for c in cells))

    # ---- per run, both grains, every reading (primary first)
    for g, rd in [(g, rd) for g in ('clause', 'section') for rd in grains[g]]:
        stn = grains[g][rd]
        big = sorted([(k, v) for k, v in stn.items() if v['looks'] >= 4], key=lambda kv: (-kv[1]['looks'], kv[0]))
        print(f'\nPER RUN, {g} grain, {rd} (look counts; stands with fewer than 4 dates cannot reach 4)')
        hdr = ' '.join(f'{i:>3d}' for i in range(len(WORDINGS)))
        print(f'{"run":40s} {"gaps":44s} ' + hdr)
        for k, v in big:
            row = ' '.join(f'{len(apply(r, v)[0]):3d}' for _, r in WORDINGS)
            print(f'{short(k[0]) + " " + k[1]:40s} {":".join(map(str, gaps(v["dates"]))):44s} {row}')
        print('  sensitivity (repeated set-aside) differs from the single pass on: ' +
              (', '.join(f'{short(k[0])} {k[1]}' for k, v in big
                         if len(apply(SENSITIVITY[0][1], v)[0]) != len(apply(WORDINGS[2][1], v)[0])
                         or len(apply(SENSITIVITY[1][1], v)[0]) != len(apply(WORDINGS[18][1], v)[0])) or 'none'))
    print('\ncolumn key:')
    for i, (n, _) in enumerate(WORDINGS):
        print(f'  {i:2d} {n}')

    # ---- what each set-aside wording drops, and how busy the writer was in the silence it cuts at
    SA = [(i, n) for i, (n, _) in enumerate(WORDINGS) if n.strip()[0] in 'abefg']
    print(f'\nSET-ASIDE EVENTS (every reading, both grains, stands with >= 4 dates; {len(SA)} set-aside wordings:'
          ' columns ' + ','.join(str(i) for i, _ in SA) + '). Essays dropped, the silence cut at, and the same'
          ' writer\'s dated essays on any subject inside that silence (W1 name / W2 pen name)')
    allw = [(e, ESS[e]) for e in ESS]

    def busy(a, b, doc):
        n1 = sum(1 for e, d in allw if a < d < b and c81.writer_w1(DOCS[e]) == c81.writer_w1(doc))
        n2 = sum(1 for e, d in allw if a < d < b and c81.writer_w2(DOCS[e]) == c81.writer_w2(doc))
        return n1, n2
    for g, rd in [(g, rd) for g in ('clause', 'section') for rd in grains[g]]:
        for k, v in sorted(grains[g][rd].items()):
            if v['looks'] < 4:
                continue
            ds = v['dates']
            ev = defaultdict(list)
            for i, n in SA:
                kept = [d for cl in WORDINGS[i][1](ds) for d in cl]
                if len(kept) == len(ds):
                    continue
                a, b = ds.index(kept[0]), ds.index(kept[-1])
                desc = []
                if a > 0:
                    w = busy(ds[a - 1], ds[a], DOCS[v['essays'][0]])
                    desc.append(f'before: {[e for e in v["essays"] if ESS[e] < ds[a]]} then {(ds[a] - ds[a - 1]).days} days'
                                f' ({w[0]} / {w[1]} essays meanwhile)')
                if b < len(ds) - 1:
                    w = busy(ds[b], ds[b + 1], DOCS[v['essays'][0]])
                    desc.append(f'after: {(ds[b + 1] - ds[b]).days} days ({w[0]} / {w[1]} essays meanwhile) then '
                                f'{[e for e in v["essays"] if ESS[e] > ds[b]]}')
                ev['; '.join(desc)].append(i)
            for d, cols in ev.items():
                print(f'  {g:7s} {rd[:22]:22s} {short(k[0])} {k[1]}: {d}; columns {cols}')

    # ---- longest window's share of the counted span, after each relative set-aside wording
    print('\nLOOKS AND LONGEST WINDOW / SPAN after the wording (W1 primary and W2; #82 measured two shares only: '
          'Hamilton 16/39 = 0.41, little cost; Madison 82/90 = 0.91, blind)')
    for g, rd in [(g, rd) for g in ('clause', 'section') for rd in ('W1 (primary)', 'W2 pen name')]:
        for k, v in sorted(grains[g][rd].items(), key=lambda kv: (-kv[1]['looks'], kv[0])):   # [F5] ties by key
            if v['looks'] < 4:
                continue
            cells = []
            for i in (0, 2, 18, 21, 23):
                looks, mid, _ = apply(WORDINGS[i][1], v)
                gg = [b - a for a, b in zip(mid, mid[1:])]
                cells.append(f'{len(looks):2d} {max(gg) / sum(gg):.2f}' if gg and sum(gg) else f'{len(looks):2d}  -  ')
            print(f'  {g:7s} {rd[:2]} {short(k[0]) + " " + k[1]:36s} I {cells[0]}  a(5) {cells[1]}  e(3) {cells[2]}'
                  f'  f(5) {cells[3]}  g(.60) {cells[4]}')

    # ---- supply tables
    print('\nSUPPLY (stands with >= k looks: all | usable literal | usable trimmed greedy = exact? | usable trimmed to'
          ' consecutive looks (exact) | per-writer upper | writers | defender/opponent)')
    for g in ('clause', 'section'):
        for rd, stn in grains[g].items():
            print(f'\n  {g} grain, {rd}')
            for name, rule in WORDINGS + SENSITIVITY:
                cells = []
                for k in (4, 6):
                    s = supply(stn, rule, k)
                    eq = '' if s['exact'] == s['greedy'] else f'(exact {s["exact"]})'
                    cells.append(f'{s["all"]:2d} | {s["literal"]:2d} | {s["greedy"]:2d}{eq:9s} | {s["consec"]:2d} | {s["upper"]:2d} | '
                                 f'{s["writers"]} | {s["defender"]}/{s["opponent"]}')
                print(f'    {name:44s} at 4: {cells[0]:38s} at 6: {cells[1]}')


    # ---- compact summary: trimmed-exact usable stands at 4 and 6 looks, every reading
    # ---- [F3] the median convention, for a and f
    from datetime import date as _d2, timedelta as _td2

    def cal(g):
        ds = [_d2(1787, 1, 1)]
        for x in g:
            ds.append(ds[-1] + _td2(days=x))
        return ds
    print('\n[F3] MEDIAN CONVENTIONS for a and f (mid = mean of the two middle values, the default; low; high):'
          ' look counts on A2 (Madison), A3 (Hamilton, #82 six dates), A9 (A3 x 3), X7 (Hamilton, #81 seven dates)')
    for conv in ('mid', 'low', 'high'):
        row = []
        for nm, fam, k in [('a5', lead_median, 5), ('a10', lead_median, 10), ('a14', lead_median, 14),
                           ('f5', segment_relative, 5), ('f10', segment_relative, 10)]:
            r = fam(k, conv=conv)
            row.append(f'{nm}: ' + '/'.join(str(len(r(cal(g)))) for g in
                                            ([82, 1, 3, 3, 1], [15, 16, 4, 1, 3], [45, 48, 12, 3, 9], [15, 16, 4, 1, 3, 3])))
        print(f'  {conv:4s} ' + '   '.join(row))
    for conv in ('mid', 'low', 'high'):
        for nm, fam in [('a', lead_median), ('f', segment_relative)]:
            ok = [x / 100 for x in range(50, 6001) if len(fam(x / 100, conv=conv)(H['dates'])) == 6
                  and len(fam(x / 100, conv=conv)(Mm['dates'])) == 5]
            ok7 = [x for x in ok if len(fam(x, conv=conv)(tax['dates'])) == 7]
            print(f'  {conv:4s} {nm}: Hamilton 6 and Madison 5 for k in [{min(ok) if ok else "-"}, {max(ok) if ok else "-"}]'
                  f'; also #81\'s seven-date taxing run kept at 7 for k in [{min(ok7) if ok7 else "-"}, {max(ok7) if ok7 else "-"}]')

    # ---- [F1] Option A over its constant, against Option E at k 3
    print('\n[F1] WHERE A AND E STOP FIRING (every reading and grain, stands with >= 4 dates): A sets the first date aside'
          ' for k_A <= g1 / median(rest) (mid convention), E for k_E <= g1 / max(rest); share = longest window / span'
          ' of what is left after the set-aside; listed where either edge is >= 1')
    runs = []
    for g, rd in [(g, rd) for g in ('clause', 'section') for rd in grains[g]]:
        for k, v in sorted(grains[g][rd].items()):
            if v['looks'] < 4:
                continue
            gg = gaps(v['dates'])
            ea, ee = gg[0] / st.median(gg[1:]), gg[0] / max(gg[1:])
            rest = gg[1:]
            sh_all, sh_rest = max(gg) / sum(gg), max(rest) / sum(rest)
            runs.append((g, rd, k, v, ea, ee))
            if ea >= 1 or ee >= 1:
                print(f'  {g:7s} {rd[:21]:21s} {short(k[0]) + " " + k[1]:36s} {":".join(map(str, gg)):28s} '
                      f'A fires k_A <= {ea:6.2f}   E fires k_E <= {ee:5.2f}   share kept whole {sh_all:.2f}, '
                      f'after set-aside {sh_rest:.2f} ({len(gg)} looks)')
    print('\n[F1] A AT EACH k_A AGAINST E AT k 3: runs (all readings, >= 4 dates) where A keeps a different set of dates'
          ' than E k 3, and runs A leaves with >= 4 looks and share >= 0.80 after setting an essay aside (rebuilt) or'
          ' without setting one aside where E does (kept)')
    e3 = lead_longest(3)
    RDL = {'W1 (primary)': 'W1', 'W2 pen name': 'W2', 'W1 disputed dropped': 'DD', 'W1 shown anchors only': 'SO'}
    e3_left = sorted({f'{g[:3]}-{RDL[rd]} {short(k[0])} {k[1]}' for g, rd, k, v, ea, ee in runs
                      if len(e3(v['dates'])) >= 4 and max(gaps([d for c in e3(v['dates']) for d in c])) /
                      sum(gaps([d for c in e3(v['dates']) for d in c])) >= 0.80})
    print(f'  E k 3 itself leaves >= 4 looks with share >= 0.80 on: {"; ".join(e3_left) or "none"}')
    for kA in (4.3, 5.0, 5.01, 6, 6.68, 8, 8.01, 10, 14, 14.19, 18.68, 21.79, 30, 41):
        rA = lead_median(kA)
        diff, rebuilt, kept = [], [], []
        for g, rd, k, v, ea, ee in runs:
            la, le = [d for c in rA(v['dates']) for d in c], [d for c in e3(v['dates']) for d in c]
            lab = f'{g[:3]}-{RDL[rd]} {short(k[0])} {k[1]}'
            if la != le:
                diff.append(lab)
            ga = gaps(la)
            if len(la) >= 4 and ga and max(ga) / sum(ga) >= 0.80:
                if len(la) < len(v['dates']):
                    rebuilt.append(lab)
                elif len(le) < len(v['dates']):
                    kept.append(lab)
        print(f'  k_A {kA:6.2f}: differs from E3 on {len(diff):2d}: {"; ".join(diff) or "none"}')
        print(f'             rebuilt >= 0.80: {"; ".join(rebuilt) or "none"} | kept >= 0.80 where E sets aside: '
              f'{"; ".join(kept) or "none"}')
    print('  (readings: W1 primary, W2 Publius as one writer, DD disputed dropped, SO shown anchors only)')

    # ---- [F6] the 0.50-0.66 band, deduplicated by essay set (W1 primary, both grains, after E k 3)
    print('\n[F6] LONGEST-WINDOW SHARE AFTER E k 3, W1 primary, both grains, runs with >= 4 counted looks;'
          ' deduplicated by the set of counted essays')
    seen = {}
    for g in ('clause', 'section'):
        for k, v in sorted(grains[g]['W1 (primary)'].items()):
            looks, mid, _ = apply(e3, v)
            if len(looks) < 4:
                continue
            gg = [b - a for a, b in zip(mid, mid[1:])]
            es = frozenset(e for l in looks for e in l)
            seen.setdefault(es, []).append((g, short(k[0]) + ' ' + k[1], max(gg) / sum(gg)))
    n_runs = sum(len(x) for x in seen.values())
    band_runs = sum(1 for x in seen.values() for r in x if 0.50 <= round(r[2], 2) <= 0.66)
    band_sets = sum(1 for x in seen.values() if 0.50 <= round(x[0][2], 2) <= 0.66)
    for es, x in sorted(seen.items(), key=lambda kv: sorted(kv[0])):
        print(f'  {x[0][2]:.2f}  ' + ' = '.join(f'{g} {n}' for g, n, _ in x))
    print(f'  runs: {n_runs}, in 0.50-0.66: {band_runs}; distinct essay sets: {len(seen)}, in 0.50-0.66: {band_sets}')

    print('\nSUMMARY: usable stands, trimmed (exact), at 4 looks / at 6 looks; per reading')
    cols = [(g, rd) for g in ('clause', 'section') for rd in grains[g]]
    print(f'{"wording":46s} ' + ' '.join(f'{g[:3]}-{rd[:9]:9s}' for g, rd in cols))
    for name, rule in WORDINGS + SENSITIVITY:
        cells = []
        for g, rd in cols:
            a, b = supply(grains[g][rd], rule, 4), supply(grains[g][rd], rule, 6)
            cells.append(f'{a["exact"]:2d} / {b["exact"]:2d}')
        print(f'{name:46s} ' + ' '.join(f'{c:>13s}' for c in cells))

    print('\nSUMMARY, "five looks in a row": usable stands trimmed to CONSECUTIVE counted looks (exact), at 5 looks'
          ' (five essays) / at 6 looks (five steps); per reading')
    print(f'{"wording":46s} ' + ' '.join(f'{g[:3]}-{rd[:9]:9s}' for g, rd in cols))
    for name, rule in WORDINGS + SENSITIVITY:
        cells = []
        for g, rd in cols:
            a, b = supply(grains[g][rd], rule, 5), supply(grains[g][rd], rule, 6)
            cells.append(f'{a["consec"]:2d} / {b["consec"]:2d}')
        print(f'{name:46s} ' + ' '.join(f'{c:>13s}' for c in cells))


if __name__ == '__main__':
    main()
