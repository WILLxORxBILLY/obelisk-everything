"""tracker #95: the side-by-side report, compare_report.txt, as Amendment v3.0 A3.6 defines it (reviewed text v3.2,
commit c38147a). W-045: "Run the same frozen plan once more with the mid-size Claude model on my subscription as a
second reader, then show me both." §5.4: "the verdict is computed for each reader and reported side by side; neither
overrides the other."

Reads: R1 = tracker #92's verdict_report.txt (its verdict lines COPIED, never recomputed), reads_log.jsonl,
gate_result.json, preamble.json; R2 = this folder's verdict_report.txt (copied), reads_log.jsonl, stops.jsonl,
gate_result.json, capture_sonnet_calls.jsonl and template; the key (stands.json), the paragraphs and the plan from
#92's folder; every frozen file checked against hashes.json first (inputs.verify). key.jsonl is never opened.
Refuses, writing nothing (exit 2): a pin fails; R2's log is R1's (its sha256) or a record names a model other than
claude-sonnet-5-5, or R1's log a model other than claude-haiku-5-5 (A3.5, S11, review94 F4; both logs' sha256 and
records by model are printed first); the reads do not reproduce a committed governing line.
tracker #96 (Amendment v4.0 A4.1 (d)): A3.0's list gains items 9-10, and the fixed sentence on the totalTokensReminder
settings is printed beside R1's line (after it when R2 has no verdict, and after R1's lines in (a)).
If R2 has no verdict (a stop before the essays: capture, gate, hold, projection; INCOMPLETE; reads not finished; the
plan check failed; no verdict_report.txt): R1's verdict line, the reason R2 has none, the joint-outcome row's name, and
nothing else (A3.6 opening, T7).
Otherwise, in A3.6's order:
  (a) both readers' verdict lines, governing and beside, copied from each verdict_report.txt (the fixed cost and
      blinding sentences beside every line are not repeated); counts by side and without Hamilton; the bits; each
      reader's model, Claude Code version, prompt version and sha256, date lines and template sha256; each wobble;
      A3.0's list of where R2's procedure differs from R1's; the template keys that differ; the measured cost ratio;
  (b) the knife-edge facts: each reader's [F2] block copied; from the committed counts, P(X >= V; M, 1/2),
      P(X >= C; M, 1/2), P(X >= V; W, 0.10), the bar's V at that W, and the verdict at one against step fewer and one
      more (C5 below); the largest single essay's share of the against steps and the governing verdict without it;
  (c) the per-step comparison over S (reading A, distinct, available and complete under both): under rule B, then
      rule A, the 3x3 table, raw agreement ALWAYS with the chance agreement and Cohen's kappa beside it, the share
      moved under both in the same class among steps moved under at least one; by name, R2's class for each of R1's
      against and with steps, and R1's class for each step R2 moved (classes only);
  (d) Pearson and Spearman correlations with n: essays and paragraphs, pooled and within each side, over the
      paragraphs with at least one read under both readers (an essay enters if one of its paragraphs does, its place
      the mean over those only; v3.2 A3.6 (d)); and the step changes per coordinate over S (coefficients only);
  (g) the frozen wording rule on the steps (v3.2 fallback "the readers differ in which steps moved (first reader M
      ..., second M ...)"); (h) the joint outcome's row of A3.6 (h), every column verbatim (review95 F4); (f) the
      four fixed statements.
main() also refuses unless R2's verdict_report.txt, when it exists, is committed at HEAD as it stands (A3.5;
review95 F5).
Never printed (A3.6 (e)): a look's or essay's place, a step size or difference, the split of moved steps by
coordinate, a scatter. Only classes, counts, names, verdicts, coefficients and probabilities from counts.
Declared builder readings (C1-C5; each is the reviewed text's where it states one):
  C1 a paragraph's score = the mean of its final reads, height as HEIGHT/10 (verdict.build's scale);
  C2 an essay's place = the mean over its paragraphs (any stand, each opaque id once) that have reads under both;
  C3 Pearson by the product-moment formula; Spearman by stepclass88.spearman (ties at average ranks);
  C4 steps joined by stepclass88's step key; rule A with each reader's own pooled variance at its upper bound and
     repeat_variance='pooled', as verdict.compute; the chance agreement is the sum over the three classes of the
     product of the two readers' shares over S;
  C5 "one against step fewer" = one against step taken as still (M - 1, V - 1); "one more" = one still step taken as
     against (M + 1, V + 1); each classed by stepclass88.verdict itself on made-up classes with those counts. The
     largest single essay: the governing against steps it enters at either end; its count over V.
Identity-test mode (A3.2 (f) 2): report(..., identity=True) skips the model and R1-log refusals, so R1's reads can be
given as both readers; main() never sets it.
Run (after R2's verdict is committed, on the head's word): python3 -I compare.py
tracker #95
"""
import json
import math
import os
import re
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
sys.dont_write_bytecode = True
import inputs as INP  # noqa: E402
import runloop as RL  # noqa: E402
import verdict as V  # noqa: E402

