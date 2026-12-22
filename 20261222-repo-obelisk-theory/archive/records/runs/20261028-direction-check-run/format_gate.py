"""tracker #92 (computing tracker #93's gate): the format gate of #91 PROTOCOL.md Amendment v2.0 (v2.2), A2.3-A2.7.

No reader call, no Founding Reader call. It reads paragraphs.jsonl (already fetched) only after the guard passes.

Guard (A2.6 step 3), before anything is opened: --word <commit> is required; the commit must be in HEAD's history;
its PROTOCOL.md must carry, at the top of the amendment's header block (the first line of the ```text block that
follows the heading "## Amendment v2.0: blinding for the direction check"), the exact line
"AMENDMENT v2.0 STATUS: IN FORCE (tracker #93)" (the same words elsewhere, e.g. inside A2.6's own description, do
not count); format_gate.md and format_gate.json must not exist. Every invocation, refused or not, is appended to
format_gate_invocations.jsonl (time, arguments, HEAD, this script's sha256, outcome). An identity STOP or a crash
writes only to that log, never to format_gate.md or format_gate.json.

Identity checks (A2.6 step 3), before any gate number is computed: the input blobs of A2.3; blind.blind(raw, spelling,
xref, fix=True) reproduces blinded_sha256 for all 992 units; 689 pass condition 3 (recomputed); blinding_check.check
on those 689 reproduces side AUC 0.6492 to four places (its table to format_gate-sidecheck.md, a new file).

The gate (A2.3):
  (a)  D1, the combined format score: blinding_check.features rates per 1,000 words, the 13 keys of the 689 rows,
       blinding_check.gnb_scores fitted ONCE on all 689 (train = test), label 1 = opponent. High = opponent-like.
  (a') D2 the comma rate ('char:,' per 1,000 words), D3 the sentence-start rate ('capitalised' per 1,000 words).
  (b)  look score = mean of its eligible paragraphs' scores, uncapped; error s/sqrt(q); q < 2 not available.
  (c)  stands as step0.py builds them, eligible paragraphs in place of chosen ones; reading A; distinct windows.
  (d)  stepclass88.direction_check(rule='B', reading='A', steps={'h': 0.0, 'd': 0.0}, jitter_complete=True) on
       Paragraph(unit_id, [(score, 0.0)], words=words, planned_reads=1), once with score (+) and once with -score
       (-). PASS iff the pooled verdict of each of D1-D3 is NO COUNT or UNDECIDED in both orientations.
       Per side and without Hamilton: qualifiers, never a stop.
  (e)  the per-run table (each look's three scores, median, error; each window's three deltas, t, classes, signs;
       D1-moved windows split into the 13 features' contributions); the estimator of s_w, s_b, tau/s_w.
  (f)  the raw sign imbalance per axis, pooled and per side; p < 0.05 a warning.
Outputs: format_gate.md, format_gate.json (script and input hashes), format_gate-sidecheck.md.
Declared readings (the builder's, stated in format_gate.md): window delta, t and class are computed here with
stepclass88's own functions (look_place, se_rule_b, class_coordinate with step 0) and checked window by window
against direction_check's classes (a mismatch crashes, log only); (e)'s estimator takes s_w over every unit with
q >= 2 and mean(1/q) over the units that enter s_b; (f) is printed pooled and per side as A2.3 (f) says (not
without Hamilton).
Run (once): python3 -I format_gate.py --word <the in-force commit>
Tests: test_format_gate.py (made-up data only; T1-T11).
tracker #92 / tracker #93
"""
import datetime as dt
import hashlib
import importlib.util
import json
import math
import os
import statistics
import subprocess
import sys
import traceback

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import blind as B  # noqa: E402
import blinding_check as BC  # noqa: E402

RUNS = os.path.dirname(HERE)
REPO = os.path.abspath(os.path.join(RUNS, '..', '..'))
SC_PATH = os.path.join(RUNS, '20261028-step-classing', 'stepclass88.py')
SC_SHA = '96b93c650566d1f519449ca7928a498c7d8eb994d9d40740229ee82ddfcbb9d6'
PROTO_REL = 'records/runs/20261028-first-real-check/PROTOCOL.md'
HEADING = '## Amendment v2.0: blinding for the direction check'
IN_FORCE = 'AMENDMENT v2.0 STATUS: IN FORCE (tracker #93)'
BLOBS = {  # A2.3: git blobs at HEAD 8b2584c (prefixes as the amendment gives them)
    os.path.join(HERE, 'paragraphs.jsonl'): '3fd96bb78569',
    os.path.join(HERE, 'blind.py'): '16af28fc83ab',
    os.path.join(HERE, 'spelling_map.json'): 'd46a6980',
    os.path.join(HERE, 'blinding_check.py'): '73bcec7f6247',
    os.path.join(RUNS, '20261028-first-real-check', 'runs85.json'): '2368dc8505f7',   # A2.3 v2.3 (549f3ea)
    os.path.join(RUNS, '20261027-corpus-count', 'corpus-metadata.json'): '26722a1a0f45',
}
PIN_CHANGE = ('runs85.json blob pin changed from 2368dc850581 (A2.3 at bcc0423, a typo) to 2368dc8505f7 (A2.3 as '
              'corrected at 549f3ea, v2.3), after the identity STOP of 2026-10-28T14:32:14Z; nothing else changed')
