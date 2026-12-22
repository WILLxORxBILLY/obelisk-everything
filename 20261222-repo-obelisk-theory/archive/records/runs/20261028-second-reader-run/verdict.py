"""tracker #95 (R2, the second-reader replicate, W-045): a copy of tracker #92's verdict.py with the
smallest changes (READER names R2; the reads, stops and gate result are this folder's, the plan, the key
(stands.json), the paragraphs and the format gate #92's, each checked against its pin before the key is joined;
blind.py imported from #92's folder by path after its pin; three phrases of [F2]/[F8] that state R1's own figures (a
coin toss at p 0.084, the reviewer's 1.97 multiplier, the reviewer's p 0.16) are cut to the computed numbers, since
R2's figures are not known; header and footer tags '#95'. The verdict lines come from the same calls, unchanged;
second pass, Amendment v3.0 as reviewed at v3.2: R1's log is never scored as R2's (the log's sha256 and its records'
models checked and printed first, A3.5, review94 F4); an identity-test mode (--identity <log> --out <scratch file>,
R1's reader string, never verdict_report.txt, A3.2 (f) 1); the held and projection stops read as stops before any
essay; beside R2's verdict, the notional cost sum, the Claude Code versions, the template's sha256 and every
provider-error pause with its reset and resume times (A3.8); #92's folder checked clean after (S12); tracker #96,
Amendment v4.0 (v4.2) A4.1 (d) and A4.4: the fixed sentence on the two settings beside R2's verdict, and the stopped
first run's call counted in the cost and version lines, by runloop.stopped_logs, its reply never read).
DIFF.md shows every changed line; the text below is #92's except where DIFF.md shows a change.

tracker #92: step 4, the verdict (#91 PROTOCOL.md v1.7 §5.3, §6 step 4 and stops). [F3] Run once on the real
reads at 2026-10-28T15:03:10Z (verdict_report.txt, committed at 6dd16d6); rerun after review92's findings with
text added only (F2, F7, F8), the verdict lines byte-identical.

Order, and why:
  1. The stops record FIRST (runloop's stops.jsonl), before anything else is opened or computed (v1.7 §6, review91
     finding 6): if any final stop fired at steps 2-3 (a call cap, the running-time cap, an outage unresolved in 7
     days, a broken D1 condition), it prints INCOMPLETE and calls nothing else; stepclass88.direction_check is
     never called, because it returns a verdict on the complete steps whenever 90% or more are complete. A stop at
     the gate (1b) means no essay was read: no verdict at all. Reads not yet finished (an item without a final
     outcome and no stop): it refuses; that is not a result.
  2. Only then the key: stands.json (essays -> chosen paragraphs -> opaque ids, written at step 0) is joined to the
     reads here and only here (reader protocol §7.2 step 6). gate_log.jsonl is never opened: a gate read never
     enters the check (§4.1 item 5).
  3. stepclass88 (imported unchanged, sha256 pinned): GOVERNING direction_check(rule='B', reading='A'); beside:
     rule A (A.1's error, repeat_variance='pooled', the pooled re-read variance at its upper bound) on reading A;
     reading B (#86's Option E at k = 3, by removing each qualifying stand's set-aside first look and running
     reading 'A' on the trimmed stands) and reading C, under rule B and under rule A; the keyword subset [E1]
     under rule B. "governing" is written on the rule-B, reading-A line only.
  4. Beside every verdict line, the power-cost sentence (v1.7 §5.3, fixed text); beside the verdict, the reader's
     wobble (pooled re-read sd per coordinate with its upper bound; the share of jitter paragraphs whose five reads
     are identical), each G0 version's result, the date lines the reads ran under, and the sentence about the
     added lines (§2.5 (g′)). Never printed: a look's place, a step size, the split of moved steps by coordinate.
Reads: height h = HEIGHT/10, departure d = DEPARTURE (the reader's steps); no conversion (§2.5 (a)). A jitter
paragraph has planned_reads 5, every other 1; a 'missing' read is no read (its step is incomplete).
Declared builder readings (RESULTS §5): B10 the keyword rule counts on the TOOL TEXT ("from tool output only",
reader protocol §3), with that section's tokeniser; B11 a stand enters the keyword subset when all its clauses
lie in one topic's units, and an essay with no assigned paragraph is not a look there.
[F7] Before any verdict the reads log is checked against the plan: a record for an item not in the plan, or more
than one final record for a planned item, stops with no verdict (the reviewer's probe: an extra read was averaged
in silently).
[F2] Beside the governing verdict, computed here from verdict names and counts only (no step size): the earlier
looks shared among the against steps, the leave-one-out counts (essays and paragraphs) and the coin-toss p of the
against share. [F8] Beside the Spearman line: its number of steps and the figure over every available step.
Run (after the reads, on the head's word): python3 -I verdict.py
tracker #92
"""
import datetime as dt
import hashlib
import importlib.util
import json
import math
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import inputs as INP  # noqa: E402  (tracker #95)
import runloop as RL  # noqa: E402
B = INP.load_module('blind', 'blind.py')      # tracker #95: #92's blind.py by path, sha256 checked against hashes.json
INPUT = INP.INPUT                             # tracker #95: the frozen inputs (#92's folder, read only)