HAIKU, SONNET = 'claude-haiku-5-5', 'claude-sonnet-5-5'
READERS = {'R1': (HAIKU, 'R1, claude-haiku-5-5 on the Claude Code subscription route (D7 option 2)'),
           'R2': (SONNET, 'R2, claude-sonnet-5-5 on the Claude Code subscription route (D7 option 2)')}
CLASSES = ('still', 'our way', 'the other way')
OUTSIDE = ('not available', 'incomplete')
FINAL_KINDS = RL.FINAL_KINDS
DIFFERENCES = [   # A3.0 v3.2, "Where the replicate's procedure differs from R1's", items 1-8, in short
    "1. the model, and a template captured by one call before the gate (R1's from an exploration call)",
    "2. the time projection made after the gate, from the gate's latencies (R1's before the gate, from the "
    "verification calls)",
    '3. a pass only under a reworded gate prompt returns to Will',
    '4. a version-change cure at the capture, and the request parameters\' values checked on every call',
    '5. the overage condition, and the rule for a successful call with no rate-limit event',
    '6. the usage-limit class of provider error, and the logged resume deadline after a usage pause',
    '7. the measured cost ratio at the capture',
    "8. the guard's further checks, and the refusal to score R1's log as R2's",
    '9. the two host settings totalTokensReminder = padded-countdown and totalTokensReminderBudget = 15000000 on the '
    'command (A4.1)',                                                                            # tracker #96, A4.1 (d)
    "10. a first gate run stopped at its first call on the request check, the gate restarted from scratch on Will's "
    'word (W-046), two calls counted before the restart (A4.4)']
FIXED = [         # A3.6 (f), verbatim
    'Two readers of one model family are weaker independent evidence than readers of two families: they share '
    'training, may recognise the same essays, may infer the same dates, and may add the same per-essay offsets. Their '
    'agreement can come from the family.',
    'Agreement does not make the subjects right: two readers agreeing on clause-link stands does not show that a stand '
    'is one object across its run (§3), nor that the writers moved.',
    'A split does not reopen anything by itself: it goes to Will.',
    'Nothing after the replicate (the date probe, the single-writer route, narrowing the subjects, a third reader) '
    "opens without Will's word."]
JOINT_ROWS = [  # A3.6 (h) of v3.2 (c38147a), the six table rows VERBATIM (test_r2 checks them against that commit)
    '| AGAINST | AGAINST | both AGAINST | "the essays, as each of these two readers placed them, moved the other way"; the result does not hinge on the choice between these two readers; §8 stays blocked (§6 stops, for each reader) | that the writers moved the other way (a per-essay offset shared by the family gives it too; the subject may be too broad); that a reader of another family would agree; agreement on which steps moved unless (g) says so | reported to Will |',
    "| AGAINST | UNDECIDED or NO COUNT | split | the first reader's AGAINST, at the bar, is not reproduced by the second; the verdict depends on the reader; each verdict stands as that reader's, neither overrides; §8 stays blocked (R1's AGAINST; R2's UNDECIDED or NO COUNT blocks it too) | that the route is open again; that the essays did not move; that R2 is the better reader | goes to Will; nothing reopens by itself |",
    "| AGAINST | WITH (qualified or not) | opposed | the two readers contradict each other on the essays' direction, the clearest sign that the reader decides the answer; §8 stays blocked (R1's AGAINST, which R2 does not override; an unqualified R2 WITH does not let the head propose §8, since neither verdict overrides the other) | that the essays moved our way; that the rule fits | goes to Will |",
    '| not AGAINST | not AGAINST | both not AGAINST | (cannot occur here: R1\'s AGAINST is committed; the row is kept because the brief asks for it) a check whose verdict, by both readers, is not "the other way" | | |',
    "| AGAINST | none (stopped before the essays) | no second reading | R1's verdict stands alone, as reported, with the reason R2 has none (capture, version, diff, time projection or gate) | anything about the essays from R2 | reported to Will |",
    "| AGAINST | INCOMPLETE | no second reading | as above; nothing is computed on R2's survivors | | reported to Will |",
]
JOINT_HEAD = ('R1', 'R2', 'name', 'what it licenses', 'what it does not', 'next')
COUNTS = re.compile(r'W=(\d+) M=(\d+) C=(\d+) V=(\d+)')


