"""tracker #92 / tracker #93: the required tests T1-T11 of Amendment v2.0 A2.7 for format_gate.py, on MADE-UP data
only. The stand structure is the real one (runs85.json's clause runs and the metadata's dates and attributions);
every paragraph score is made up here. No test opens paragraphs.jsonl (asserted for every test).
Run: ~/.venvs/obelisk/bin/python -m pytest records/runs/20261028-direction-check-run/test_format_gate.py -q -p no:cacheprovider
tracker #92 / tracker #93
"""
import builtins
import json
import os
import random
import sys

import pytest

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
sys.dont_write_bytecode = True
import format_gate as FG  # noqa: E402

SC = FG.load_sc()
META = {d['document_id']: d for d in json.load(open(os.path.join(FG.RUNS, '20261027-corpus-count',
                                                                   'corpus-metadata.json')))['documents']}
RUNS85 = json.load(open(os.path.join(FG.RUNS, '20261028-first-real-check', 'runs85.json')))
STRUCT = FG.stand_structure(RUNS85, META, SC)
DOCS = sorted({d for _, _, es in STRUCT for d, _, _, _ in es})
PAT = [-1.5, -1.0, -0.5, -0.2, 0.2, 0.5, 1.0, 1.5]        # q = 8, mean 0, sd about 1
BIG, TINY = 10.0, 0.01


@pytest.fixture(autouse=True)
def never_open_paragraphs(monkeypatch):
    opened = []
    real = builtins.open

    def spy(p, *a, **k):
        opened.append(os.path.basename(str(p)))
        return real(p, *a, **k)
    monkeypatch.setattr(builtins, 'open', spy)
    yield
    monkeypatch.setattr(builtins, 'open', real)
    assert 'paragraphs.jsonl' not in opened


def made_up(levels=None, q=None):
    """paras_by_doc with PAT around 0 on every axis, plus levels[axis][doc]; cato-7 has one paragraph as in the
    real eligible set (so W = 60)."""
    levels = levels or {}
    out = {}
    for d in DOCS:
        n = (q or {}).get(d, 1 if d == 'cato-7' else len(PAT))
        pat = PAT[:n] if n <= len(PAT) else PAT
        out[d] = [{'unit_id': f'{d}-u{k}', 'words': 100,
                   **{ax: pat[k] + levels.get(ax, {}).get(d, 0.0) for ax in FG.AXES}} for k in range(n)]
    return out


def writer_dates():
    by = {}
    for d in DOCS:
        by.setdefault(META[d]['attribution'].lower(), set()).add(META[d]['date_used'])
    return {w: sorted(v) for w, v in by.items()}


def count(paras, axis='D1'):
    wins = FG.windows(SC, FG.build_stands(SC, STRUCT, paras, axis))
    av = [w for w in wins if w['available'] and not w['dup']]
    return (sum(1 for w in av if w['cls'] > 0), sum(1 for w in av if w['cls'] < 0), len(av),
            sum(1 for w in av if w['delta'] > 0))


def staircase(axis, targets, size=BIG, positive_only=False):
    """Per-writer monotone levels: a jump at chosen (writer, date) pairs raises (or lowers) every later essay of
    that writer. targets: {writer filter -> (direction, number of distinct windows wanted)}. Greedy, deterministic.
    With positive_only, counts windows with delta > 0 instead of windows past t."""
    lv = {}
    wd = writer_dates()
    for filt, (sign, n) in targets.items():
        writers = [w for w in sorted(wd) if filt(w)]
        cand = [(w, dte) for w in writers for dte in wd[w][1:]]
        got = 0
        for w, dte in cand:
            trial = dict(lv)
            for d in DOCS:
                if META[d]['attribution'].lower() == w and META[d]['date_used'] >= dte:
                    trial[d] = trial.get(d, 0.0) + sign * size
            k = _own(trial, axis, filt, sign, positive_only)
            if k <= n:                                   # monotone per writer: no window moves the other way
                lv, got = trial, k
            if got == n:
                break
        assert got == n, (n, got)
    return lv