RUNS = os.path.dirname(HERE)
SC_PATH = os.path.join(RUNS, '20261028-step-classing', 'stepclass88.py')
SC_SHA = '96b93c650566d1f519449ca7928a498c7d8eb994d9d40740229ee82ddfcbb9d6'
READER = 'R2, claude-sonnet-5-5 on the Claude Code subscription route (D7 option 2)'   # tracker #95
SETTING_SENTENCE = ("The second reader's calls carried two host settings, totalTokensReminder = padded-countdown, "  # #96
                    "which restores the token-budget line of the harness boilerplate, and totalTokensReminderBudget = "
                    "15000000, which fixes the figure in that line at the value the first reader's calls showed; the "
                    "first reader's calls carried the same line, with the same figure, by the server's defaults, with "
                    "neither setting; without the first setting the mid-size model's harness dropped the line (tracker "
                    "#95 DIAGNOSIS.md).")                                       # A4.1 (d) of v4.2, verbatim
K_E = 3
FINAL_STOP_STEPS = ('2', '3')
POWER = ('Error rule: each essay\'s error includes how much its own paragraphs differ (Will, "Change it"). Cost: a '
         'false rule that moves one scale step is caught about 32% of the time instead of 88% under the '
         're-read-wobble-only rule; two steps 86% (98%); three steps 95% (98.5%). Gain: it removes the false "other '
         'way" that the wobble-only rule gives still writers whose essays mix general and particular paragraphs (68% '
         'of tables at 11 paragraphs a look, 74% on these essays\' look sizes, under that rule). (In a simulation: '
         'both measures simulated on the height scale; a wandering stand moving at random in sign in 60% of its '
         'looks by 1, 2 or 3 steps of 0.1; paragraphs scattered with sd 0.15 around the stand, that is 1.5 height '
         'points; re-read wobble 0.10; these essays\' look sizes; 400 made-up tables per case, and 2,000 at 11 '
         'paragraphs a look. Not a property of this reader.)')
ADDED_LINES = ('Before our instructions, the reader also saw a few general lines that are not ours, which Claude Code '
               'adds to every call on your subscription: a sentence saying it is a Claude agent, a note with your '
               'account e-mail, and the date and computer details. They mention nothing of the study, the essays or '
               'their writers.')
TOPIC_UNITS = {'T1': ['const-p025', 'const-p046'], 'T2': ['const-p036', 'const-p039', 'const-p040'],
               'T3': ['const-p042', 'const-p082'], 'T4': ['const-p067', 'const-p068', 'const-p069', 'const-p070'],
               'T5': ['const-p002', 'const-p004']}
KEYWORDS = {
    'T1': ['tax', 'taxes', 'taxation', 'impost', 'imposts', 'excise', 'excises', 'duties', 'revenue', 'revenues',
           'requisition', 'requisitions', 'capitation'],
    'T2': ['army', 'armies', 'standing army', 'militia', 'troops', 'military', 'soldiers'],
    'T3': ['necessary and proper', 'sweeping clause', 'supreme law', 'supremacy', 'pursuance', 'pursuant', 'implied',
           'implication'],
    'T4': ['judicial', 'judiciary', 'judge', 'judges', 'court', 'courts', 'jurisdiction', 'jury', 'juries', 'appeal',
           'appellate'],
    'T5': ['representative', 'representatives', 'representation', 'house of representatives', 'sixty-five',
           'constituents', 'numerous']}


