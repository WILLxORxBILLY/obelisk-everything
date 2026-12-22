# tracker #88 recheck probe (starscream): the adversarial cases of adv88/adv88b/adv88c against the new API.
import sys, os, math, datetime, importlib.util
P = sys.argv[1]; PJ = sys.argv[2]
sys.path.insert(0, os.path.dirname(P))
spec = importlib.util.spec_from_file_location('stepclass88', P); sc = importlib.util.module_from_spec(spec); sys.modules['stepclass88'] = sc; spec.loader.exec_module(sc)
D0 = datetime.date(1788, 1, 1); day = lambda n: D0 + datetime.timedelta(days=n)
def try_(name, f):
    try: print(f'{name}: OK -> {f()}')
    except Exception as e: print(f'{name}: {type(e).__name__}: {e}')
PV = {'h': 0.01, 'd': 0.25}
p = lambda pid, h, d, **k: sc.Paragraph(pid, [(h, d)], **k)
dc = lambda stands, **k: sc.direction_check(stands, 'R1 synthetic', pooled_var=PV, **k)
# F1
ub = {c: v * 200 / sc.chi2_ppf(0.05, 200) for c, v in PV.items()}
allj = sc.Look(day(0), [sc.Essay('e', day(0), 'w', 'defender', [sc.Paragraph(f'j{i}', [(0.5, 1)] * 5) for i in range(3)])])
for rv in (None, 'own', 'pooled', 'Pooled'):
    try_(f'F1 three identical five-read paragraphs, repeat_variance={rv!r}', lambda: round(sc.se_rule_a(allj, 'd', ub, rv), 4))
# F2
def zero_read(**k):
    a = sc.Essay('e1', day(0), 'w', 'defender', [p('a', .5, 1), sc.Paragraph('a2', [], planned_reads=1)])
    b = sc.Essay('e2', day(5), 'w', 'defender', [p('b', .5, 1)])
    r = dc([sc.Stand('w', ('s',), [a, b])], **k); return r['verdict'].name, r['W_complete'], r['W_all'], r['jitter_source']
try_('F2 zero-read paragraph, jitter_complete=True', lambda: zero_read(jitter_complete=True))
try_('F2 zero-read paragraph, planned None', lambda: (lambda a, b: dc([sc.Stand('w', ('s',), [a, b])], jitter_complete=True)['verdict'].name)(
    sc.Essay('e1', day(0), 'w', 'defender', [sc.Paragraph('a2', [])]), sc.Essay('e2', day(5), 'w', 'defender', [p('b', .5, 1)])))
jit_ok = [sc.Paragraph(f'j{i}', [(0.5, 1)] * 5, planned_reads=5) for i in range(3)]
jit_bad = jit_ok[:2] + [sc.Paragraph('j2', [(0.5, 1)] * 4, planned_reads=5)]
def steps10(**k):
    sts = []
    for i in range(10):
        e1 = sc.Essay(f'a{i}', day(0), f'w{i}', 'defender', [p(f'a{i}-{j}', .5, 1) for j in range(3)])
        e2 = sc.Essay(f'b{i}', day(5), f'w{i}', 'defender', [p(f'b{i}-{j}', .2, 0) for j in range(3)])
        sts.append(sc.Stand(f'w{i}', ('s',), [e1, e2]))
    r = dc(sts, repeat_variance='pooled', **k); return r['verdict'].name, r['jitter_complete'], r['jitter_source']
try_('F2 jitter sample complete (computed)', lambda: steps10(jitter_paragraphs=jit_ok))
try_('F2 jitter sample 4 of 5 reads (computed) but caller says True', lambda: steps10(jitter_paragraphs=jit_bad, jitter_complete=True))
try_('F2 jitter sample without planned_reads, no flag', lambda: steps10(jitter_paragraphs=[sc.Paragraph('j', [(0.5, 1)] * 5)]))
# F3
try_('F3 one Paragraph listed four times', lambda: sc.Essay('e1', day(0), 'w', 'defender', [p('a', .5, 1)] * 4))
try_('F3 same pid in two essays, same date', lambda: sc.Stand('w', ('s',), [sc.Essay('e1', day(0), 'w', 'd', [p('a', .5, 1)]), sc.Essay('e1c', day(0), 'w', 'd', [p('a', .5, 1)])]))
try_('F3 same pid in two essays, different dates', lambda: sc.Stand('w', ('s',), [sc.Essay('e1', day(0), 'w', 'd', [p('a', .5, 1)]), sc.Essay('e2', day(9), 'w', 'd', [p('a', .5, 1)])]))
try_('F3 (not refused?) same pid in two stands of different writers', lambda: [sc.Stand('w', ('s',), [sc.Essay('e1', day(0), 'w', 'd', [p('a', .5, 1)])]), sc.Stand('v', ('s',), [sc.Essay('e9', day(0), 'v', 'd', [p('a', .5, 1)])])] and 'accepted')
# F5
cls = [sc.StepClass('x', 'defender', (i,), h, d, None, None, True, None) for i, (h, d) in enumerate([(-1, 0)] * 4 + [(0, -1)] * 3 + [(1, 1)] + [(0, 0)] * 2)]
v = sc.verdict(cls); b = sc.bits(cls); print('F5 both bits fail:', v.name, b); print('  ', sc.wording(v.name, b, 'R1 synthetic'))
sys.argv = [sys.argv[0]]
import repro88 as r
t = ([{'h': -1, 'd': -1, 'side': 'defender', 'writer': 'publius (alexander hamilton)'}] * 40 +
     [{'h': -1, 'd': -1, 'side': 'opponent', 'writer': 'brutus'}] * 7 + [{'h': 1, 'd': 0, 'side': 'opponent', 'writer': 'brutus'}] * 3)