N_UNITS, N_ELIGIBLE, AUC_F1, N_KEYS = 992, 689, 0.6492, 13
AXES = ('D1', 'D2', 'D3')
AXIS_NAME = {'D1': 'combined score', 'D2': 'comma rate', 'D3': 'sentence-start rate'}
READER = 'format score (tracker #93 gate)'
HAMILTON = 'publius (alexander hamilton)'
PASSING = ('NO COUNT', 'UNDECIDED')
FAILING = ('WITH', 'AGAINST')
OUT_MD, OUT_JSON, OUT_SIDE, LOG = 'format_gate.md', 'format_gate.json', 'format_gate-sidecheck.md', \
    'format_gate_invocations.jsonl'


def sha_file(p):
    return hashlib.sha256(open(p, 'rb').read()).hexdigest()


def sha(s):
    return hashlib.sha256(s.encode('utf-8')).hexdigest()


def utc():
    return dt.datetime.now(dt.timezone.utc).isoformat(timespec='seconds').replace('+00:00', 'Z')


def git(*a):
    return subprocess.run(['git', '-C', REPO, *a], capture_output=True, text=True)


def load_sc():
    if sha_file(SC_PATH) != SC_SHA:
        raise SystemExit(f'IDENTITY STOP: stepclass88.py sha256 {sha_file(SC_PATH)} != {SC_SHA}')
    spec = importlib.util.spec_from_file_location('stepclass88', SC_PATH)
    m = importlib.util.module_from_spec(spec)
    sys.modules['stepclass88'] = m
    spec.loader.exec_module(m)
    return m


# ------------------------------------------------------------------------------------------- the guard
def in_force_line_at_header(text):
    """True iff the amendment's header block (the ```text block after its heading) starts with the exact line."""
    lines = text.splitlines()
    idx = [i for i, l in enumerate(lines) if l == HEADING]
    if len(idx) != 1:
        return False
    rest = [l for l in lines[idx[0] + 1:]]
    k = 0
    while k < len(rest) and not rest[k].strip():
        k += 1
    return k + 1 < len(rest) and rest[k] == '```text' and rest[k + 1] == IN_FORCE


def guard(word, out_dir):
    """Reasons to refuse (empty = proceed). Opens no input file."""
    why = []
    if not word:
        return ['no --word <commit>']
    if git('cat-file', '-e', word + '^{commit}').returncode != 0:
        return [f'{word} is not a commit']
    if git('merge-base', '--is-ancestor', word, 'HEAD').returncode != 0:
        why.append(f'{word} is not in HEAD\'s history')
    p = git('show', f'{word}:{PROTO_REL}')
    if p.returncode != 0 or not in_force_line_at_header(p.stdout):
        why.append(f'{word}: PROTOCOL.md does not carry "{IN_FORCE}" at the top of the amendment\'s header block')
    for f in (OUT_MD, OUT_JSON):
        if os.path.exists(os.path.join(out_dir, f)):
            why.append(f'{f} exists already: the first complete computation governs (A2.4)')
    return why


# ------------------------------------------------------------------------------------------- identity
def whole_scope(paras, spelling):
    """Every unit's blinding reproduced (A2.6 step 3, whole scope): (units that differ, units passing condition 3)."""
    xref, mism, elig = {}, [], []
    for p in paras:
        t, q, w = B.blind(p['raw'], spelling, xref, fix=True)
        if sha(t) != p['blinded_sha256'] or t != p['blinded']:
            mism.append(p['unit_id'])
        if B.condition3(w, q):
            elig.append(p)
    return mism, elig