def load_sc():
    got = hashlib.sha256(open(SC_PATH, 'rb').read()).hexdigest()
    if got != SC_SHA:
        raise SystemExit(f'STOP: stepclass88.py sha256 {got} != {SC_SHA}')
    spec = importlib.util.spec_from_file_location('stepclass88', SC_PATH)
    m = importlib.util.module_from_spec(spec)
    sys.modules['stepclass88'] = m
    spec.loader.exec_module(m)
    return m


# ------------------------------------------------------------------------------------------- 1. the stops first
def log_check(planned, recs):
    """[F7] Reasons to refuse: records for items not in the plan; planned items with more than one final record."""
    plan = set(planned)
    why = []
    extra = sorted({r['item'] for r in recs if r['item'] not in plan})
    if extra:
        why.append(f'{len(extra)} item(s) in the reads log are not in the plan: {extra[:5]}')
    n = {}
    for r in recs:
        if r.get('final') in RL.FINAL:
            n[r['item']] = n.get(r['item'], 0) + 1
    dup = sorted(i for i, k in n.items() if k > 1)
    if dup:
        why.append(f'{len(dup)} planned item(s) have more than one final record: {dup[:5]}')
    return why


def incomplete_reason(stops):
    """The first final stop at steps 2-3, or None. Read before anything else (review91 finding 6)."""
    fs = [s for s in stops if s['kind'] in ('broken', 'cap', 'time', 'outage_unresolved')
          and s['step'] in FINAL_STOP_STEPS]
    return fs[0] if fs else None


def gate_stop(stops):
    fs = [s for s in stops if s['kind'] in RL.FINAL_KINDS and s['step'] == '1b']   # tracker #95: + held, projection
    return fs[0] if fs else None


# ------------------------------------------------------------------------------------------- 2. the join
def keyword_topic(text):
    """Reader protocol §3 rule 2: the topic with at least one keyword and a count strictly above every other's."""
    toks = B.tokens(text)
    cnt = {}
    for t, kws in KEYWORDS.items():
        n = 0
        for kw in kws:
            k = B.tokens(kw)
            n += sum(1 for i in range(len(toks) - len(k) + 1) if toks[i:i + len(k)] == k)
        cnt[t] = n
    best = max(cnt.values())
    tops = [t for t, n in cnt.items() if n == best]
    return tops[0] if best > 0 and len(tops) == 1 else None


def build(sc, stands_json, reads_by_oid, raw_by_unit=None):
    """sc.Stand objects with reads; the jitter paragraphs (one object per paragraph); the keyword-subset stands."""
    para_obj = {}
    stands, subset = [], []
    clause_topic = {u: t for t, us in TOPIC_UNITS.items() for u in us}
    for s in stands_json['stands']:
        es, es_sub = [], []
        topics = {clause_topic.get(c) for c in s['subjects']}
        topic = topics.pop() if len(topics) == 1 and None not in topics else None
        for e in s['essays']:
            ps, ps_sub = [], []
            for p in e['paragraphs']:
                if p['oid'] not in para_obj:
                    reads = [(r['height'] / 10.0, float(r['departure'])) for r in reads_by_oid.get(p['oid'], [])]
                    para_obj[p['oid']] = (sc.Paragraph(p['unit_id'], reads, words=p['words'],
                                                       planned_reads=5 if p['jitter'] else 1), p['jitter'])
                ps.append(para_obj[p['oid']][0])
                if topic and raw_by_unit is not None and keyword_topic(raw_by_unit[p['unit_id']]) == topic:
                    ps_sub.append(para_obj[p['oid']][0])
            es.append(sc.Essay(e['doc'], e['date'], e['writer'], e['side'], ps))
            if ps_sub:
                es_sub.append(sc.Essay(e['doc'], e['date'], e['writer'], e['side'], ps_sub))
        stands.append(sc.Stand(s['writer'], tuple(s['subjects']), es))
        if topic and es_sub:
            subset.append(sc.Stand(s['writer'], tuple(s['subjects']), es_sub))
    jitter = [p for p, j in para_obj.values() if j]
    return stands, jitter, subset