res = sc.direction_check(r.stands_from_signs(t), 'R1 synthetic', 'A', r.TINY, jitter_complete=True)
print('F5 qualified (UNDECIDED without Hamilton):', res['verdict'].name, res['qualifications'])
t2 = [{'h': -1, 'd': -1, 'side': 'defender', 'writer': 'publius (alexander hamilton)'}] * 40 + [{'h': 1, 'd': 1, 'side': 'opponent', 'writer': 'brutus'}] * 10
res = sc.direction_check(r.stands_from_signs(t2), 'R1 synthetic', 'A', r.TINY, jitter_complete=True)
print('F5 qualified (side AGAINST):', res['verdict'].name, res['qualifications'])
print('  ', [l for l in sc.report_direction(res) if 'qualified' in l])
# F6
probes = sc.load_probes(PJ); ids = sc.departure_probe_ids(probes)
ok2 = {a: {'1787': 0, 'amend_x': 0, 'amend_ii_vii': 2, 'confederation': 2}[g] for a, (tp, g) in sc.ANCHORS.items()}
stance = {'b1-p011': 0, 'pamin-p032': 1, 'b5-p008': 1, 'b15-p004': 2, 'f26-p010': 0}
full = {i: 0 for i in ids}; full.update(stance)
for k in ('aoc-p19',):
    for x in (99, 0.5, 4, 5, True, 3.0):
        g = dict(ok2); g[k] = x; try_(f'F6 G0 {k}={x!r}', lambda: sc.g0_check(g, 2).passed)
try_('F6 gate, only 5 stance probes', lambda: sc.reader_gate([ok2], stance, 2, probes).reasons)
try_('F6 gate, all 28', lambda: (sc.reader_gate([ok2], full, 2, probes).passed, sc.reader_gate([ok2], full, 2, probes).detail['calls']))
try_('F6 gate, 27 + one unknown id', lambda: sc.reader_gate([ok2], {**{i: 0 for i in ids[:-1]}, 'zz': 0, **stance}, 2, probes).passed)
try_('F6 gate, option missing', lambda: sc.reader_gate([ok2], full, None, probes))
try_('F6 gate, three versions + 28 = 64 calls', lambda: (lambda bad: sc.reader_gate([bad, bad, ok2], full, 2, probes).detail['calls'])({**ok2, 'aoc-p19': 1}))
# E2
def e2(rule):
    sts = []
    for i in range(10):
        n1 = 1 if i < 3 else 3
        e1 = sc.Essay(f'a{i}', day(0), f'w{i}', 'defender', [p(f'a{i}-{j}', .5 + .01 * j, 1) for j in range(n1)])
        e2_ = sc.Essay(f'b{i}', day(5), f'w{i}', 'defender', [p(f'b{i}-{j}', .2 + .01 * j, 0) for j in range(3)])
        sts.append(sc.Stand(f'w{i}', ('s',), [e1, e2_]))
    rr = sc.direction_check(sts, 'R1 synthetic', rule, PV, jitter_complete=True, repeat_variance='pooled')
    return rr['verdict'].name, rr['verdict'].counts(), 'unavailable', rr['W_unavailable'], 'W_complete', rr['W_complete'], rr['W_all']
try_('E2 three of ten steps with a one-paragraph look, rule A', lambda: e2('A'))
try_('E2 same, rule B', lambda: e2('B'))
def e2_incomplete():
    # 10 steps: 3 with q=1 looks (not available under B) and 1 incomplete -> 9 of 10 complete
    sts = []
    for i in range(10):
        n1 = 1 if i < 3 else 3
        pl = 2 if i == 9 else None
        e1 = sc.Essay(f'a{i}', day(0), f'w{i}', 'defender', [sc.Paragraph(f'a{i}-{j}', [(.5, 1)], planned_reads=pl) for j in range(n1)])
        e2_ = sc.Essay(f'b{i}', day(5), f'w{i}', 'defender', [p(f'b{i}-{j}', .2, 0) for j in range(3)])
        sts.append(sc.Stand(f'w{i}', ('s',), [e1, e2_]))
    rr = sc.direction_check(sts, 'R1 synthetic', 'B', PV, jitter_complete=True, repeat_variance='pooled')
    return rr['verdict'].name, rr['verdict'].counts(), rr['W_unavailable'], rr['W_complete'], rr['W_all']
try_('E2 + one incomplete step, rule B (9 of 10 complete incl. 3 not available)', e2_incomplete)