# ------------------------------------------------------------------------------------------- the copied report
def copied(path):
    """The lines of a committed verdict_report.txt this report copies (no fixed sentence, no per-stand list)."""
    lines = open(path, encoding='utf-8').read().splitlines()
    skip = lambda x: V.POWER in x or 'Blinding: the reader protocol' in x  # noqa: E731
    out = {'gate': [x for x in lines if x.startswith('gate, beside the verdict:')], 'gov': [], 'beside': [], 'f2': [],
           'wobble': [x for x in lines if x.startswith('reader wobble')],
           'dates': [x for x in lines if x.startswith('date lines the reads ran under')]}
    sect = None
    for x in lines:
        if x.startswith('GOVERNING'):
            sect = 'gov'
        elif x.startswith('    per stand:'):
            sect = None
        elif x.startswith('  [F2]'):
            sect = 'f2'
        elif x.startswith('beside, never governing'):
            sect = 'beside'
        elif not x.startswith(' '):
            sect = None
        if sect and not skip(x) and not (sect == 'beside' and x.startswith('  ') and not
                                         x.startswith(('  side ', '  without ', 'beside'))):
            out[sect].append(x)
    g = [x for x in out['gov'] if '; governing): ' in x]
    out['line'] = g[0].strip() if g else None
    m = COUNTS.search(out['line'] or '')
    out['counts'] = tuple(int(v) for v in m.groups()) if m else None
    out['name'] = out['line'].split('governing): ')[1].split('  ')[0] if out['line'] else None
    out['incomplete'] = any(x.startswith('verdict: INCOMPLETE') for x in lines)
    return out


# ------------------------------------------------------------------------------------------- refusals and reasons
def planned_items(plan):
    return [f'{o}#r{k}' for k in range(1, plan['jitter_rounds'] + 1) for o in plan['jitter_order']] + \
        list(plan['single_order'])


def no_verdict_reason(d, planned):
    """(reason, row) for a reader's folder that holds no verdict to compare, or (None, None) if it holds one. The row
    is A3.6 (h)'s, chosen from the record, never from the reason's wording (recheck of review95): 'stopped' (the row
    "none (stopped before the essays)") for a final stop at a step before the essays (capture, 1b: the gate, a cap or
    time stop there, the held stop and the time projection) and for a gate not run or not passed; 'INCOMPLETE' for a
    final stop at steps 2-3 and for every case after the gate passed (the plan check, reads not finished, no verdict
    computed, an INCOMPLETE report)."""
    stops = RL.jl(os.path.join(d, 'stops.jsonl'))
    fs = [s for s in stops if s.get('kind') in FINAL_KINDS]
    if fs:
        s = fs[0]
        if s['step'] in ('1b', 'capture'):
            return f"a stop fired before any essay was read ({s['kind']}: {s.get('reason', '')})", 'stopped'
        return f"a stop fired at step {s['step']}: INCOMPLETE ({s['kind']}: {s.get('reason', '')})", 'INCOMPLETE'
    gp = os.path.join(d, 'gate_result.json')
    if not os.path.exists(gp):
        return 'no gate result (the gate has not run)', 'stopped'
    if not json.load(open(gp)).get('passed'):
        return 'the gate did not pass: no essay was read', 'stopped'
    recs = RL.jl(os.path.join(d, 'reads_log.jsonl'))
    why = V.log_check(planned, recs)
    if why:
        return 'the plan check failed ([F7]): ' + '; '.join(why), 'INCOMPLETE'
    done = {r['item'] for r in recs if r.get('final') in RL.FINAL}
    left = [i for i in planned if i not in done]
    if left:
        return f'{len(left)} planned reads have no final outcome (the reads are not finished)', 'INCOMPLETE'
    vp = os.path.join(d, 'verdict_report.txt')
    if not os.path.exists(vp):
        return "R2's verdict has not been computed (verdict.py)", 'INCOMPLETE'
    c = copied(vp)
    if c['incomplete'] or c['line'] is None:
        return 'INCOMPLETE: its verdict report holds no governing verdict', 'INCOMPLETE'
    return None, None