def option_e(sc, st, k=K_E):
    """#86's Option E: at least three dates and the first gap at least k times the longest other gap -> the first
    date's essays are set aside (the same rule as step0.py; trimmed stands are then read as reading 'A')."""
    lk = sc.looks_of(st)
    g = sc.gaps_days(lk)
    if len(lk) >= 3 and g[0] >= k * max(g[1:]):
        drop = {e.doc_id for e in lk[0].essays}
        return sc.Stand(st.writer, st.subjects, [e for e in st.essays if e.doc_id not in drop])
    return st


# ------------------------------------------------------------------------------------------- 3-4. the verdict
def wobble(sc, jitter):
    if not jitter:
        return 'reader wobble: no jitter paragraph'
    ub = sc.jitter_upper_bound(jitter)
    parts = []
    for c, name in (('h', 'height (h units)'), ('d', 'departure (steps)')):
        s2, df = sc.pooled_reread_variance(jitter, c)
        same = sum(1 for p in jitter if len(set(p.values(c))) == 1) / len(jitter)
        parts.append(f'{name}: pooled re-read sd {math.sqrt(s2):.3f}, upper bound {math.sqrt(ub[c]):.3f} (df {df}); '
                     f'five identical reads in {100 * same:.0f}% of the jitter paragraphs')
    both = sum(1 for p in jitter if len(set(p.reads)) == 1) / len(jitter)
    return 'reader wobble (beside the verdict): ' + '; '.join(parts) + f'; both coordinates identical in {100 * both:.0f}%'


def format_gate_lines(fg):
    """Amendment v2.0 A2.1's fixed sentence, filled from format_gate.json, and A2.4's AGAINST line."""
    if fg is None:
        return None, None, []
    def pl(ax):
        a = fg['axes'][ax]
        return f"{a['+']['pooled']} / {a['-']['pooled']} (moved {a['M']}: {a['falls']} fell, {a['rises']} rose)"
    side = ('Blinding: the reader protocol\'s side check was not passed (a punctuation-only classifier tells the sides '
            'apart with AUC 0.649 after the one allowed fix, pass line 0.60; comma rate and sentence length carry it). '
            'For this check it is disclosed, not a gate: a style difference between the sides can shift a whole '
            'writer\'s placements but cancels in every step of one writer\'s run. Whether punctuation moves along the '
            'runs was tested before any draw on three axes, each by this check\'s own sign test in both directions '
            f"(Amendment v2.1): the combined punctuation score {pl('D1')}; the comma rate alone {pl('D2')}; the "
            f"sentence-start rate alone {pl('D3')}. Style on any other axis was not tested.")
    against = ('beside this AGAINST (Amendment v2.0 A2.4), the measured part of "a fixed per-essay offset": '
               + '; '.join(f"{ax} pooled M {fg['axes'][ax]['M']}, falls {fg['axes'][ax]['falls']}, rises "
                           f"{fg['axes'][ax]['rises']}" for ax in ('D1', 'D2', 'D3')))
    quals = list(fg.get('qualifiers') or []) + list(fg.get('warnings') or [])
    return side, against, quals


def _rebuild(sc, stands, drop_doc=None, drop_pid=None):
    out = []
    for st in stands:
        es = []
        for e in st.essays:
            if e.doc_id == drop_doc:
                continue
            ps = [p for p in e.paragraphs if p.pid != drop_pid]
            if ps:
                es.append(sc.Essay(e.doc_id, e.date, e.writer, e.side, ps))
        out.append(sc.Stand(st.writer, st.subjects, es))
    return out


