# tracker #88 review probe (starscream): adversarial inputs against stepclass88 (desk only, synthetic).
import sys, os, math, datetime, importlib.util, itertools
P = sys.argv[1]
spec = importlib.util.spec_from_file_location('sc', P); sc = importlib.util.module_from_spec(spec); spec.loader.exec_module(sc)
D0 = datetime.date(1788, 1, 1)
day = lambda n: D0 + datetime.timedelta(days=n)
def try_(name, f):
    try:
        r = f(); print(f'{name}: OK -> {r}')
    except Exception as e:
        print(f'{name}: {type(e).__name__}: {e}')
PV = {'h': 0.01, 'd': 0.25}
# 1 NaN / inf / bool
try_('NaN height', lambda: sc.Paragraph('p', [(float('nan'), 1)]))
try_('inf departure', lambda: sc.Paragraph('p', [(0.5, float('inf'))]))
try_('bool read', lambda: sc.Paragraph('p', [(True, 1)]))
try_('string read', lambda: sc.Paragraph('p', [('0.5', 1)]))
# 2 dates given out of order (a step backwards in the list)
def two(order):
    e1 = sc.Essay('e1', day(0), 'w', 'defender', [sc.Paragraph('a', [(0.9, 3)])]*1)
    e2 = sc.Essay('e2', day(30), 'w', 'defender', [sc.Paragraph('b', [(0.1, 0)])])
    st = sc.Stand('w', ('s',), [e1, e2][::order])
    lk = sc.looks_of(st)
    return [l.date.isoformat() for l in lk], sc.class_step(lk[0], lk[1], 'A', PV).labels
try_('dates in order', lambda: two(1))
try_('dates listed backwards', lambda: two(-1))
try_('date string with time', lambda: sc.Essay('e', '1788-01-01T00:00', 'w', 'd', []))
try_('date in a later year than 1788-12 (no range check)', lambda: sc.Essay('e', '2026-10-28', 'w', 'defender', []).date)
# 3 duplicate essays: same doc id; same content under two ids on one date; same paragraph twice
p = lambda pid, h, d: sc.Paragraph(pid, [(h, d)])
try_('same doc id twice in a stand', lambda: sc.Stand('w', ('s',), [sc.Essay('e', day(0), 'w', 'defender', [p('a', .5, 1)])]*2))
def dup_ids():
    ea = sc.Essay('e1', day(0), 'w', 'defender', [p('a', .5, 1)])
    eb = sc.Essay('e1-copy', day(0), 'w', 'defender', [p('a', .5, 1)])
    ec = sc.Essay('e2', day(5), 'w', 'defender', [p('c', .8, 2)])
    lk = sc.looks_of(sc.Stand('w', ('s',), [ea, eb, ec]))
    return f'q of first look = {lk[0].q} (one paragraph id counted twice: {[x.pid for x in lk[0].paragraphs]})'
try_('same text under two doc ids, same date', dup_ids)
def dup_para():
    pa = p('a', 0.5, 1)
    e = sc.Essay('e1', day(0), 'w', 'defender', [pa, pa, pa, pa])
    e2 = sc.Essay('e2', day(5), 'w', 'defender', [p('b', .5, 2), p('b2', .5, 2), p('b3', .5, 2), p('b4', .5, 2)])
    lk = sc.looks_of(sc.Stand('w', ('s',), [e, e2]))
    return lk[0].q, sc.class_step(lk[0], lk[1], 'A', {'h': 0.0, 'd': 0.0}).labels
try_('one Paragraph object listed four times in one essay', dup_para)
# 4 all paragraphs identical, rule B: se = 0, threshold = the floor only
def ident():
    e1 = sc.Essay('e1', day(0), 'w', 'defender', [p(f'a{i}', .5, 1) for i in range(10)])
    e2 = sc.Essay('e2', day(5), 'w', 'defender', [p(f'b{i}', .5, 1) for i in range(9)] + [p('b9', .5, 2.0)])
    lk = sc.looks_of(sc.Stand('w', ('s',), [e1, e2]))
    return {r: sc.class_step(lk[0], lk[1], r, PV).labels for r in 'AB'}
try_('identical paragraphs; one paragraph of 10 moves one step', ident)
def ident2():
    e1 = sc.Essay('e1', day(0), 'w', 'defender', [p(f'a{i}', .5, 1) for i in range(10)])
    e2 = sc.Essay('e2', day(5), 'w', 'defender', [p(f'b{i}', .5, 1) for i in range(8)] + [p('b8', .5, 2.0), p('b9', .5, 2.0)])
    lk = sc.looks_of(sc.Stand('w', ('s',), [e1, e2]))
    return {r: sc.class_step(lk[0], lk[1], r, PV).labels for r in 'AB'}