def _own(lv, axis, filt, sign, positive_only):
    wins = FG.windows(SC, FG.build_stands(SC, STRUCT, made_up({axis: lv}), axis))
    av = [w for w in wins if w['available'] and not w['dup'] and filt(w['writer'])]
    if positive_only:
        return sum(1 for w in av if w['delta'] > 0)
    return sum(1 for w in av if (w['cls'] > 0 if sign > 0 else w['cls'] < 0))


ALL = lambda w: True                                       # noqa: E731
DEF = lambda w: w.startswith('publius')                    # noqa: E731
OPP = lambda w: not w.startswith('publius')                # noqa: E731
HAM = lambda w: w == FG.HAMILTON                           # noqa: E731
NOT_HAM = lambda w: w != FG.HAMILTON                       # noqa: E731


def ev_on(axis, lv, q=None):
    return FG.evaluate(SC, STRUCT, made_up({axis: lv}, q))


# ------------------------------------------------------------------------------------------- T1-T6, T8, T11 per axis
@pytest.mark.parametrize('axis', FG.AXES)
def test_T1_still_passes(axis):
    ev = ev_on(axis, {})
    assert ev['pass'] and ev['axes'][axis]['W'] == 60 and ev['axes'][axis]['M'] == 0


@pytest.mark.parametrize('axis', FG.AXES)
def test_T2_steady_fall_fails(axis):
    wd = writer_dates()
    lv = {d: -5.0 * wd[META[d]['attribution'].lower()].index(META[d]['date_used']) for d in DOCS}
    ev = ev_on(axis, lv)
    x = ev['axes'][axis]
    assert x['+']['pooled'] == 'WITH' and x['-']['pooled'] == 'AGAINST' and not ev['pass']
    assert all(ev['axes'][a]['passes'] for a in FG.AXES if a != axis)


@pytest.mark.parametrize('axis', FG.AXES)
def test_T3_few_rises_need_the_mirror(axis):
    lv = staircase(axis, {ALL: (+1, 10)})
    ev = ev_on(axis, lv)
    x = ev['axes'][axis]
    assert x['W'] == 60 and x['rises'] == 10 and x['falls'] == 0
    assert x['+']['pooled'] == 'UNDECIDED' and x['-']['pooled'] == 'WITH' and not ev['pass']
    assert x['+']['pooled'] in FG.PASSING                 # orientation + alone would have passed


@pytest.mark.parametrize('axis', FG.AXES)
def test_T4_churn_fails_by_the_churn_branch(axis):
    wd = writer_dates()
    lv = {d: BIG * (wd[META[d]['attribution'].lower()].index(META[d]['date_used']) % 2) for d in DOCS}
    ev = ev_on(axis, lv)
    x = ev['axes'][axis]
    assert 20 <= x['M'] and abs(x['rises'] - x['falls']) <= x['M'] / 2
    assert 'AGAINST' in (x['+']['pooled'], x['-']['pooled']) and 'WITH' not in (x['+']['pooled'], x['-']['pooled'])
    assert not ev['pass'] and ev['churn_branch_only']


@pytest.mark.parametrize('axis', FG.AXES)
def test_T5_side_cancellation_passes_with_both_side_qualifiers(axis):
    lv = staircase(axis, {DEF: (+1, 10), OPP: (-1, 10)})
    ev = ev_on(axis, lv)
    x = ev['axes'][axis]
    assert x['M'] == 20 and x['+']['pooled'] == x['-']['pooled'] == 'UNDECIDED' and ev['pass']
    for side in ('defender', 'opponent'):
        assert {x['+']['per_side'][side][0], x['-']['per_side'][side][0]} & set(FG.FAILING)
    assert any("defenders' own" in q for q in ev['qualifiers']) and any("opponents' own" in q for q in ev['qualifiers'])
    assert ev['side_qualified'] and ev['with_would_be_qualified']


@pytest.mark.parametrize('axis', FG.AXES)
def test_T6_a_look_of_one_paragraph_is_not_available_and_counted(axis):
    ev = ev_on(axis, {}, q={'federalist-23': 1})
    x = ev['axes'][axis]
    base = ev_on(axis, {})['axes'][axis]
    assert x['not_available'] > base['not_available'] and x['W'] == base['W'] - (x['not_available'] - base['not_available'])
    assert x['+']['W_unavailable'] == x['not_available']