def identity(paras, spelling, sc, out_dir):
    """A2.6 step 3. Returns (ok, detail, eligible rows)."""
    bad = []
    for path, pre in BLOBS.items():
        h = subprocess.run(['git', 'hash-object', path], capture_output=True, text=True).stdout.strip()
        if not h.startswith(pre):
            bad.append(f'{os.path.relpath(path, REPO)} blob {h[:12]} != {pre}')
    det = {'blobs_ok': not bad}
    if len(paras) != N_UNITS:
        bad.append(f'{len(paras)} units, not {N_UNITS}')
    mism, elig = whole_scope(paras, spelling)
    det['blinded_mismatch'] = mism
    if mism:
        bad.append(f'{len(mism)} units whose blinding does not reproduce blinded_sha256: {mism[:5]}')
    det['eligible'] = len(elig)
    if len(elig) != N_ELIGIBLE or any(not p['cond3'] for p in elig):
        bad.append(f'{len(elig)} units pass condition 3, not {N_ELIGIBLE} (or differ from the stored flags)')
    return bad, det, elig


# ------------------------------------------------------------------------------------------- the scores
def nb_fit(rows, labels, keys):
    """The fitted statistics exactly as blinding_check.gnb_scores computes them (divisor n, floor 1e-6, priors)."""
    stats = {}
    for c in (0, 1):
        xs = [x for x, y in zip(rows, labels) if y == c]
        stats[c] = {}
        for k in keys:
            v = [x.get(k, 0.0) for x in xs]
            m = sum(v) / len(v)
            stats[c][k] = (m, max(1e-6, sum((a - m) ** 2 for a in v) / len(v)))
    prior = {c: sum(1 for y in labels if y == c) / len(labels) for c in (0, 1)}
    return stats, prior


def contributions(x, stats, keys):
    """Per-feature terms of log L(opponent) - log L(defender); their sum plus the log-prior difference is the score."""
    out = {}
    for k in keys:
        v = x.get(k, 0.0)
        t = []
        for c in (1, 0):
            m, var = stats[c][k]
            t.append(-0.5 * math.log(2 * math.pi * var) - (v - m) ** 2 / (2 * var))
        out[k] = t[0] - t[1]
    return out


def score_rows(elig_rows, labels, keys):
    """D1 by the inherited gnb_scores, fitted once on all rows; checked against the per-feature sum."""
    train = list(zip(elig_rows, labels))
    d1 = BC.gnb_scores(train, elig_rows, keys)
    stats, prior = nb_fit(elig_rows, labels, keys)
    lp = math.log(prior[1]) - math.log(prior[0])
    contrib = [contributions(x, stats, keys) for x in elig_rows]
    for s, c in zip(d1, contrib):
        if abs(s - (lp + sum(c.values()))) > 1e-6 * max(1.0, abs(s)):
            raise AssertionError('the per-feature contributions do not sum to the gnb score')
    return d1, contrib


# ------------------------------------------------------------------------------------------- stands
def stand_structure(runs85, meta_docs, sc):
    """[(writer, subjects, [(doc, date, writer, side)])] as step0.py builds the stands (runs85's clause runs merged
    by identical essay lists)."""
    merged = {}
    for r in runs85['clause']:
        k = (r['writer'], tuple(r['essays']))
        merged.setdefault(k, {'writer': r['writer'], 'essays': list(r['essays']), 'subjects': []})
        merged[k]['subjects'].append(r['subject'])
    out = []
    for s in merged.values():
        es = []
        for d in s['essays']:
            w = meta_docs[d]['attribution'].lower()
            es.append((d, meta_docs[d]['date_used'], w, sc.side_of_writer(w)))
        out.append((s['writer'], tuple(s['subjects']), es))
    return out


def build_stands(sc, structure, paras_by_doc, axis, sign=1.0):
    """sc.Stand objects whose paragraphs carry (sign * score on the axis, 0.0) as their one read."""
    sts = []
    for writer, subjects, es in structure:
        ess = []
        for d, date, w, side in es:
            ps = [sc.Paragraph(p['unit_id'], [(sign * p[axis], 0.0)], words=p['words'], planned_reads=1)
                  for p in paras_by_doc.get(d, [])]
            if ps:
                ess.append(sc.Essay(d, date, w, side, ps))
        sts.append(sc.Stand(writer, subjects, ess))
    return sts