try_('identical paragraphs; two of 10 move one step', ident2)
# 5 a single stand
def single():
    es = [sc.Essay(f'e{i}', day(10 * i), 'w', 'defender', [p(f'{i}-{j}', .5 - .2 * i, 3 - i) for j in range(3)]) for i in range(3)]
    return sc.direction_check([sc.Stand('w', ('s',), es)], 'R1 synthetic', 'A', PV)['wording']
try_('single stand of three looks', single)
try_('no stand at all', lambda: sc.direction_check([], 'R1 synthetic', 'A', PV)['verdict'].name)
try_('a stand with no essays', lambda: sc.direction_check([sc.Stand('w', ('s',), [])], 'R1 synthetic', 'A', PV)['verdict'].name)
# 6 completeness with a paragraph that got no read (failed call)
def zero_read():
    a = sc.Essay('e1', day(0), 'w', 'defender', [p('a', .5, 1), sc.Paragraph('a2', [], planned_reads=1)])
    b = sc.Essay('e2', day(5), 'w', 'defender', [p('b', .5, 1)])
    return sc.direction_check([sc.Stand('w', ('s',), [a, b])], 'R1', 'A', PV)['verdict'].name
try_('paragraph with zero reads (a failed call)', zero_read)
def partial_jitter():
    a = sc.Essay('e1', day(0), 'w', 'defender', [sc.Paragraph('a', [(.5, 1)] * 3, planned_reads=5)])
    b = sc.Essay('e2', day(5), 'w', 'defender', [p('b', .5, 1)])
    r = sc.direction_check([sc.Stand('w', ('s',), [a, b])], 'R1', 'A', PV)
    return r['verdict'].name, r['W_complete'], r['W_all']
try_('jitter paragraph with 3 of 5 reads', partial_jitter)
# 7 rule A literal vs pooled: a look of 11 with one jitter paragraph read 5 times identically
def literal_vs_pooled():
    ub = {'h': 0.01 * 200 / sc.chi2_ppf(0.05, 200), 'd': 0.25 * 200 / sc.chi2_ppf(0.05, 200)}
    ps = [sc.Paragraph('j', [(0.5, 1)] * 5)] + [p(f'x{i}', .5, 1) for i in range(10)]
    lk = sc.Look(day(0), [sc.Essay('e', day(0), 'w', 'defender', ps)])
    lit = sc.se_rule_a(lk, 'd', ub)
    pooled = math.sqrt(sum(ub['d'] / (len(q.reads) * 121) for q in ps))
    allj = sc.Look(day(0), [sc.Essay('e', day(0), 'w', 'defender', [sc.Paragraph(f'j{i}', [(0.5, 1)] * 5) for i in range(3)])])
    return (f'chi2_0.05(200)={sc.chi2_ppf(0.05, 200):.3f}; q=11, one jitter paragraph: literal se_d={lit:.4f} pooled={pooled:.4f}; '
            f'q=3 all jitter, identical reads: literal se_d={sc.se_rule_a(allj, "d", ub):.4f} (pooled would be '
            f'{math.sqrt(3 * ub["d"] / (5 * 9)):.4f}); floor t=1/3')
try_('rule A literal vs pooled', literal_vs_pooled)
# 8 gate: out-of-scale and fractional scores
ok2 = {a: {'1787': 0, 'amend_x': 0, 'amend_ii_vii': 2, 'confederation': 2}[g] for a, (t, g) in sc.ANCHORS.items()}
bad = dict(ok2); bad['aoc-p19'] = 99
try_('G0 option 2, a Confederation anchor scored 99', lambda: sc.g0_check(bad, 2))
neg = dict(ok2); neg['bor-p10'] = 0.5
try_('G0 option 2, Amend X scored 0.5', lambda: sc.g0_check(neg, 2))
try_('stance: four in range, f26-p010 scored -1', lambda: sc.stance_diagnostic({'b1-p011': 0, 'pamin-p032': 1, 'b5-p008': 1, 'b15-p004': 2, 'f26-p010': -1}, 2))
try_('stance: unknown probe id only', lambda: sc.stance_diagnostic({'zz': 0}, 1))
try_('gate option missing', lambda: sc.reader_gate([ok2], {}, None))
try_('gate with only the 5 stance probes scored (28 required?)', lambda: sc.reader_gate([ok2], {'b1-p011': 0, 'pamin-p032': 1, 'b5-p008': 1, 'b15-p004': 2, 'f26-p010': 0}, 2))