def sensitivity(sc, stands, jitter, gov):
    """[F2] Facts beside the governing verdict (names and counts only)."""
    v = gov['verdict']
    per = sc.classify_stands(stands, 'B', reading='A')
    steps = [s for s in sc._dedupe([x for _, ss in per for x in ss]) if s.complete and s.available]
    against = [s for s in steps if s.moved and s.status == 'against']
    first = {}
    for s in against:
        for d in s.key[1]:
            first[d] = first.get(d, 0) + 1
    shared = sorted(((k, d) for d, k in first.items() if k > 1), reverse=True)
    either = {}
    for s in against:
        for d in set(s.key[1]) | set(s.key[2]):
            either[d] = either.get(d, 0) + 1
    shared_any = sorted(((k, d) for d, k in either.items() if k > 1), key=lambda x: (-x[0], x[1]))
    name = lambda sts: sc.direction_check(sts, READER, rule='B', reading='A', jitter_paragraphs=jitter)['verdict'].name  # noqa: E731
    docs = sorted({e.doc_id for st in stands for e in st.essays})
    flips_e = [d for d in docs if name(_rebuild(sc, stands, drop_doc=d)) != v.name]
    pids = sorted({p.pid for st in stands for e in st.essays for p in e.paragraphs})
    flips_p = sum(1 for pid in pids if name(_rebuild(sc, stands, drop_pid=pid)) != v.name)
    L = ['[F2] beside the governing verdict (review92 finding 2; names and counts only, no step size):',
         '  the steps share looks; the binomial treats the windows as independent. Earlier looks entered by more '
         'than one against step: ' + (', '.join(f'{d} {k}' for k, d in shared) or 'none') + f' (of V = {v.V}); '
         'essays entering more than one against step at either end: ' +
         (', '.join(f'{d} {k}' for k, d in shared_any) or 'none') + '.',
         f'  dropping one essay changes the verdict for {len(flips_e)} of the {len(docs)} essays: {flips_e}; '
         f'dropping one paragraph changes it for {flips_p} of the {len(pids)} paragraphs.']
    if v.M:
        L.append(f'  against share {v.V} of {v.M} moved steps; P(X >= {v.V}; {v.M}, 0.5) = {sc.binom_sf(v.V, v.M, 0.5):.3f}'
                 ' (the chance of at least that many against steps among the moved ones if each moved step went '
                 'either way like a coin toss).')                     # tracker #95: R1's reading of its own p cut
        L.append(f'  one against step fewer: P(X >= {v.V - 1}; {v.W}, 0.10) = {sc.binom_sf(v.V - 1, v.W, 0.10):.4f} '
                 f'(the bar is 0.01; at {v.V}: {sc.binom_sf(v.V, v.W, 0.10):.4f}).')   # tracker #95: R1's review sentence cut
    L.append('  the verdict stands under the frozen rule, with these facts beside it.')
    allsteps = [s for s in steps if s.dwords is not None]
    rho = sc.spearman([s.delta['h'] for s in allsteps], [s.dwords for s in allsteps]) if allsteps else None
    return L, rho, len(allsteps)