def windows(sc, sts):
    """Distinct available reading-A windows with delta, t and class, computed by stepclass88's own functions."""
    seen, out = set(), []
    for st in sts:
        side = st.essays[0].side if st.essays else ''
        for a, b in sc.reading_windows(sc.looks_of(st), 'A'):
            key = (st.writer.lower(), a.key, b.key)
            row = {'key': key, 'writer': st.writer.lower(), 'side': side, 'stand': '+'.join(st.subjects),
                   'dates': (str(a.date), str(b.date)), 'dup': key in seen}
            if min(a.q, b.q) < 2:
                row.update(available=False)
            else:
                se1, se2 = sc.se_rule_b(a, 'h'), sc.se_rule_b(b, 'h')
                delta = sc.look_place(b, 'h') - sc.look_place(a, 'h')
                cls, t = sc.class_coordinate(delta, se1, se2, a.q, b.q, 0.0)
                row.update(available=True, delta=delta, t=t, cls=cls)
            seen.add(key)
            out.append(row)
    return out


def check_against_module(sc, sts, wins):
    per = sc.classify_stands(sts, 'B', reading='A', steps={'h': 0.0, 'd': 0.0})
    mod = {s.key: s for _, ss in per for s in ss}
    for w in wins:
        s = mod[w['key']]
        if w['available'] != s.available or (w['available'] and (s.h != w['cls'] or s.d != 0)):
            raise AssertionError(f"window {w['key']}: own class {w.get('cls')} != module's {s.h}")


def binom_two_sided(k, n):
    if n == 0:
        return 1.0
    cdf = sum(math.comb(n, i) for i in range(0, k + 1)) / 2 ** n
    sf = sum(math.comb(n, i) for i in range(k, n + 1)) / 2 ** n
    return min(1.0, 2 * min(cdf, sf))


def sign_imbalance(wins):
    av = [w for w in wins if w['available'] and not w['dup']]
    pos = sum(1 for w in av if w['delta'] > 0)
    neg = sum(1 for w in av if w['delta'] < 0)
    zero = len(av) - pos - neg
    n = pos + neg
    p = binom_two_sided(pos, n)
    return {'n_plus': pos, 'n_minus': neg, 'zero_dropped': zero, 'n': n, 'p': p, 'warning': p < 0.05}


def vname(res):
    return res['verdict'].name


def test_axis(sc, structure, paras_by_doc, axis):
    """(d) on one axis: both orientations, pooled, per side, without Hamilton; plus (f)."""
    out = {}
    for o, sign in (('+', 1.0), ('-', -1.0)):
        sts = build_stands(sc, structure, paras_by_doc, axis, sign)
        r = sc.direction_check(sts, READER, rule='B', reading='A', steps={'h': 0.0, 'd': 0.0}, jitter_complete=True)
        out[o] = {'pooled': vname(r), 'counts': r['verdict'].counts(), 'W_all': r['W_all'],
                  'W_unavailable': r['W_unavailable'],
                  'per_side': {k: (v.name, v.counts()) for k, v in r['per_side'].items()},
                  'without': (r['without'][0], r['without'][1].name, r['without'][1].counts())}
    sts = build_stands(sc, structure, paras_by_doc, axis, 1.0)
    wins = windows(sc, sts)
    check_against_module(sc, sts, wins)
    av = [w for w in wins if w['available'] and not w['dup']]
    out['M'] = sum(1 for w in av if w['cls'] != 0)
    out['falls'] = sum(1 for w in av if w['cls'] < 0)
    out['rises'] = sum(1 for w in av if w['cls'] > 0)
    out['W'] = len(av)
    out['not_available'] = sum(1 for w in wins if not w['available'] and not w['dup'])
    out['passes'] = all(out[o]['pooled'] in PASSING for o in '+-')
    out['branch'] = [f"{o}: {out[o]['pooled']}" for o in '+-' if out[o]['pooled'] in FAILING]
    out['sign'] = {'pooled': sign_imbalance(wins)}
    for side in sorted({w['side'] for w in wins}):
        out['sign'][side] = sign_imbalance([w for w in wins if w['side'] == side])
    out['_windows'] = wins
    return out