# ------------------------------------------------------------------------------------------- the pieces
def reads_by_oid(recs):
    reads = {}
    for x in recs:
        if x.get('final') == 'read':
            reads.setdefault(x['item'].split('#')[0], []).append(x['parsed'])
    return reads


def class_of(s):
    if not s.complete:
        return 'incomplete'
    if not s.available:
        return 'not available'
    if not s.moved:
        return 'still'
    return 'our way' if s.status == 'with' else 'the other way'


def rule_kw(sc, rule, jitter):
    return {'pooled_var': sc.jitter_upper_bound(jitter), 'repeat_variance': 'pooled'} if rule == 'A' else {}


def step_objects(sc, stands, jitter, rule):
    per = sc.classify_stands(stands, rule, reading='A', **rule_kw(sc, rule, jitter))
    return {s.key: s for s in sc._dedupe([x for _, ss in per for x in ss])}


def step_classes(sc, stands, jitter, rule):
    return {k: class_of(s) for k, s in step_objects(sc, stands, jitter, rule).items()}


def agreement(c1, c2):
    """(S, table, raw, chance, kappa, moved-under-at-least-one, same class among them) over steps placed by both."""
    S = sorted(k for k in set(c1) & set(c2) if c1[k] in CLASSES and c2[k] in CLASSES)
    n = len(S)
    t = {(a, b): sum(1 for k in S if c1[k] == a and c2[k] == b) for a in CLASSES for b in CLASSES}
    raw = sum(t[(a, a)] for a in CLASSES) / n if n else None
    chance = sum((sum(t[(a, b)] for b in CLASSES) / n) * (sum(t[(b, a)] for b in CLASSES) / n) for a in CLASSES) \
        if n else None
    kappa = (raw - chance) / (1 - chance) if n and chance < 1 else None
    moved = [k for k in S if c1[k] != 'still' or c2[k] != 'still']
    same = [k for k in moved if c1[k] == c2[k]]
    return S, t, raw, chance, kappa, moved, same


def fmt(x, p=3):
    return 'undefined' if x is None else f'{x:.{p}f}'


def name_of(k):
    return f"{k[0]}: {'+'.join(k[1])} -> {'+'.join(k[2])}"


def table_lines(c1, c2, rule):
    S, t, raw, chance, kappa, moved, same = agreement(c1, c2)
    w = 16
    L = [f'per-step agreement, error rule {rule}, look reading A: R1 rows, R2 columns, over S = {len(S)} steps placed '
         f'by both (of {len(set(c1) | set(c2))})',
         '  ' + 'R1 \\ R2'.ljust(w) + ''.join(c.rjust(w) for c in CLASSES) + 'total'.rjust(8)]
    for a in CLASSES:
        row = [t[(a, b)] for b in CLASSES]
        L.append('  ' + a.ljust(w) + ''.join(str(x).rjust(w) for x in row) + str(sum(row)).rjust(8))
    col = [sum(t[(a, b)] for a in CLASSES) for b in CLASSES]
    L.append('  ' + 'total'.ljust(w) + ''.join(str(x).rjust(w) for x in col) + str(sum(col)).rjust(8))
    L.append(f'  raw agreement {fmt(raw)}; agreement expected by chance {fmt(chance)}; Cohen kappa {fmt(kappa)} '
             '(raw agreement is high by default when most steps are still)')
    L.append(f'  moved under at least one reader: {len(moved)}; moved under both in the same class: {len(same)}'
             + (f' (share {fmt(len(same) / len(moved))})' if moved else ''))
    out = {}
    for k in set(c1) | set(c2):
        a, b = c1.get(k, 'absent'), c2.get(k, 'absent')
        if a in OUTSIDE or b in OUTSIDE or 'absent' in (a, b):
            out[(a, b)] = out.get((a, b), 0) + 1
    L.append('  outside S (R1 class / R2 class: steps): ' +
             ('; '.join(f'{a} / {b}: {n}' for (a, b), n in sorted(out.items())) if out else 'none'))
    return L, (S, moved, same)