def compute(sc, stops, stands, jitter, subset=None, fg=None):
    """The verdict lines. Stops are read first; stepclass88 is called only when no final stop fired at steps 2-3."""
    side_s, against_s, fg_quals = format_gate_lines(fg)
    r = incomplete_reason(stops)
    if r is not None:
        return {'verdict': 'INCOMPLETE', 'lines': [
            f"verdict: INCOMPLETE (a stop fired at step {r['step']}: {r['kind']}: {r.get('reason', '')})",
            '  no verdict is computed on the survivors; nothing is replaced or rerun (v1.7 §6 stops).',
            '  ' + POWER] + (['  ' + side_s] if side_s else [])}
    pooled = sc.jitter_upper_bound(jitter)
    gov = sc.direction_check(stands, READER, rule='B', reading='A', jitter_paragraphs=jitter)
    beside = []
    trimmed = [option_e(sc, s) for s in stands]
    for rule in ('B', 'A'):
        kw = {'pooled_var': pooled, 'repeat_variance': 'pooled'} if rule == 'A' else {}
        for name, sts, rd in (('A', stands, 'A'), ('B (Option E, k = 3)', trimmed, 'A'), ('C', stands, 'C')):
            if rule == 'B' and name == 'A':
                continue
            res = sc.direction_check(sts, READER, rule=rule, reading=rd, jitter_paragraphs=jitter, **kw)
            beside.append((f'error rule {rule}' + (' (A.1, re-read wobble only)' if rule == 'A' else ''), name, res))
    if subset:
        res = sc.direction_check(subset, READER, rule='B', reading='A', jitter_paragraphs=jitter)
        beside.append(('error rule B', f'A, keyword subset [E1] ({len(subset)} stands)', res))
    L = ['GOVERNING: error rule B (the look\'s own error, W-042), look reading A']
    gl = ['  ' + x for x in sc.report_direction(gov)]
    sens, rho_all, n_all = sensitivity(sc, stands, jitter, gov) if gov['verdict'].name != 'INCOMPLETE' else ([], None, 0)
    moved_n = sum(1 for s in sc._dedupe([x for _, ss in sc.classify_stands(stands, 'B', reading='A') for x in ss])
                  if s.complete and s.available and s.moved)
    out_gl = []
    for x in gl:
        out_gl.append(x)
        if 'paragraph mix under the frozen error' in x:
            out_gl.append('    [note] the module\'s fixed sentence: under the governing error (W-042) the paragraph mix is '
                          'no longer among the causes (§5.3 [v1.1]); it applies to rule A only.')
        if 'rule A reading for paragraphs read more than once: not declared' in x:
            out_gl.append('    [note] this governing call is rule B, which needs no such reading; rule A\'s lines beside '
                          "use repeat_variance='pooled'.")
        if x.lstrip().startswith('beside (a proposal, never a stop): Spearman'):
            out_gl.append(f'    [F8] over the {moved_n} moved steps; over all '   # tracker #95: R1's p cut
                          f'{n_all} available steps: height {rho_all:+.2f}' if rho_all is not None else '    [F8] n/a')
    L += out_gl + ['  ' + x for x in sens]
    L.append('  ' + POWER)
    for s in gov['per_side']:
        L.append(f'  (side {s}) ' + POWER)
    L.append('  (without Hamilton) ' + POWER)
    for rule, name, res in beside:
        v = res['verdict']
        L.append(f"beside, never governing: {rule}, look reading {name}: {v.name}  {v.counts()}  [complete steps "
                 f"{res['W_complete']} of {res['W_all']}; not available {res['W_unavailable']}]")
        if v.name != 'INCOMPLETE':
            L.append('  ' + res['wording'])
            for side, sv in res['per_side'].items():
                L.append(f'  side {side}: {sv.name}  {sv.counts()}')
            L.append(f"  without {res['without'][0]}: {res['without'][1].name}  {res['without'][1].counts()}")
        L.append('  ' + POWER)
    L.append(wobble(sc, jitter))
    L.append('added lines (§2.5 (g′)): ' + ADDED_LINES)
    if side_s:                                      # A2.1: beside every verdict line, after its cost sentence
        out = []
        for x in L:
            out.append(x)
            if POWER in x:
                out.append(x[:len(x) - len(x.lstrip())] + side_s)
        L = out
    if against_s:
        out = []
        for x in L:
            out.append(x)
            if (x.startswith('verdict (') or x.startswith('  verdict (') or x.startswith('beside, never governing')) \
                    and ': AGAINST' in x:
                out.append('  ' + against_s)
        L = out
    qualified = gov.get('qualified')
    if gov['verdict'].name == 'WITH' and fg_quals:          # A2.4: a format-gate qualifier or warning qualifies a WITH
        qualified = True
        L.append('qualified WITH (Amendment v2.0 A2.4): ' + '; '.join(fg_quals))
    return {'verdict': gov['verdict'].name, 'qualified': qualified, 'lines': L, 'gov': gov}


R1_LOG_SHA = 'b293ce86366824bbb12f106bcc16426519ff979a6d97486c68dedd1777b940b1'   # tracker #95: R1's reads_log.jsonl
MODEL = 'claude-sonnet-5-5'                                                         # tracker #95: R2


def record_models(r):
    """tracker #95: every model a call record names (command, init, the result's modelUsage)."""
    cmd = r.get('command') or []
    ms = {cmd[cmd.index('--model') + 1]} if '--model' in cmd else set()
    if (r.get('init') or {}).get('model'):
        ms.add(r['init']['model'])
    return ms | set(r.get('models_returned') or [])