def evaluate(sc, structure, paras_by_doc):
    """The gate on D1-D3; the PASS / FAIL, qualifiers, warnings and the flag that would qualify a pooled WITH."""
    res = {a: test_axis(sc, structure, paras_by_doc, a) for a in AXES}
    passed = all(res[a]['passes'] for a in AXES)
    quals, warns = [], []
    for a in AXES:
        for o in '+-':
            for side, (v, c) in res[a][o]['per_side'].items():
                if v in FAILING:
                    quals.append(f"the {side}s' own {AXIS_NAME[a]} moved along its runs (Amendment v2.1 (d), {a}, "
                                 f"{v}, orientation {o}); its verdict cannot be read apart from style.")
            w, v, c = res[a][o]['without']
            if v in FAILING:
                quals.append(f"without Hamilton, the {AXIS_NAME[a]} moved along the runs (Amendment v2.1 (d), {a}, "
                             f"{v}, orientation {o}); that line cannot be read apart from style.")
        for k, s in res[a]['sign'].items():
            if s['warning']:
                d = 'rose' if s['n_plus'] > s['n_minus'] else 'fell'
                warns.append(f"{a} ({AXIS_NAME[a]}, {k}): the format score {d} in "
                             f"{max(s['n_plus'], s['n_minus'])} of {s['n']} steps, p = {s['p']:.3g}; a drift in "
                             'style along the runs is not ruled out')
    churn_only = (not passed) and all(not any(res[a][o]['pooled'] == 'WITH' for o in '+-') for a in AXES)
    return {'pass': passed, 'axes': res, 'qualifiers': quals, 'warnings': warns,
            'side_qualified': any('s\' own' in q for q in quals),
            'without_hamilton_qualified': any(q.startswith('without Hamilton') for q in quals),
            'with_would_be_qualified': bool(quals or warns), 'churn_branch_only': churn_only}


# ------------------------------------------------------------------------------------------- (e) the estimator
def estimator(units):
    """units: [(writer, [scores])] for distinct (writer, date) pairs. A2.3 (e)."""
    us = [(w, xs) for w, xs in units if len(xs) >= 2]
    num = sum((len(xs) - 1) * statistics.variance(xs) for _, xs in us)
    den = sum(len(xs) - 1 for _, xs in us)
    sw2 = num / den if den else float('nan')
    by = {}
    for w, xs in us:
        by.setdefault(w, []).append((statistics.fmean(xs), len(xs)))
    ss, dfb, inv = 0.0, 0, []
    for w, ms in by.items():
        if len(ms) >= 2:
            mbar = statistics.fmean(m for m, _ in ms)
            ss += sum((m - mbar) ** 2 for m, _ in ms)
            dfb += len(ms) - 1
            inv += [1 / q for _, q in ms]
    sb2 = ss / dfb if dfb else float('nan')
    tau2 = max(0.0, sb2 - sw2 * statistics.fmean(inv)) if inv else float('nan')
    sw = math.sqrt(sw2)
    return {'s_w': sw, 's_b': math.sqrt(sb2), 'tau_over_s_w': math.sqrt(tau2) / sw if sw else float('nan'),
            'units': len(us), 'units_in_s_b': len(inv)}


# ------------------------------------------------------------------------------------------- the run
def compute(paras, meta_docs, runs85, sc, out_dir):
    spelling = B.load_spelling_map()
    forms = sorted(set(spelling) | set(B.FIXED_MAP))
    bad, det, elig = identity(paras, spelling, sc, out_dir)
    if bad:
        return None, {'identity_stop': bad, 'detail': det}
    # sides for the documents read here only (the metadata also lists documents outside the 70, on neither side)
    side = {p['document']: sc.side_of_writer(meta_docs[p['document']]['attribution'].lower()) for p in elig}
    ok, a, fails = BC.check([{'document': p['document'], 'side': side[p['document']], 'blinded': p['blinded']}
                             for p in elig], os.path.join(out_dir, OUT_SIDE), 'format gate identity check (F1)', forms)
    if round(a, 4) != AUC_F1:
        return None, {'identity_stop': [f'side AUC {a:.4f} != {AUC_F1}'], 'detail': det}
    r, stop = gate_from_eligible(elig, side, meta_docs, runs85, sc, forms)
    if stop:
        return None, {'identity_stop': stop, 'detail': det}
    r.update(side_auc=a, identity=det)
    return r, None


def gate_from_eligible(elig, side, meta_docs, runs85, sc, forms, n_keys=N_KEYS):
    """Everything after the identity checks: features, the one fit, the three scores, the stands, (d)-(f), (e)'s
    estimator. (The tests run it on made-up eligible paragraphs.)"""
    rows = []
    for p in elig:
        f, w = BC.features(p['blinded'], forms)
        rows.append({k: 1000.0 * v / w for k, v in f.items()})
    keys = sorted({k for r in rows for k in r})
    if n_keys is not None and len(keys) != n_keys:
        return None, [f'{len(keys)} feature keys, not {n_keys}']
    labels = [1 if side[p['document']] == 'opponent' else 0 for p in elig]
    d1, contrib = score_rows(rows, labels, keys)
    paras_by_doc = {}
    for p, r, s, c in zip(elig, rows, d1, contrib):
        paras_by_doc.setdefault(p['document'], []).append(
            {'unit_id': p['unit_id'], 'words': p['words'], 'D1': s, 'D2': r.get('char:,', 0.0),
             'D3': r.get('capitalised', 0.0), 'contrib': c})
    structure = stand_structure(runs85, meta_docs, sc)
    ev = evaluate(sc, structure, paras_by_doc)
    # (e) the estimator per axis: distinct (writer, date) units
    est = {}
    docs_in = {d for _, _, es in structure for d, _, _, _ in es}
    for ax in AXES:
        u = {}
        for d in sorted(docs_in):
            m = meta_docs[d]
            u.setdefault((m['attribution'].lower(), m['date_used']), []).extend(p[ax] for p in paras_by_doc.get(d, []))
        est[ax] = estimator([(w, xs) for (w, _), xs in sorted(u.items())])
    return {'ev': ev, 'est': est, 'structure': structure, 'paras_by_doc': paras_by_doc, 'keys': keys}, None