def name_lists(c1, c2, S):
    L = []
    for cls in ('the other way', 'our way'):
        ks = [k for k in S if c1[k] == cls]
        L.append(f"  R1's {len(ks)} '{cls}' steps, R2's class on each:")
        L += [f'    {name_of(k)}: {c2[k]}' for k in ks]
    ks = [k for k in S if c2[k] != 'still']
    L.append(f"  R2's {len(ks)} moved steps, R1's class on each:")
    L += [f'    {name_of(k)}: R2 {c2[k]}, R1 {c1[k]}' for k in ks]
    return L


def paragraph_scores(reads):
    """C1: {oid: (mean height on HEIGHT/10, mean departure)}."""
    return {o: (sum(r['height'] for r in rs) / 10.0 / len(rs), sum(r['departure'] for r in rs) / len(rs))
            for o, rs in reads.items() if rs}


def pearson(x, y):
    n = len(x)
    if n != len(y) or n < 3:
        return None
    mx, my = sum(x) / n, sum(y) / n
    sxy = sum((a - mx) * (b - my) for a, b in zip(x, y))
    sxx = sum((a - mx) ** 2 for a in x)
    syy = sum((b - my) ** 2 for b in y)
    return None if sxx == 0 or syy == 0 else sxy / math.sqrt(sxx * syy)


def corr_lines(sc, sj, reads1, reads2, steps1, steps2, S):
    f = lambda v: 'undefined' if v is None else f'{v:+.3f}'  # noqa: E731
    p1, p2 = paragraph_scores(reads1), paragraph_scores(reads2)
    both = set(p1) & set(p2)
    para_side, essay_oids, essay_side = {}, {}, {}
    for s in sj['stands']:
        for e in s['essays']:
            essay_side[e['doc']] = e['side']
            for p in e['paragraphs']:
                para_side[p['oid']] = e['side']
                essay_oids.setdefault(e['doc'], set()).add(p['oid'])
    all_oids = set(para_side)
    L = [f'correlations, coefficients only (C1-C3; R1 against R2; over the {len(both)} of {len(all_oids)} paragraphs '
         f'with reads under both, {len(all_oids - both)} left out):']

    def pair(keys, a, b, name):
        for i, coord in ((0, 'height'), (1, 'departure')):
            x, y = [a[k][i] for k in keys], [b[k][i] for k in keys]
            L.append(f'  {name}, {coord}: Pearson r {f(pearson(x, y))}, Spearman rho {f(sc.spearman(x, y))}, n = {len(keys)}')
    e1, e2 = {}, {}
    for d, os_ in essay_oids.items():
        got = sorted(os_ & both)
        if got:
            e1[d] = tuple(sum(p1[o][i] for o in got) / len(got) for i in (0, 1))
            e2[d] = tuple(sum(p2[o][i] for o in got) / len(got) for i in (0, 1))
    for label, keys_all, a, b, side_of in (('essays', sorted(e1), e1, e2, essay_side),
                                           ('paragraphs', sorted(both), p1, p2, para_side)):
        pair(keys_all, a, b, f'{label}, pooled')
        for side in sorted({side_of[k] for k in keys_all}):
            pair([k for k in keys_all if side_of[k] == side], a, b, f'{label}, side {side}')
    for coord, name in (('h', 'height'), ('d', 'departure')):
        ks = [k for k in S if steps1[k].delta and steps2[k].delta]
        x, y = [steps1[k].delta[coord] for k in ks], [steps2[k].delta[coord] for k in ks]
        L.append(f'  step changes over S (rule B), {name}: Pearson r {f(pearson(x, y))}, Spearman rho '
                 f'{f(sc.spearman(x, y))}, n = {len(ks)}')
    return L