@pytest.mark.parametrize('axis', FG.AXES)
def test_T8_sign_warning_without_a_verdict(axis):
    lv = staircase(axis, {ALL: (+1, 40)}, size=TINY, positive_only=True)
    ev = ev_on(axis, lv)
    x = ev['axes'][axis]
    s = x['sign']['pooled']
    assert x['M'] == 0 and x['+']['pooled'] == x['-']['pooled'] == 'NO COUNT' and ev['pass']
    assert s['n_plus'] == 40 and s['warning'] and ev['warnings'] and ev['with_would_be_qualified']


@pytest.mark.parametrize('axis', FG.AXES)
def test_T11_without_hamilton(axis):
    lv = staircase(axis, {NOT_HAM: (+1, 8), HAM: (-1, 4)})
    ev = ev_on(axis, lv)
    x = ev['axes'][axis]
    assert x['M'] == 12 and x['+']['pooled'] == x['-']['pooled'] == 'UNDECIDED' and ev['pass']
    wo = {x['+']['without'][1], x['-']['without'][1]}
    assert wo == {'WITH', 'AGAINST'} and 'W=27' in x['+']['without'][2]
    assert ev['without_hamilton_qualified'] and ev['with_would_be_qualified']


# ------------------------------------------------------------------------------------------- T7 identity
def test_T7_identity_refuses_an_altered_unit():
    import blind as B
    units = []
    for k, raw in enumerate(['A made-up paragraph — with a dash: and a colon. ' * 8,
                             'Another made-up one, with commas, many commas. ' * 9, 'Short. ' * 70]):
        t, q, w = B.blind(raw, {}, fix=True)
        units.append({'unit_id': f'u{k}', 'raw': raw, 'blinded': t, 'blinded_sha256': FG.sha(t)})
    assert FG.whole_scope(units, {})[0] == []
    units[1] = dict(units[1], raw=units[1]['raw'] + ' Altered.')
    assert FG.whole_scope(units, {})[0] == ['u1']


# ------------------------------------------------------------------------------------------- T9 comma drift alone
def test_T9_comma_drift_alone_fails_D2_not_D1():
    rng = random.Random(9)
    wd = writer_dates()
    rows, labels, docs = [], [], []
    for d in DOCS:
        w = META[d]['attribution'].lower()
        rank = wd[w].index(META[d]['date_used'])
        n = 1 if d == 'cato-7' else 8
        opp = SC.side_of_writer(w) == 'opponent'
        for k in range(n):
            # the comma rate drifts up along every writer's series, the same on both sides, so the side-trained
            # combined score gives it almost no weight; the rare marks carry the side signal (A2.3 (a'))
            frac = rank / max(1, len(wd[w]) - 1)              # 0 at a writer's first date, 1 at his last
            r = {'char:,': 60 + 40.0 * frac + rng.gauss(0, 5), 'char:.': 40 + rng.gauss(0, 6),
                 'char:;': 10 + rng.gauss(0, 4), 'capitalised': 35 + rng.gauss(0, 6)}
            for mark, p, scale in (('char:?', 0.25, 30.0), ('char:(', 0.15, 25.0), ('char:"', 0.2, 40.0)):
                r[mark] = (scale * rng.random()) if rng.random() < p * (1.5 if opp else 1.0) else 0.0
            rows.append(r)
            labels.append(1 if opp else 0)
            docs.append(d)
    keys = sorted({k for r in rows for k in r})
    d1, contrib = FG.score_rows(rows, labels, keys)
    paras = {}
    for i, (d, r, s) in enumerate(zip(docs, rows, d1)):
        paras.setdefault(d, []).append({'unit_id': f'{d}-u{i}', 'words': 100, 'D1': s, 'D2': r['char:,'],
                                        'D3': r['capitalised']})
    ev = FG.evaluate(SC, STRUCT, paras)
    assert ev['axes']['D1']['passes'], ev['axes']['D1']['+']
    assert not ev['axes']['D2']['passes'] and not ev['pass']
    assert ev['axes']['D3']['passes']


# ------------------------------------------------------------------------------------------- T10 the guard
def a_commit_not_in_head():
    refs = FG.git('for-each-ref', '--format=%(objectname)', 'refs/heads').stdout.split()
    for r in refs:
        if FG.git('merge-base', '--is-ancestor', r, 'HEAD').returncode != 0:
            return r
    pytest.skip('every local branch tip is in HEAD\'s history')