def look_rows(sc, structure, paras_by_doc):
    """(e): each stand's looks with the three scores (mean, median, error) in date order."""
    out = []
    for writer, subjects, es in structure:
        by = {}
        for d, date, w, side in es:
            by.setdefault(date, []).append(d)
        looks = []
        for date in sorted(by):
            ps = [p for d in sorted(by[date]) for p in paras_by_doc.get(d, [])]
            row = {'date': date, 'essays': sorted(by[date]), 'q': len(ps)}
            for ax in AXES:
                xs = [p[ax] for p in ps]
                row[ax] = (statistics.fmean(xs) if xs else None, statistics.median(xs) if xs else None,
                           statistics.stdev(xs) / math.sqrt(len(xs)) if len(xs) >= 2 else None)
            looks.append(row)
        out.append((writer, subjects, looks))
    return out


def feature_split(r, keys):
    """For each distinct window moved on D1: its delta split into the 13 features' contributions."""
    ps = r['paras_by_doc']
    out = []
    w1 = r['ev']['axes']['D1']['_windows']
    for w in w1:
        if not w['available'] or w['dup'] or w['cls'] == 0:
            continue
        _, k1, k2 = w['key']
        a = [p for d in k1 for p in ps[d]]
        b = [p for d in k2 for p in ps[d]]
        split = {k: statistics.fmean(p['contrib'][k] for p in b) - statistics.fmean(p['contrib'][k] for p in a)
                 for k in keys}
        out.append({'window': w['key'], 'delta': w['delta'], 'class': w['cls'], 'split': split})
    return out


def fmt_v(res, ax, o):
    x = res['axes'][ax][o]
    return f"{x['pooled']} ({x['counts']})"