def made_up(sc, W, M, C, Vn):
    """C5: classes with these counts, classed by the module's own verdict function."""
    mk = lambda h, i: sc.StepClass('', '', (i,), h, 0, None, None, True, None)  # noqa: E731
    cl = [mk(-1, i) for i in range(C)] + [mk(1, C + i) for i in range(Vn)] + [mk(0, M + i) for i in range(W - M)]
    return sc.verdict(cl)


def counts_lines(sc, name, counts):
    W, M, C, Vn = counts
    L = [f'  {name}, from its committed counts W={W} M={M} C={C} V={Vn}:']
    if M:
        L.append(f'    P(X >= {Vn}; {M}, 0.5) = {sc.binom_sf(Vn, M, 0.5):.4f} (against among moved, a coin toss); '
                 f'P(X >= {C}; {M}, 0.5) = {sc.binom_sf(C, M, 0.5):.4f} (with among moved)')
    bar = next((v for v in range(W + 1) if sc.binom_sf(v, W, sc.AGAINST_CEIL) <= sc.AGAINST_P), None)
    L.append(f'    P(X >= {Vn}; {W}, {sc.AGAINST_CEIL}) = {sc.binom_sf(Vn, W, sc.AGAINST_CEIL):.4f}; the bar\'s V at '
             f'W = {W}: {bar}')
    fewer = made_up(sc, W, M - 1, C, Vn - 1).name if Vn >= 1 else 'n/a (V = 0)'
    more = made_up(sc, W, M + 1, C, Vn + 1).name if W - M >= 1 else 'n/a (no still step)'
    L.append(f'    the verdict at one against step fewer (one against step taken as still: M - 1, V - 1): {fewer}; '
             f'at one more (one still step taken as against: M + 1, V + 1): {more}')
    return L


def largest_essay_lines(sc, stands, jitter, name, reader):
    per = sc.classify_stands(stands, 'B', reading='A')
    ag = [s for s in sc._dedupe([x for _, ss in per for x in ss]) if s.complete and s.available and s.moved
          and s.status == 'against']
    if not ag:
        return [f'  {name}: no against step']
    cnt = {}
    for s in ag:
        for d in set(s.key[1]) | set(s.key[2]):
            cnt[d] = cnt.get(d, 0) + 1
    top = max(cnt.values())
    L = []
    for d in sorted(k for k, n in cnt.items() if n == top):
        res = sc.direction_check(V._rebuild(sc, stands, drop_doc=d), reader, rule='B', reading='A',
                                 jitter_paragraphs=jitter)
        L.append(f'  {name}: largest single essay among the against steps: {d}, in {top} of {len(ag)} '
                 f'({100 * top / len(ag):.0f}%); the governing verdict without it: {res["verdict"].name}  '
                 f'{res["verdict"].counts()}')
    return L


def wording(c1, c2, S, moved, same, n1, n2, m1, m2):
    """A3.6 (g), frozen, with v3.2's fallback."""
    if moved and len(same) / len(moved) >= 0.5:
        return 'The two readers saw the same moves.'
    if n1 == n2 and n1 in ('AGAINST', 'WITH'):
        return "both readers' counts cross the bar, on largely different steps"
    return f'the readers differ in which steps moved (first reader M {m1}, second M {m2})'


def joint_cells(row):
    return [c.strip() for c in row.strip()[1:-1].split('|')]


def joint_row(n2, none_kind=None):
    """A3.6 (h)'s row for the outcome, every column verbatim (review95 F4). n2: R2's governing verdict; with no R2
    verdict, none_kind is 'stopped' (before the essays) or 'INCOMPLETE'."""
    if none_kind == 'INCOMPLETE':
        i = 5
    elif none_kind:
        i = 4
    else:
        i = {'AGAINST': 0, 'UNDECIDED': 1, 'NO COUNT': 1, 'WITH': 2}[n2]
    cells = joint_cells(JOINT_ROWS[i])
    return ['joint outcome (A3.6 (h), read on the governing lines only), the row verbatim:'] + \
        [f'  {h}: {c}' for h, c in zip(JOINT_HEAD, cells)]