def provenance(log_path, model=MODEL, r1_sha=R1_LOG_SHA):
    """tracker #95, A3.5 [v3.1; review94 F4]: (first lines, reasons to refuse) for a reads log scored as `model`'s:
    its sha256 and its records counted by model; refused if it is R1's log or any record names another model."""
    raw = open(log_path, 'rb').read() if os.path.exists(log_path) else b''
    digest = hashlib.sha256(raw).hexdigest()
    recs = RL.jl(log_path)
    by = {}
    for r in recs:
        k = '+'.join(sorted(record_models(r))) or 'none'
        by[k] = by.get(k, 0) + 1
    lines = [f'reads log: {log_path} sha256 {digest}', f'records by model: {by}']
    why = []
    if digest == r1_sha:
        why.append("the reads log is R1's (its sha256 is R1's): R1's log is never scored as R2's")
    bad = sum(1 for r in recs if not record_models(r) or any(not m.startswith(model) for m in record_models(r)))
    if bad:
        why.append(f'{bad} record(s) name a model other than {model}')
    return lines, why


def beside_r2(out):
    """tracker #95, A3.5 [v3.1]: the lines beside R2's verdict that R1's had no need of."""
    logs = {n: RL.jl(os.path.join(out, n)) for n in ('capture_sonnet_calls.jsonl', 'gate_log.jsonl', 'reads_log.jsonl')}
    stopped = RL.stopped_logs(out)                     # tracker #96, A4.4 (review96 note 6): counted, never scored
    logs.update(stopped)
    L = []
    cost = {}
    for n, recs in logs.items():
        if n.startswith('capture'):
            vals = [r.get('total_cost_usd') for r in recs]
        else:
            vals = [((r.get('result_meta') or {}).get('total_cost_usd')) for r in recs]
        cost[n] = (sum(v for v in vals if isinstance(v, (int, float))), len(recs))
    L.append("notional cost (the program's own cost figure, total_cost_usd; not money): " + '; '.join(
        f'{n.split(".")[0]} ${c:.4f} over {k} call(s)' for n, (c, k) in cost.items()) +
        f'; in all ${sum(c for c, _ in cost.values()):.4f}')
    vers = {}
    for n, recs in logs.items():
        for r in recs:
            v = r.get('claude_code_version') or (r.get('init') or {}).get('claude_code_version')
            vers[v] = vers.get(v, 0) + 1
    L.append(f'Claude Code versions seen (calls): {vers}')
    for n, recs in stopped.items():                    # tracker #96, A4.4: cost and version only, no reply
        c = sum(v for v in (((r.get('result_meta') or {}).get('total_cost_usd')) for r in recs) if isinstance(v, (int, float)))
        v = sorted({str((r.get('init') or {}).get('claude_code_version')) for r in recs})
        L.append(f"the stopped first run: {len(recs)} call{'' if len(recs) == 1 else 's'}, counted, not scored ({n}; "
                 f"notional cost ${c:.6f}; Claude Code {', '.join(v)})")
    L.append(SETTING_SENTENCE)                         # tracker #96, A4.1 (d), verbatim
    tp = os.path.join(out, 'preamble-claude-sonnet-5-5.json')
    if os.path.exists(tp):
        L.append('Sonnet template normalised sha256: ' + json.load(open(tp))['normalised_sha256'])
    st = RL.jl(os.path.join(out, 'stops.jsonl'))
    pauses = [s for s in st if s['kind'] in ('error_state', 'paused', 'resumed', 'error_state_ended')]
    if not pauses:
        L.append('provider-error pauses (A3.8): none')
    for s in pauses:
        ra = s.get('resets_at')
        rs = dt.datetime.fromtimestamp(ra, dt.timezone.utc).isoformat(timespec='seconds') if ra else 'not shown'
        line = f"provider-error record (A3.8): step {s['step']} {s['kind']} at {s['utc']}; reset time {rs}"
        if s['kind'] == 'resumed' and ra:
            late = dt.datetime.fromisoformat(s['utc'].replace('Z', '+00:00')).timestamp() - ra
            if late > 2 * 3600:
                line += f'; DEVIATION: resumed {late / 3600:.1f} h after the reset (the rule is 2 h)'
        L.append(line)
    return L


def main(argv):
    global READER
    saved = READER
    try:
        return _main(argv)
    finally:
        READER = saved                                                 # tracker #95: the identity mode's string undone