def test_T10_guard_refusals_are_logged_and_open_nothing(tmp_path):
    out = str(tmp_path)
    cases = [[], ['--word'], ['--word', 'deadbeef'], ['--word', a_commit_not_in_head()], ['--word', '3378cfa']]
    for argv in cases:
        assert FG.main(argv, out_dir=out) == 2
    open(os.path.join(out, FG.OUT_MD), 'w').write('present')
    assert FG.main(['--word', 'bcc0423'], out_dir=out) == 2
    log = [json.loads(l) for l in open(os.path.join(out, FG.LOG))]
    assert len(log) == len(cases) + 1 and all(r['outcome'] == 'refused' for r in log)
    assert any('3378cfa' in ' '.join(r['why']) and 'header block' in ' '.join(r['why']) for r in log)
    assert 'exists already' in ' '.join(log[-1]['why'])


def test_T10_the_exact_line_is_tested_by_its_place_not_its_words():
    t3378 = FG.git('show', f'3378cfa:{FG.PROTO_REL}').stdout
    tin = FG.git('show', f'bcc0423:{FG.PROTO_REL}').stdout
    assert FG.IN_FORCE in t3378 or 'IN FORCE' in t3378            # the words are there in the refused text
    assert not FG.in_force_line_at_header(t3378) and FG.in_force_line_at_header(tin)
    assert FG.guard('bcc0423', '/nonexistent-dir-for-test') == []    # the in-force commit passes the guard


# ------------------------------------------------------------------------------------------- end to end on made-up text
def made_up_eligible():
    rng = random.Random(70)
    words = ['the', 'power', 'of', 'congress', 'states', 'people', 'law', 'union', 'shall', 'may']
    elig = []
    for d in DOCS:
        for k in range(1 if d == 'cato-7' else 6):
            parts = []
            for _ in range(rng.randint(4, 8)):
                ws = [rng.choice(words) for _ in range(rng.randint(8, 20))]
                for _ in range(rng.randint(0, 3)):
                    ws[rng.randrange(1, len(ws))] += rng.choice([',', ';', ','])
                if rng.random() < 0.1:
                    ws[-1] += '?'
                parts.append(' '.join(ws).capitalize() + '.')
            t = ' '.join(parts)
            elig.append({'unit_id': f'{d}-m{k}', 'document': d, 'blinded': t, 'words': len(t.split())})
    return elig


def test_compute_after_identity_with_the_full_metadata(tmp_path, monkeypatch):
    """compute() past its identity checks (stubbed) on made-up eligible paragraphs, with the real metadata, which
    lists documents outside the 70 on neither side: the path that crashed at 2026-10-28T14:33:41Z."""
    elig = made_up_eligible()
    monkeypatch.setattr(FG, 'identity', lambda *a, **k: ([], {'stub': True}, elig))
    monkeypatch.setattr(FG.BC, 'check', lambda *a, **k: (False, FG.AUC_F1, []))
    real = FG.gate_from_eligible
    monkeypatch.setattr(FG, 'gate_from_eligible', lambda *a, **k: real(*a, **dict(k, n_keys=None)))
    r, stop = FG.compute([], META, RUNS85, SC, str(tmp_path))
    assert stop is None and set(r['est']) == set(FG.AXES)


def test_end_to_end_on_made_up_text_through_report_and_json():
    """Made-up texts through features, the one fit, the three tests, the estimator, the per-run table and the JSON."""
    elig = made_up_eligible()
    side = {p['document']: SC.side_of_writer(META[p['document']]['attribution'].lower()) for p in elig}
    r, stop = FG.gate_from_eligible(elig, side, META, RUNS85, SC, [], n_keys=None)
    assert stop is None
    r.update(side_auc=0.5, identity={})
    md, fs = FG.report(r, SC, {'test': 'made up'})
    assert '**Gate:' in md and '## (e) The per-run table' in md and 'τ̂/s_w' in md
    json.dumps({a: {k: v for k, v in r['ev']['axes'][a].items() if k != '_windows'} for a in FG.AXES}, default=list)