def setup_lines(d, name, model, template_sha):
    logs = [RL.jl(os.path.join(d, f)) for f in ('gate_log.jsonl', 'reads_log.jsonl')]
    vers, dates = {}, {}
    for recs in logs:
        for r in recs:
            v = (r.get('init') or {}).get('claude_code_version')
            vers[v] = vers.get(v, 0) + 1
    for r in logs[1]:
        dates[r.get('date_line')] = dates.get(r.get('date_line'), 0) + 1
    g = json.load(open(os.path.join(d, 'gate_result.json')))
    return [f"  {name}: model {model}; Claude Code versions (calls) {vers}; prompt version {g.get('version')}, sha256 "
            f"{g.get('prompt_sha256')}; date lines of the reads {dates}; template normalised sha256 {template_sha}"]


# ------------------------------------------------------------------------------------------- the report
def report(inp, r1_dir, r2_dir, sc=None, identity=False):
    """(code, lines): 0 with the report (a full one, or R1's line and the reason R2 has none); 2 with a refusal."""
    plan = json.load(open(os.path.join(inp, 'plan_reads.json')))
    planned = planned_items(plan)
    head = ['tracker #95 | the two readers side by side (W-045; #91 PROTOCOL.md §5.4: neither overrides the other; '
            'Amendment v3.0 A3.6, reviewed at v3.2)']
    why = []
    for name, d, model, r1sha in (('R1', r1_dir, HAIKU, ''), ('R2', r2_dir, SONNET, V.R1_LOG_SHA)):
        lp = os.path.join(d, 'reads_log.jsonl')
        first, bad = V.provenance(lp, model, r1_sha=r1sha)
        head += [f'{name} {x}' for x in first]
        if not identity and os.path.exists(lp):
            why += [f'{name}: {w}' for w in bad]
    if why:
        return 2, head + ['STOP, no comparison (S11): ' + '; '.join(why)]
    r1 = copied(os.path.join(r1_dir, 'verdict_report.txt'))
    reason, kind = no_verdict_reason(r2_dir, planned)      # the row from the record (recheck of review95)
    if reason:
        return 0, head + [f"R1 {r1['line']}", V.SETTING_SENTENCE, f'R2 has no verdict: {reason}'] + \
            joint_row(None, kind) + ['tracker #95']                                  # tracker #96: A4.1 (d)
    r2 = copied(os.path.join(r2_dir, 'verdict_report.txt'))
    sc = sc or V.load_sc()
    sj = json.load(open(os.path.join(inp, 'stands.json')))            # the key, joined here (as verdict.py does)
    raw = {p['unit_id']: p['raw'] for p in RL.jl(os.path.join(inp, 'paragraphs.jsonl'))}
    got = {}
    for name, d, cp in (('R1', r1_dir, r1), ('R2', r2_dir, r2)):
        reads = reads_by_oid(RL.jl(os.path.join(d, 'reads_log.jsonl')))
        stands, jitter, _ = V.build(sc, sj, reads, raw)
        gov = sc.direction_check(stands, READERS[name][1], rule='B', reading='A', jitter_paragraphs=jitter)
        v = gov['verdict']
        if (v.W, v.M, v.C, v.V) != cp['counts'] or v.name != cp['name']:
            return 2, head + [f'STOP, no comparison: {name}\'s reads do not reproduce its committed governing line '
                              f'({v.name} {v.counts()} against "{cp["line"]}")']
        got[name] = dict(reads=reads, stands=stands, jitter=jitter, cp=cp)
    L = head + ['', '(a) the verdict lines, copied from each committed verdict_report.txt (rule B governs; the fixed cost '
                'and blinding sentences beside every line are not repeated here)']
    for n in ('R1', 'R2'):
        L += [f'{n} {x}' for x in got[n]['cp']['gate'] + got[n]['cp']['gov'] + got[n]['cp']['beside']]
        if n == 'R1':
            L.append(V.SETTING_SENTENCE)                                             # tracker #96: A4.1 (d)
    r1_tpl = json.load(open(os.path.join(r1_dir, 'preamble.json')))['normalised_sha256'] \
        if os.path.exists(os.path.join(r1_dir, 'preamble.json')) else 'n/a'
    tp = os.path.join(r2_dir, 'preamble-claude-sonnet-5-5.json')
    r2_tpl = json.load(open(tp))['normalised_sha256'] if os.path.exists(tp) else 'n/a'
    L += ['the setups:'] + setup_lines(r1_dir, 'R1', HAIKU, r1_tpl) + setup_lines(r2_dir, 'R2', SONNET, r2_tpl)
    L += [f'{n} {x}' for n in ('R1', 'R2') for x in got[n]['cp']['wobble'] + got[n]['cp']['dates']]
    L += ["where R2's procedure differs from R1's (A3.0):"] + ['  ' + x for x in DIFFERENCES]
    if os.path.exists(tp) and os.path.exists(os.path.join(r1_dir, 'preamble.json')):
        a = json.load(open(os.path.join(r1_dir, 'preamble.json')))['normalised']
        b = json.load(open(tp))['normalised']
        L.append('  template keys that differ (template_diff.txt has the lines; the head\'s acceptance is in the record): '
                 + ', '.join(k for k in sorted(set(a) | set(b)) if json.dumps(a.get(k), sort_keys=True)
                             != json.dumps(b.get(k), sort_keys=True)))
    caps = RL.jl(os.path.join(r2_dir, 'capture_sonnet_calls.jsonl'))
    if caps:
        c = caps[-1]
        L.append(f"  the program's own cost figure (total_cost_usd), the capture call against R1's V1-V3 mean: ratio "
                 f"{c.get('cost_ratio_vs_r1')} ({len(caps)} capture call(s))")
    L += ['', '(b) the knife-edge facts (names, counts and probabilities only)']
    for n in ('R2', 'R1'):
        L += [f'{n} {x}' for x in got[n]['cp']['f2']]
        L += counts_lines(sc, n, got[n]['cp']['counts'])
        L += largest_essay_lines(sc, got[n]['stands'], got[n]['jitter'], n, READERS[n][1])
    L += ['', '(c) the per-step comparison (classes only; C4)']
    keep = None
    for rule in ('B', 'A'):
        o1 = step_objects(sc, got['R1']['stands'], got['R1']['jitter'], rule)
        o2 = step_objects(sc, got['R2']['stands'], got['R2']['jitter'], rule)
        c1 = {k: class_of(s) for k, s in o1.items()}
        c2 = {k: class_of(s) for k, s in o2.items()}
        tl, (S, moved, same) = table_lines(c1, c2, rule)
        L += tl + name_lists(c1, c2, S)
        if rule == 'B':
            keep = (o1, o2, c1, c2, S, moved, same)
    o1, o2, c1, c2, S, moved, same = keep
    cl = corr_lines(sc, sj, got['R1']['reads'], got['R2']['reads'], o1, o2, S)
    L += ['', '(d) ' + cl[0]] + cl[1:]
    n1, n2 = got['R1']['cp']['name'], got['R2']['cp']['name']
    L += ['', '(g) on the steps (rule B, the frozen wording rule): ' + wording(
        c1, c2, S, moved, same, n1, n2, got['R1']['cp']['counts'][1], got['R2']['cp']['counts'][1])]
    L += ['', '(h)'] + joint_row(n2)
    L += ['', '(f) stated whatever the outcome:'] + ['  ' + x for x in FIXED] + ['tracker #95']
    return 0, L


def main(argv):
    why = INP.verify() + INP.input_clean()                      # the pins; #92's folder clean (S12)
    vp = os.path.join(HERE, 'verdict_report.txt')               # review95 F5: R2's verdict committed first (A3.5)
    if os.path.exists(vp):
        why += [w + ' (A3.5: R2\'s verdict is committed before the side-by-side report)'
                for w in INP.committed_at('HEAD', [os.path.relpath(vp, INP.REPO)])]
    if why:
        print('compare.py: STOP, no comparison: a frozen input is not the pinned one:\n  ' + '\n  '.join(why))
        return 2
    code, L = report(INP.INPUT, INP.INPUT, HERE)
    if code == 0:
        open(os.path.join(HERE, 'compare_report.txt'), 'w').write('\n'.join(L) + '\n')
    print('\n'.join(L))
    dirty = INP.input_clean()                                    # S12, after
    if dirty:
        print('STOP (S12): ' + '; '.join(dirty))
        return 3
    return code


if __name__ == '__main__':
    sys.exit(main(sys.argv[1:]))