def _main(argv):
    identity = '--identity' in argv                                    # tracker #95, A3.2 (f) 1 [v3.1]
    out = HERE
    if identity:
        log_path = argv[argv.index('--identity') + 1]
        dest = os.path.abspath(argv[argv.index('--out') + 1]) if '--out' in argv else None
        if not dest or os.path.dirname(dest) in (os.path.abspath(HERE), os.path.abspath(INPUT)):
            print('identity-test mode writes to a scratch file outside this folder and #92\'s: give --out <file>')
            return 2
        stops = []                                                      # R1's run: no stops (pinned absent)
        global READER
        READER = 'R1, claude-haiku-5-5 on the Claude Code subscription route (D7 option 2)'
        L = [f'tracker #95 | identity test (A3.2 (f) 1): R2\'s verdict code on {log_path}, R1\'s reader string; not a verdict']
        gr = os.path.join(INPUT, 'gate_result.json')
    else:
        log_path = os.path.join(out, 'reads_log.jsonl')
        stops = RL.jl(os.path.join(out, 'stops.jsonl'))
        first, bad = provenance(log_path)                               # [v3.1; review94 F4]
        L = ['tracker #95 | R2 claude-sonnet-5-5 | step 4, the verdict (#91 PROTOCOL.md v1.7 §5.3)'] + first
        if bad:
            print('\n'.join(L + ['STOP, no verdict (S11): ' + '; '.join(bad)]))
            return 2
        gr = os.path.join(out, 'gate_result.json')
    g = gate_stop(stops)
    if g is not None:
        print('\n'.join(L + [f"no verdict: the check stopped at the gate ({g['kind']}): no essay was read"]))
        return 1
    r = incomplete_reason(stops)
    plan = json.load(open(os.path.join(INPUT, 'plan_reads.json')))   # tracker #95
    planned = [f'{o}#r{k}' for k in range(1, plan['jitter_rounds'] + 1) for o in plan['jitter_order']] + \
        plan['single_order']
    why = log_check(planned, RL.jl(log_path))
    if why:                                                             # [F7]
        print('\n'.join(L + ['STOP, no verdict: the reads log does not match the plan: ' + '; '.join(why)]))
        return 2
    if r is None:
        done = {x['item'] for x in RL.jl(log_path) if x.get('final') in RL.FINAL}
        left = [i for i in planned if i not in done]
        if left:
            print('\n'.join(L + [f'no verdict yet: {len(left)} planned reads have no final outcome and no stop fired '
                                 '(the reads are not finished; resume reads.py)']))
            return 1
    why = INP.verify() + INP.input_clean()                              # tracker #95: the pins, #92 clean, before the key
    if why:
        print('\n'.join(L + ['STOP, no verdict: a frozen input is not the pinned one: ' + '; '.join(why)]))
        return 2
    sc = load_sc()
    stands = jitter = subset = None
    if r is None:
        reads = {}
        for x in RL.jl(log_path):
            if x.get('final') == 'read':
                reads.setdefault(x['item'].split('#')[0], []).append(x['parsed'])
        sj = json.load(open(os.path.join(INPUT, 'stands.json')))       # the key, joined here and only here (#95: #92's)
        raw = {p['unit_id']: p['raw'] for p in RL.jl(os.path.join(INPUT, 'paragraphs.jsonl'))}
        stands, jitter, subset = build(sc, sj, reads, raw)
    fgp = os.path.join(INPUT, 'format_gate.json')                       # tracker #95
    fg = json.load(open(fgp)) if os.path.exists(fgp) else None
    res = compute(sc, stops, stands, jitter, subset, fg)
    if os.path.exists(gr):
        L += ['gate, beside the verdict: ' + x for x in json.load(open(gr))['g0']]
    dates = {}
    for x in RL.jl(log_path):
        dates[x.get('date_line')] = dates.get(x.get('date_line'), 0) + 1
    L += res['lines'] + [f'date lines the reads ran under (calls): {dates}']
    if identity:
        open(dest, 'w').write('\n'.join(L + ['tracker #95']) + '\n')
        print(f'identity-test output written to {dest} (not a verdict)')
        return 0
    L += beside_r2(out) + ['tracker #95']
    open(os.path.join(out, 'verdict_report.txt'), 'w').write('\n'.join(L) + '\n')
    print('\n'.join(L))
    dirty = INP.input_clean()                                           # tracker #95: S12
    if dirty:
        print('STOP (S12): ' + '; '.join(dirty))
        return 3
    return 0


if __name__ == '__main__':
    sys.exit(main(sys.argv[1:]))