def report(r, sc, hashes):
    ev, est = r['ev'], r['est']
    L = ['# Format gate (tracker #92, computing tracker #93\'s Amendment v2.0, A2.3)', '',
         f"**Gate: {'PASS' if ev['pass'] else 'FAIL'}.** Pass needs each of D1-D3 pooled NO COUNT or UNDECIDED in "
         'both orientations (A2.3 (d)).', '',
         '| test | orientation + | orientation − | W | not available | M | falls | rises | passes |',
         '|---|---|---|---|---|---|---|---|---|']
    for ax in AXES:
        x = ev['axes'][ax]
        L.append(f"| {ax} {AXIS_NAME[ax]} | {fmt_v(ev, ax, '+')} | {fmt_v(ev, ax, '-')} | {x['W']} | "
                 f"{x['not_available']} | {x['M']} | {x['falls']} | {x['rises']} | {'yes' if x['passes'] else 'NO'} |")
    L += ['', '## Per side and without Hamilton (qualifiers, never a stop)', '',
          '| test | line | orientation + | orientation − |', '|---|---|---|---|']
    for ax in AXES:
        x = ev['axes'][ax]
        for side in sorted(x['+']['per_side']):
            L.append(f"| {ax} | {side} | {' '.join(x['+']['per_side'][side])} | {' '.join(x['-']['per_side'][side])} |")
        L.append(f"| {ax} | without Hamilton | {x['+']['without'][1]} {x['+']['without'][2]} | "
                 f"{x['-']['without'][1]} {x['-']['without'][2]} |")
    L += ['', 'Qualifiers: ' + ('; '.join(ev['qualifiers']) if ev['qualifiers'] else 'none.'),
          f"Flag that would make a pooled WITH qualified: {'set' if ev['with_would_be_qualified'] else 'not set'}.",
          '', '## (f) The raw sign imbalance (beside, never a stop)', '',
          '| test | line | n+ | n− | Δ = 0 dropped | n | p (two-sided) | warning |', '|---|---|---|---|---|---|---|---|']
    for ax in AXES:
        for k, s in ev['axes'][ax]['sign'].items():
            L.append(f"| {ax} | {k} | {s['n_plus']} | {s['n_minus']} | {s['zero_dropped']} | {s['n']} | {s['p']:.4f} | "
                     f"{'WARNING' if s['warning'] else 'no'} |")
    L += ['', 'Warnings: ' + ('; '.join(ev['warnings']) if ev['warnings'] else 'none.'), '',
          '## (e) Essay-to-essay variation (diagnostic only)', '',
          '| test | s_w | s_b | τ̂/s_w | units (q ≥ 2) | units in s_b |', '|---|---|---|---|---|---|']
    for ax in AXES:
        e = est[ax]
        L.append(f"| {ax} | {e['s_w']:.4f} | {e['s_b']:.4f} | {e['tau_over_s_w']:.3f} | {e['units']} | {e['units_in_s_b']} |")
    L += ['', 'If the gate failed: churn branch alone (no WITH in any test, either orientation): '
          f"{ev['churn_branch_only'] if not ev['pass'] else 'n/a (passed)'}.", '',
          '## The A2.1 sentence, filled', '',
          '> Blinding: the reader protocol\'s side check was not passed (a punctuation-only classifier tells the sides '
          'apart with AUC 0.649 after the one allowed fix, pass line 0.60; comma rate and sentence length carry it). '
          'For this check it is disclosed, not a gate: a style difference between the sides can shift a whole '
          'writer\'s placements but cancels in every step of one writer\'s run. Whether punctuation moves along the '
          'runs was tested before any draw on three axes, each by this check\'s own sign test in both directions '
          f"(Amendment v2.1): the combined punctuation score {fmt_v(ev, 'D1', '+')} / {fmt_v(ev, 'D1', '-')}; the comma "
          f"rate alone {fmt_v(ev, 'D2', '+')} / {fmt_v(ev, 'D2', '-')}; the sentence-start rate alone "
          f"{fmt_v(ev, 'D3', '+')} / {fmt_v(ev, 'D3', '-')}. Style on any other axis was not tested.", '',
          '## (e) The per-run table', '',
          'Each stand in date order: looks (date, essays, q, then per test mean / median / error), then windows '
          '(per test Δ, t, class: − falls, 0 still, + rises, n/a not available). A window shared by two stands is '
          'counted once ("dup" marks the repeat).', '']
    wins = {ax: {} for ax in AXES}
    for ax in AXES:
        for w in ev['axes'][ax]['_windows']:
            wins[ax].setdefault((w['key'], w['stand']), w)
    for (writer, subjects, looks) in look_rows(sc, r['structure'], r['paras_by_doc']):
        L.append(f"### {writer}: {'+'.join(subjects)}")
        L.append('')
        L.append('| date | essays | q | D1 mean / median / se | D2 mean / median / se | D3 mean / median / se |')
        L.append('|---|---|---|---|---|---|')
        for lk in looks:
            cells = []
            for ax in AXES:
                m, md, se = lk[ax]
                cells.append('—' if m is None else f"{m:.3f} / {md:.3f} / {'n/a' if se is None else f'{se:.3f}'}")
            L.append(f"| {lk['date']} | {', '.join(lk['essays'])} | {lk['q']} | " + ' | '.join(cells) + ' |')
        L.append('')
        L.append('| window | D1 Δ (t) class | D2 Δ (t) class | D3 Δ (t) class | |')
        L.append('|---|---|---|---|---|')
        for (key, stand), w1 in wins['D1'].items():
            if stand != '+'.join(subjects) or key[0] != writer.lower():
                continue
            cells = []
            for ax in AXES:
                w = wins[ax][(key, stand)]
                if not w['available']:
                    cells.append('n/a')
                else:
                    c = {-1: '−', 0: '0', 1: '+'}[w['cls']]
                    cells.append(f"{w['delta']:+.3f} ({w['t']:.3f}) {c}")
            L.append(f"| {w1['dates'][0]} → {w1['dates'][1]} | " + ' | '.join(cells) + f" | {'dup' if w1['dup'] else ''} |")
        L.append('')
    L += ['## (e) Windows moved on D1, split into the 13 features\' contributions', '']
    fs = feature_split(r, r['keys'])
    if not fs:
        L.append('No distinct window moved on D1.')
    else:
        L.append('| window | Δ | class | ' + ' | '.join(f'`{k}`' for k in r['keys']) + ' |')
        L.append('|---|---|---|' + '---|' * len(r['keys']))
        for f in fs:
            L.append(f"| {f['window'][0]} {f['window'][1]} → {f['window'][2]} | {f['delta']:+.3f} | {f['class']:+d} | "
                     + ' | '.join(f"{f['split'][k]:+.3f}" for k in r['keys']) + ' |')
    L += ['', '## Hashes', ''] + [f'- `{k}`: {v}' for k, v in hashes.items()] + [
        '', 'Declared builder readings: window Δ, t and class computed with stepclass88\'s own functions and checked '
        'window by window against direction_check; (e)\'s s_w over every unit with q ≥ 2 and mean(1/q) over the '
        'units in s_b; (f) pooled and per side.', '', 'tracker #92 / tracker #93']
    return '\n'.join(L) + '\n', fs


def main(argv, out_dir=HERE):
    word = argv[argv.index('--word') + 1] if '--word' in argv and argv.index('--word') + 1 < len(argv) else None
    rec = {'utc': utc(), 'argv': argv, 'head': git('rev-parse', 'HEAD').stdout.strip(),
           'script_sha256': sha_file(os.path.abspath(__file__)), 'pin_change': PIN_CHANGE}
    logp = os.path.join(out_dir, LOG)

    def log(**k):
        rec.update(k)
        with open(logp, 'a', encoding='utf-8') as f:
            f.write(json.dumps(rec, ensure_ascii=False) + '\n')

    why = guard(word, out_dir)
    if why:
        log(outcome='refused', why=why)
        print('format_gate.py refused:\n  ' + '\n  '.join(why))
        return 2
    try:
        sc = load_sc()
        paras = [json.loads(l) for l in open(os.path.join(HERE, 'paragraphs.jsonl'), encoding='utf-8')]
        meta = json.load(open(os.path.join(RUNS, '20261027-corpus-count', 'corpus-metadata.json'), encoding='utf-8'))
        meta_docs = {d['document_id']: d for d in meta['documents']}
        runs85 = json.load(open(os.path.join(RUNS, '20261028-first-real-check', 'runs85.json'), encoding='utf-8'))
        r, stop = compute(paras, meta_docs, runs85, sc, out_dir)
        if stop:
            log(outcome='identity STOP', **stop)
            print('IDENTITY STOP:', stop['identity_stop'])
            return 1
        hashes = {'format_gate.py sha256': rec['script_sha256'], 'stepclass88.py sha256': SC_SHA,
                  'blinding_check.py sha256': sha_file(os.path.join(HERE, 'blinding_check.py')),
                  'blind.py sha256': sha_file(os.path.join(HERE, 'blind.py')), 'word': word, 'HEAD': rec['head']}
        for p in BLOBS:
            hashes[os.path.relpath(p, REPO) + ' sha256'] = sha_file(p)
        md, fs = report(r, sc, hashes)
        ev = r['ev']
        js = {'tracker': '#92 (computing #93)', 'pass': ev['pass'], 'hashes': hashes, 'side_auc': r['side_auc'],
              'axes': {a: {k: v for k, v in ev['axes'][a].items() if k != '_windows'} for a in AXES},
              'qualifiers': ev['qualifiers'], 'warnings': ev['warnings'], 'side_qualified': ev['side_qualified'],
              'without_hamilton_qualified': ev['without_hamilton_qualified'],
              'with_would_be_qualified': ev['with_would_be_qualified'], 'churn_branch_only': ev['churn_branch_only'],
              'estimator': r['est'], 'd1_moved_windows_feature_split': [
                  {'window': list(f['window']), 'delta': f['delta'], 'class': f['class'], 'split': f['split']}
                  for f in fs], 'feature_keys': r['keys']}
        jtxt = json.dumps(js, indent=1, ensure_ascii=False, default=list)
    except Exception as e:                                    # noqa: BLE001
        log(outcome='crash', error=f'{e.__class__.__name__}: {e}', traceback=traceback.format_exc()[-3000:])
        print('CRASH (logged only):', e)
        return 3
    open(os.path.join(out_dir, OUT_MD), 'w', encoding='utf-8').write(md)
    open(os.path.join(out_dir, OUT_JSON), 'w', encoding='utf-8').write(jtxt)
    log(outcome='computed', gate='PASS' if ev['pass'] else 'FAIL', md_sha256=sha(md), json_sha256=sha(jtxt))
    print(f"format gate: {'PASS' if ev['pass'] else 'FAIL'}")
    return 0


if __name__ == '__main__':
    sys.exit(main(sys.argv[1:]))
