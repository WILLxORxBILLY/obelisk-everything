"""tracker #88: tests for stepclass88 (desk only; synthetic inputs; no reader, no real score).

Run: PYTHONPATH=package/src ~/.venvs/obelisk/bin/python -m pytest records/runs/20261028-step-classing -q -p no:cacheprovider
The three reproduction tests take about two minutes together (signtest85b at its full 2,000 tables per mix,
the probes at their default 400).
"""
import datetime
import hashlib
import itertools
import json
import math
import os

import pytest

import stepclass88 as sc
import repro88
import dryrun88

HERE = os.path.dirname(os.path.abspath(__file__))
PROBES = os.path.join(os.path.dirname(HERE), '20261022-ratification-reader', 'probes.jsonl')
D0 = datetime.date(1788, 1, 1)


def day(n):
    return D0 + datetime.timedelta(days=n)


def para(pid, *reads, words=None, planned=None):
    return sc.Paragraph(pid, list(reads), words=words, planned_reads=planned)


def essay(doc, n, paras, writer='w', side='defender'):
    return sc.Essay(doc, day(n), writer, side, paras)


def stand(essays, writer='w', subj=('s',)):
    return sc.Stand(writer, subj, essays)


PV0 = {'h': 0.0, 'd': 0.0}


# ------------------------------------------------------------------------------------------------ reproduction

def test_reproduce_signtest85_fixed_and_monte_carlo_both_rules():
    res = repro88.repro_signtest85(out=lambda s: None)
    assert len(res) == 22, res          # 11 fixed tables, T8 per side under 2 rules, 9 generators
    assert all(res.values()), [k for k, v in res.items() if not v]


def test_reproduce_signtest85b_exactly_both_rules():
    res = repro88.repro_signtest85b(out=lambda s: None)
    assert len(res) == 6
    assert all(res.values()), [k for k, v in res.items() if not v]


def test_reproduce_review_probes_both_rules():
    res = repro88.repro_probes(out=lambda s: None)
    assert len(res) == 1 + 12 + 4
    assert all(res.values()), [k for k, v in res.items() if not v]


# ------------------------------------------------------------------------------------------------ place and error

def test_place_is_mean_of_paragraph_means():
    lk = sc.Look(D0, [essay('e', 0, [para('a', (0.2, 1), (0.4, 3)), para('b', (0.6, 2))])])
    assert sc.look_place(lk, 'h') == pytest.approx((0.3 + 0.6) / 2)
    assert sc.look_place(lk, 'd') == pytest.approx((2 + 2) / 2)


def test_rule_a_uses_own_variance_for_repeats_and_pooled_for_single_reads():
    a = para('a', (0.2, 1), (0.4, 3))          # own var h 0.02, d 2.0; 2 reads
    b = para('b', (0.6, 2))                     # read once -> pooled
    lk = sc.Look(D0, [essay('e', 0, [a, b])])
    pv = {'h': 0.01, 'd': 0.5}
    q = 2
    assert sc.se_rule_a(lk, 'h', pv, 'own') == pytest.approx(math.sqrt(0.02 / (2 * q * q) + 0.01 / (1 * q * q)))
    assert sc.se_rule_a(lk, 'd', pv, 'own') == pytest.approx(math.sqrt(2.0 / (2 * q * q) + 0.5 / (1 * q * q)))
    assert sc.se_rule_a(lk, 'd', pv, 'pooled') == pytest.approx(math.sqrt(0.5 / (2 * q * q) + 0.5 / (1 * q * q)))


def test_F1_repeat_variance_must_be_declared_and_the_two_readings_differ():
    # [F1] three paragraphs, each read five times identically in whole steps: 0 (own) against 0.141 (pooled)
    ub = {'h': 0.01 * 200 / sc.chi2_ppf(0.05, 200), 'd': 0.25 * 200 / sc.chi2_ppf(0.05, 200)}
    lk = sc.Look(D0, [essay('e', 0, [para(f'j{i}', *[(0.5, 1)] * 5) for i in range(3)])])
    with pytest.raises(sc.NeedsDecision):
        sc.se_rule_a(lk, 'd', ub)
    with pytest.raises(sc.NeedsDecision):
        sc.se_rule_a(lk, 'd', ub, 'own-ish')
    assert sc.se_rule_a(lk, 'd', ub, 'own') == 0.0
    assert sc.se_rule_a(lk, 'd', ub, 'pooled') == pytest.approx(0.1407, abs=5e-5)
    once = sc.Look(D0, [essay('e', 0, [para(f'x{i}', (0.5, 1)) for i in range(3)])])
    assert sc.se_rule_a(once, 'd', ub) == pytest.approx(math.sqrt(3 * ub['d'] / 9))   # read once: no reading needed
    st = stand([essay('e1', 0, [para('a', *[(0.5, 1)] * 5)]), essay('e2', 4, [para('b', (0.5, 1))])])
    with pytest.raises(sc.NeedsDecision):
        sc.direction_check([st], 'R', 'A', ub, jitter_complete=True)


def test_rule_b_is_spread_of_paragraph_means_over_root_q():
    lk = sc.Look(D0, [essay('e', 0, [para('a', (0.2, 1), (0.4, 3)), para('b', (0.6, 2)), para('c', (0.9, 0))])])
    ms = [0.3, 0.6, 0.9]
    sd = math.sqrt(sum((x - 0.6) ** 2 for x in ms) / 2)
    assert sc.se_rule_b(lk, 'h') == pytest.approx(sd / math.sqrt(3))


def test_chi_square_quantiles_and_upper_bound():
    assert sc.chi2_ppf(0.05, 1) == pytest.approx(0.0039321, rel=1e-4)
    assert sc.chi2_ppf(0.05, 4) == pytest.approx(0.710723, rel=1e-5)
    assert sc.chi2_ppf(0.95, 10) == pytest.approx(18.307038, rel=1e-6)
    assert sc.chi2_ppf(0.05, 200) == pytest.approx(168.2786, rel=1e-5)
    assert sc.variance_upper_bound(1.0, 200) == pytest.approx(200 / 168.2786, rel=1e-5)


def test_jitter_sample_of_50_by_5_has_200_df():
    ps = [para(f'p{i}', *[(0.1 * (k % 3), k % 2) for k in range(5)]) for i in range(50)]
    ub = sc.jitter_upper_bound(ps)
    assert ub['df'] == 200
    s2, df = sc.pooled_reread_variance(ps, 'h')
    assert ub['h'] == pytest.approx(df * s2 / sc.chi2_ppf(0.05, 200))
    with pytest.raises(sc.DataError):
        sc.pooled_reread_variance([para('x', (0.1, 1))], 'h')


# ------------------------------------------------------------------------------------------------ adversarial

def test_empty_essay_alone_has_no_place_and_raises():
    st = stand([essay('e1', 0, []), essay('e2', 5, [para('a', (0.5, 1))])])
    with pytest.raises(sc.EmptyLook):
        sc.direction_check([st], 'R', 'A', PV0, jitter_complete=True)
    with pytest.raises(sc.EmptyLook):
        sc.direction_check([st], 'R', 'B', PV0, jitter_complete=True)


def test_empty_essay_beside_another_on_the_same_date_contributes_nothing():
    full = essay('e1', 0, [para('a', (0.5, 1)), para('b', (0.5, 1))])
    st = stand([full, essay('e0', 0, []), essay('e2', 5, [para('c', (0.5, 1)), para('d', (0.5, 1))])])
    lk = sc.looks_of(st)
    assert len(lk) == 2 and lk[0].q == 2 and lk[0].key == ('e0', 'e1')
    s = sc.class_step(lk[0], lk[1], 'A', PV0)
    assert (s.h, s.d, s.status) == (0, 0, 'unmoved')


def test_one_paragraph_rule_a_floor_needs_more_than_one_step():
    # q = 1 on both sides, no jitter: t = one step / 1, so a one-step change never counts (A1 line 562-563)
    for dd, want in ((1.0, 0), (-1.0, 0), (2.0, 1), (-2.0, -1)):
        st = stand([essay('e1', 0, [para('a', (0.5, 2.0))]), essay('e2', 3, [para('b', (0.5, 2.0 + dd))])])
        lk = sc.looks_of(st)
        s = sc.class_step(lk[0], lk[1], 'A', PV0)
        assert s.d == want, (dd, s.d)


def test_E2_one_paragraph_look_is_not_available_under_rule_b():
    # [E2] DRAFT §5.3 at c718267: the §11 error is not computed for a look of fewer than two paragraphs
    st = stand([essay('e1', 0, [para('a', (0.5, 2.0))]), essay('e2', 3, [para('b', (0.5, 4.0))])])
    lk = sc.looks_of(st)
    assert sc.se_rule_b(lk[0], 'd') is None
    b = sc.class_step(lk[0], lk[1], 'B', PV0)
    assert (b.available, b.status, b.labels, b.moved) == (False, 'not available', ('not available', 'not available'), False)
    a = sc.class_step(lk[0], lk[1], 'A', {'h': 0.01, 'd': 0.25})              # rule A unaffected
    assert (a.available, a.h, a.d) == (True, 0, 1)


def test_E2_rule_b_leaves_the_steps_out_and_prints_how_many():
    one = stand([essay('o1', 0, [para('a', (0.5, 2.0))], writer='w1'),             # q = 1, then q = 1, then q = 2
                 essay('o2', 3, [para('b', (0.5, 4.0))], writer='w1'),
                 essay('o3', 6, [para('c', (0.5, 4.0)), para('d', (0.5, 4.0))], writer='w1')], writer='w1')
    two = [stand([essay(f'x{i}', 0, [para(f'x{i}a', (0.9, 3.0)), para(f'x{i}b', (0.9, 3.0))], writer=f'v{i}'),
                  essay(f'y{i}', 4, [para(f'y{i}a', (0.1, 0.0)), para(f'y{i}b', (0.1, 0.0))], writer=f'v{i}')],
                 writer=f'v{i}') for i in range(8)]
    pv = {'h': 0.0001, 'd': 0.01}
    ra = sc.direction_check([one] + two, 'R', 'A', pv, jitter_complete=True)
    rb = sc.direction_check([one] + two, 'R', 'B', pv, jitter_complete=True)
    assert ra['W_unavailable'] == 0 and ra['verdict'].W == 10 and ra['W_complete'] == 10
    assert rb['W_unavailable'] == 2 and rb['verdict'].W == 8 and rb['W_complete'] == 10   # both steps of 'one'
    assert rb['verdict'].name == 'WITH' and rb['verdict'].M == 8                          # not counted as moved
    assert rb['per_stand'][0][2].W == 0 and rb['per_stand_unavailable'][0] == 2
    text = '\n'.join(sc.report_direction(ra, [rb]))
    assert 'not available: none (rule A needs no paragraph spread)' in text
    assert 'left out of the counts: 2' in text
    assert '2 step(s) not available' in '\n'.join(sc.report_direction(rb))


def test_E2_zero_paragraph_look_still_stops_under_both_rules():
    st = stand([essay('e1', 0, []), essay('e2', 3, [para('b', (0.5, 1.0)), para('c', (0.5, 1.0))])])
    lk = sc.looks_of(st)
    for rule in ('A', 'B'):
        with pytest.raises(sc.EmptyLook):
            sc.class_step(lk[0], lk[1], rule, PV0)


def test_identical_dates_make_one_look_and_no_step():
    st = stand([essay('e1', 0, [para('a', (0.1, 0))]), essay('e2', 0, [para('b', (0.9, 5))])])
    assert len(sc.looks_of(st)) == 1
    res = sc.direction_check([st], 'R', 'A', PV0, jitter_complete=True)
    assert res['W_all'] == 0 and res['verdict'].name == 'NO COUNT'
    assert 'as this reader placed them' in res['wording']


def test_identical_dates_inside_a_run_pool_their_paragraphs():
    st = stand([essay('e1', 0, [para('a', (0.5, 1))]), essay('e2', 4, [para('b', (0.5, 1))]),
                essay('e3', 4, [para('c', (0.5, 1))])])
    lk = sc.looks_of(st)
    assert [x.key for x in lk] == [('e1',), ('e2', 'e3')] and lk[1].q == 2


def test_zero_movement_is_still_on_both_coordinates():
    ps = lambda t: [para(f'{t}{i}', (0.4, 2.0)) for i in range(4)]
    st = stand([essay('e1', 0, ps('a')), essay('e2', 9, ps('b'))])
    lk = sc.looks_of(st)
    for rule in ('A', 'B'):
        s = sc.class_step(lk[0], lk[1], rule, {'h': 0.01, 'd': 0.3})
        assert (s.h, s.d, s.status, s.labels) == (0, 0, 'unmoved', ('still', 'still'))


def test_tie_at_the_threshold_is_still_and_one_ulp_beyond_moves():
    _, t = sc.class_coordinate(0.0, 0.03, 0.04, 5, 7, 0.1)
    assert t == pytest.approx(max(1.96 * 0.05, 0.1 / 5))
    assert sc.class_coordinate(t, 0.03, 0.04, 5, 7, 0.1)[0] == 0
    assert sc.class_coordinate(-t, 0.03, 0.04, 5, 7, 0.1)[0] == 0
    assert sc.class_coordinate(math.nextafter(t, 1), 0.03, 0.04, 5, 7, 0.1)[0] == 1
    assert sc.class_coordinate(math.nextafter(-t, -1), 0.03, 0.04, 5, 7, 0.1)[0] == -1


def _cls(n, h, d, writer='w', side='defender', start=0):
    return [sc.StepClass(writer, side, (writer, start + i), h, d, {'h': 0.0, 'd': 0.0}, None, True, None)
            for i in range(n)]


def test_verdict_ties_and_the_drafts_thresholds():
    # V/M exactly 0.5 with V = 13 of W = 61: AGAINST (DRAFT: "With W = 61 this needs V >= 13 and V >= M/2")
    t = _cls(13, 1, 0) + _cls(13, -1, 0, start=13) + _cls(35, 0, 0, start=26)
    assert sc.verdict(t).name == 'AGAINST'
    t = _cls(12, 1, 0) + _cls(12, -1, 0, start=12) + _cls(37, 0, 0, start=24)
    assert sc.verdict(t).name == 'UNDECIDED'
    assert min(v for v in range(62) if sc.binom_sf(v, 61, 0.10) <= 0.01) == 13
    # C/M exactly 0.75 at M = 8 (T6) is UNDECIDED; the draft's WITH minima 7/8, 9/10, 15/20, 23/30, 46/61
    assert sc.verdict(_cls(6, -1, -1) + _cls(2, 1, 0, start=6) + _cls(53, 0, 0, start=8)).name == 'UNDECIDED'
    for M, cmin in ((8, 7), (10, 9), (20, 15), (30, 23), (61, 46)):
        got = min(c for c in range(M + 1)
                  if sc.verdict(_cls(c, -1, 0) + _cls(M - c, 1, 0, start=c) + _cls(61 - M, 0, 0, start=M)).name == 'WITH')
        assert got == cmin, (M, got)
    assert sc.verdict(_cls(7, -1, -1) + _cls(54, 0, 0, start=7)).name == 'NO COUNT'


def test_against_counted_out_of_all_steps_not_moved():
    t = _cls(4, 1, 0) + _cls(4, -1, 0, start=4) + _cls(53, 0, 0, start=8)     # signtest85 T2
    assert sc.verdict(t, 'W').name == 'UNDECIDED' and sc.verdict(t, 'M').name == 'AGAINST'


def test_bits_tie_fails_and_bits_never_change_the_verdict():
    t = _cls(10, -1, 0) + _cls(10, 1, 0, start=10)
    assert sc.bits(t) == {'inward': False, 'downward': False}
    t4 = _cls(61, -1, 0)                                                     # signtest85 T4
    assert sc.verdict(t4).name == 'WITH' and sc.bits(t4) == {'inward': False, 'downward': True}


def test_wording_names_the_reader_and_qualifies_a_one_measure_with():
    w = sc.wording('WITH', {'inward': False, 'downward': True}, 'R1 (Claude)')
    assert w.startswith('Reader: R1 (Claude).') and 'as this reader placed them' in w
    assert 'with our rule on height only; departure not shown to fall' in w
    w = sc.wording('WITH', {'inward': True, 'downward': False}, 'R1')
    assert 'with our rule on departure only; height not shown to fall' in w
    w = sc.wording('WITH', {'inward': False, 'downward': False}, 'R1')      # [F5] one consistent sentence
    assert 'neither measure shown to fall on its own' in w and 'height only' not in w and 'departure only' not in w
    w = sc.wording('AGAINST', None, 'R1')
    assert 'moved the other way' in w and 'three causes' in w
    for v in ('NO COUNT', 'UNDECIDED', 'WITH'):
        assert 'as this reader placed them' in sc.wording(v, {'inward': True, 'downward': True}, 'R1')


def _signed_stands(rows):
    """rows: (writer, side, h sign, d sign) -> one stand per row via repro88's builder."""
    return repro88.stands_from_signs([{'writer': w, 'side': s, 'h': h, 'd': d} for w, s, h, d in rows])


def test_qualified_and_unqualified_with():
    TINY = repro88.TINY
    rows = [('publius (alexander hamilton)', 'defender', -1, -1)] * 20 + [('brutus', 'opponent', -1, -1)] * 20
    res = sc.direction_check(_signed_stands(rows), 'R', 'A', TINY, jitter_complete=True)
    assert res['verdict'].name == 'WITH' and res['qualified'] is False
    res = sc.direction_check(_signed_stands([('brutus', 'opponent', -1, 0)] * 40), 'R', 'A', TINY, jitter_complete=True)
    assert res['verdict'].name == 'WITH' and res['qualified'] is True            # height only
    assert res['qualifications'] == ['height only: departure not shown to fall']
    assert 'qualified WITH' in '\n'.join(sc.report_direction(res)) and 'height only' in '\n'.join(sc.report_direction(res))
    rows = [('publius (alexander hamilton)', 'defender', -1, -1)] * 40 + [('brutus', 'opponent', 1, 1)] * 10
    res = sc.direction_check(_signed_stands(rows), 'R', 'A', TINY, jitter_complete=True)
    assert res['verdict'].name == 'WITH' and res['per_side']['opponent'].name == 'AGAINST'
    assert res['qualified'] is True                                              # a side AGAINST beside
    assert any("opponents' own steps" in q for q in res['qualifications'])
    # [F5] the reviewer's adv88c case: no side AGAINST, both flags pass, UNDECIDED without Hamilton
    rows = ([('publius (alexander hamilton)', 'defender', -1, -1)] * 40 + [('brutus', 'opponent', -1, -1)] * 7 +
            [('brutus', 'opponent', 1, 0)] * 3)
    res = sc.direction_check(_signed_stands(rows), 'R', 'A', TINY, jitter_complete=True)
    assert res['verdict'].name == 'WITH' and res['qualifications'] == [
        'without publius (alexander hamilton) the verdict is UNDECIDED, not WITH']


def test_report_prints_counts_not_step_sizes():
    st = stand([essay('e1', 0, [para('a', (0.5, 1.0)), para('b', (0.5, 1.0))]),
                essay('e2', 9, [para('c', (0.123456, 1.0)), para('d', (0.123456, 1.0))])])
    text = '\n'.join(sc.report_direction(sc.direction_check([st] * 1, 'R', 'A', PV0, jitter_complete=True)))
    assert '0.37' not in text and '0.123' not in text and 'Reader: R.' in text


def test_completeness_rule():
    def st(i, planned):
        return stand([essay(f'a{i}', 0, [para(f'a{i}', (0.5, 1))], writer=f'w{i}'),
                      essay(f'b{i}', 3, [para(f'b{i}', (0.5, 1), planned=planned)], writer=f'w{i}')], writer=f'w{i}')
    ok = [st(i, None) for i in range(9)] + [st(9, 5)]                            # 9 of 10 complete
    assert sc.direction_check(ok, 'R', 'A', PV0, jitter_complete=True)['W_complete'] == 9
    assert sc.direction_check(ok, 'R', 'A', PV0, jitter_complete=True)['verdict'].name != 'INCOMPLETE'
    bad = [st(i, None) for i in range(8)] + [st(8, 5), st(9, 5)]                 # 8 of 10
    assert sc.direction_check(bad, 'R', 'A', PV0, jitter_complete=True)['verdict'].name == 'INCOMPLETE'
    assert sc.direction_check(ok, 'R', 'A', PV0, jitter_complete=False)['verdict'].name == 'INCOMPLETE'


def test_shared_step_counted_once():
    e = [essay('e1', 0, [para('a', (0.9, 3))]), essay('e2', 5, [para('b', (0.1, 0))])]
    two = [sc.Stand('w', ('s1',), e), sc.Stand('w', ('s2',), e)]
    res = sc.direction_check(two, 'R', 'A', PV0, jitter_complete=True)
    assert res['W_all'] == 1 and [v.W for _, _, v in res['per_stand']] == [1, 1]


def test_bad_data_is_refused():
    with pytest.raises(sc.DataError):
        para('x', (float('nan'), 1))
    with pytest.raises(sc.DataError):
        para('x', (0.1,))
    with pytest.raises(sc.DataError):
        sc.Stand('w', ('s',), [essay('e', 0, [], writer='v')])
    with pytest.raises(sc.DataError):
        sc.direction_check([stand([essay('e1', 0, [para('a', (0.5, 1))]), essay('e2', 2, [para('b', (0.5, 1))])])],
                           'R', 'A', None, jitter_complete=True)


def test_spearman_ties_and_undefined():
    assert sc.spearman([1, 2, 3, 4], [10, 20, 30, 40]) == pytest.approx(1.0)
    assert sc.spearman([1, 2, 2, 3], [1, 2, 2, 3]) == pytest.approx(1.0)
    assert sc.spearman([1, 1, 1], [1, 2, 3]) is None
    assert sc.spearman([1, 2], [1, 2]) is None


def test_look_readings_on_the_drafts_runs():
    def lks(gaps):
        days, d = [0], 0
        for g in gaps:
            d += g
            days.append(d)
        return sc.looks_of(stand([essay(f'e{i}', x, [para(f'p{i}', (0.5, 1))]) for i, x in enumerate(days)]))
    tax = lks([15, 16, 4, 1, 3, 3])                 # Hamilton, taxing (Appendix B): A 7, B 7, C 5
    assert [sc.look_count(tax, r) for r in 'ABC'] == [7, 7, 5] and len(sc.reading_windows(tax, 'C')) == 4
    app = lks([82, 1, 3, 3, 1])                     # Madison, apportionment: A 6, B 5, C 5
    assert [sc.look_count(app, r) for r in 'ABC'] == [6, 5, 5]
    arm = lks([28, 1, 2, 1])                        # Hamilton, armies: A 5, B 4, C 4
    assert [sc.look_count(arm, r) for r in 'ABC'] == [5, 4, 4]
    house = lks([78, 1, 10])                        # Madison, House elections: A 4, B 3, C 3
    assert [sc.look_count(house, r) for r in 'ABC'] == [4, 3, 3]


def test_dry_run_inputs_give_the_drafts_step_counts():
    R, D, _ = dryrun88.inputs()
    stands, jit = dryrun88.build(R, D, 'still')
    assert len(stands) == 33 and len(jit) == 50
    for rd, want in (('A', 61), ('B', 58), ('C', 41)):
        keys = {(s.writer.lower(), a.key, b.key) for s in stands for a, b in sc.reading_windows(sc.looks_of(s), rd)}
        assert len(keys) == want, (rd, len(keys))
    res = sc.direction_check(stands, 'SYNTHETIC', 'A', sc.jitter_upper_bound(jit), jitter_paragraphs=jit,
                             repeat_variance='own')
    assert res['jitter_source'] == 'computed from the jitter sample'
    assert {k: v.W for k, v in res['per_side'].items()} == {'defender': 43, 'opponent': 18}
    assert res['without'][1].W == 28                                   # 33 of the 61 steps are Hamilton's
    assert sum(len(e.paragraphs) for e in {e.doc_id: e for s in stands for e in s.essays}.values()) == 845


# ------------------------------------------------------------------------------------------------ reader gate

GOOD2 = {'const-p025': 0, 'const-p036': 0, 'const-p042': 0, 'const-p067': 0, 'const-p004': 0,
         'bor-p10': 0, 'bor-p02': 2, 'bor-p07': 2, 'aoc-p19': 2, 'aoc-p03': 2, 'aoc-p21': 2, 'aoc-p08': 2}


def test_g0_option_2_allows_ties_option_1_does_not():
    # RP §5.3: under option 2 "the 1787 and amendment groups may tie at 0, and Amend. II or VII may tie
    # Confederation at 2; every anchor in range is the whole test"
    assert sc.g0_check(GOOD2, 2).passed
    g = sc.g0_check(GOOD2, 1)
    assert not g.passed
    bad = sorted(r.split()[0] for r in g.reasons)
    assert bad == ['aoc-p03', 'aoc-p08', 'aoc-p19', 'aoc-p21', 'bor-p10']


def test_g0_one_anchor_out_of_range_stops():
    s = dict(GOOD2, **{'aoc-p03': 1})        # a Confederation anchor read 0-1, the reason aoc-p24 was dropped
    g = sc.g0_check(s, 2)
    assert not g.passed and g.reasons == ['aoc-p03 (T3, confederation) scored 1, expected >=2 under option 2']
    s = dict(GOOD2)
    del s['bor-p07']
    assert not sc.g0_check(s, 2).passed
    with pytest.raises(sc.NeedsDecision):
        sc.g0_check(GOOD2, None)
    with pytest.raises(sc.DataError):
        sc.g0_check(dict(GOOD2, **{'aoc-p24': 2}), 2)


def test_g0_three_prompt_versions_at_most():
    bad = dict(GOOD2, **{'const-p025': 1})
    assert sc.g0_gate([bad, GOOD2], 2).passed
    g = sc.g0_gate([bad, bad, bad], 2)
    assert not g.passed and 'everything stops' in g.reasons[-1]
    with pytest.raises(sc.DataError):
        sc.g0_gate([bad] * 4, 2)
    with pytest.raises(sc.DataError):
        sc.g0_gate([GOOD2, GOOD2], 2)


STANCE_OK = {'b1-p011': 1, 'pamin-p032': 0, 'b5-p008': 1, 'b15-p004': 2, 'f26-p010': 0}


def test_stance_diagnostic_examples():
    assert sc.stance_diagnostic(STANCE_OK, 2).passed
    # "a pure side or stance reader misses b1-p011, pamin-p032 and b5-p008 and fails"
    side = dict(STANCE_OK, **{'b1-p011': 3, 'pamin-p032': 3, 'b5-p008': 2})
    g = sc.stance_diagnostic(side, 2)
    assert not g.passed and g.detail['hits'] == 2
    assert sc.stance_diagnostic(dict(STANCE_OK, **{'f26-p010': 1}), 1).passed      # 4 of 5
    miss = dict(STANCE_OK)
    del miss['b5-p008']
    assert sc.stance_diagnostic(miss, 2).passed and not sc.stance_diagnostic(dict(miss, **{'f26-p010': 2}), 2).passed


def test_stance_working_reader_passes_about_98_percent():
    # RP §5.3: "a working reader with 95% per-probe hits passes with probability ≈ 0.98"
    ids = list(sc.STANCE_PROBES)
    p = 0.0
    for hits in itertools.product((True, False), repeat=5):
        s = {i: (0 if h else 4) for i, h in zip(ids, hits)}
        w = math.prod(0.95 if h else 0.05 for h in hits)
        p += w * sc.stance_diagnostic(s, 2).passed
    assert round(p, 2) == 0.98


def test_embedded_gate_tables_match_probes_jsonl():
    probes = sc.load_probes(PROBES)
    raw = open(PROBES, 'rb').read()
    assert hashlib.sha1(b'blob %d\0' % len(raw) + raw).hexdigest().startswith('7fdf2933')   # DRAFT §2.2 pin
    stance = {r['unit_id']: r['expected_d'] for r in probes if r['role'] == 'stance_diagnostic'}
    assert set(stance) == set(sc.STANCE_PROBES)
    for pid, ex in stance.items():
        assert sc.parse_range(ex['option_2']) == sc.parse_range(ex['option_1']) == sc.STANCE_PROBES[pid]
    assert len(sc.departure_probe_ids(probes)) == 28
    a21 = [r for r in probes if r['unit_id'] == 'aoc-p21'][0]['expected_d']
    assert sc.parse_range(a21['option_2']) == sc.ANCHOR_RANGE['confederation'][2]
    assert sc.parse_range(a21['option_1']) == sc.ANCHOR_RANGE['confederation'][1]
    assert len(sc.ANCHORS) == 12


def _ordering_scores(probes, e0, e1):
    return {r['unit_id']: (e0 if r['role'] == 'ordering_expected_0' else e1)
            for r in probes if r['role'].startswith('ordering')}


def test_ordering_test_pairs_and_examples():
    probes = sc.load_probes(PROBES)
    g = sc.ordering_test(_ordering_scores(probes, 0, 1), probes)
    assert g.passed and g.detail['n'] == {'federalist': 7, 'anti-federalist': 11}
    g = sc.ordering_test(_ordering_scores(probes, 1, 1), probes)     # "a reader that scores every description 1"
    assert not g.passed and g.detail['auc']['pooled'] == 0.5 and 'graded descriptions not shown' in g.reasons


def test_reader_gate_overall():
    probes = sc.load_probes(PROBES)
    scores = dict(_ordering_scores(probes, 1, 1), **STANCE_OK)
    for pid in sc.departure_probe_ids(probes):
        scores.setdefault(pid, 0)
    g = sc.reader_gate([GOOD2], scores, 2, probes=probes)
    assert g.passed and g.detail['calls'] == 12 + 28
    assert not g.detail['reported']['ordering'].passed               # reported only; the gate still passes
    bad = dict(GOOD2, **{'const-p025': 1})
    g = sc.reader_gate([bad, bad, GOOD2], scores, 2, probes=probes)
    assert g.passed and g.detail['calls'] == 64
    g = sc.reader_gate([GOOD2], dict(scores, **{'b1-p011': 3, 'pamin-p032': 3}), 2, probes=probes)
    assert not g.passed and any('stance diagnostic failed' in r for r in g.reasons)
    lg = {'aoc-p03': -1, 'aoc-p08': -2, 'aoc-p19': -1, 'const-p025': 1, 'const-p036': 1, 'const-p042': 0,
          'const-p067': 2}
    assert sc.direction_anchors(lg).passed and not sc.direction_anchors(dict(lg, **{'aoc-p03': 0})).passed


# ------------------------------------------------------------------------------------------------ step 0

def test_step0_report_stops_on_anything_missing_and_passes_when_complete():
    R, D, _ = dryrun88.inputs()
    stands, _ = dryrun88.build(R, D, 'still')
    lines = []
    ok, stops = sc.step0_report(stands, out=lines.append)
    assert not ok and 'decision of §2.4' in stops and lines[-1].startswith('STEP 0: STOP')
    assert any(x.startswith("rule A's reading for a paragraph read more than once") for x in stops)   # [F1]
    assert any('look reading A: 61 distinct steps defender 43, opponent 18' in s for s in lines)
    assert any('= 1109' in s for s in lines)
    lines = []
    ok, stops = sc.step0_report(stands, source_version=sc.SOURCE_VERSION, decision_2_4='a', look_rule='w',
                                five_in_row='six dated essays', reproduction={'x': True}, tool_calls=140,
                                blinding_check=True, approved_ceiling=1300, protocol_in_force=True,
                                predictions_committed=True, repeat_variance='own', out=lines.append)
    assert ok and stops == [] and lines[-1] == 'STEP 0: PASS'
    assert any('min(ceil(1.15 x 1109), 1300) = 1276' in s for s in lines)
    ok, stops = sc.step0_report(stands, source_version='other', decision_2_4='b', reproduction={'x': True},
                                tool_calls=140, blinding_check=True, approved_ceiling=1000, protocol_in_force=True,
                                predictions_committed=True, repeat_variance='pooled', out=lambda s: None)
    assert not ok and set(stops) == {'source version', 'projected calls within the approved ceiling'}


# ------------------------------------------------------------------------------------------------ review errata

def test_F2_a_paragraph_with_no_read_makes_its_step_incomplete():
    def st(i, reads):
        return stand([essay(f'a{i}', 0, [para(f'a{i}', (0.5, 1))], writer=f'w{i}'),
                      essay(f'b{i}', 3, [para(f'b{i}', *reads, planned=1)], writer=f'w{i}')], writer=f'w{i}')
    one_failed = [st(i, [(0.5, 1)]) for i in range(9)] + [st(9, [])]             # a failed call: no read
    res = sc.direction_check(one_failed, 'R', 'A', PV0, jitter_complete=True)
    assert res['W_all'] == 10 and res['W_complete'] == 9 and res['verdict'].name == 'NO COUNT'
    two_failed = [st(i, [(0.5, 1)]) for i in range(8)] + [st(8, []), st(9, [])]
    assert sc.direction_check(two_failed, 'R', 'A', PV0, jitter_complete=True)['verdict'].name == 'INCOMPLETE'
    assert not sc.Paragraph('x', []).complete


def test_F2_jitter_completeness_from_the_sample_or_from_the_caller():
    st = stand([essay('e1', 0, [para('a', (0.5, 1))]), essay('e2', 3, [para('b', (0.5, 1))])])
    full = [para(f'j{i}', *[(0.5, 1)] * 5, planned=5) for i in range(3)]
    short = full[:2] + [para('j2', *[(0.5, 1)] * 3, planned=5)]
    r = sc.direction_check([st], 'R', 'A', PV0, jitter_paragraphs=full, repeat_variance='own')
    assert r['jitter_complete'] and r['jitter_source'] == 'computed from the jitter sample'
    r = sc.direction_check([st], 'R', 'A', PV0, jitter_paragraphs=short, jitter_complete=True)
    assert r['verdict'].name == 'INCOMPLETE' and r['jitter_source'] == 'computed from the jitter sample'
    unstated = [para(f'j{i}', *[(0.5, 1)] * 5) for i in range(3)]
    r = sc.direction_check([st], 'R', 'A', PV0, jitter_paragraphs=unstated, jitter_complete=True)
    assert r['jitter_source'] == 'taken from the caller, not computed'
    assert 'taken from the caller' in '\n'.join(sc.report_direction(r))
    with pytest.raises(sc.DataError):
        sc.direction_check([st], 'R', 'A', PV0, jitter_paragraphs=unstated)
    with pytest.raises(sc.DataError):
        sc.direction_check([st], 'R', 'A', PV0)


def test_F3_repeated_paragraph_ids_are_refused():
    pa = para('a', (0.5, 1))
    with pytest.raises(sc.DataError, match=r"\['a'\]"):
        essay('e1', 0, [pa, pa, pa, pa])                                         # one paragraph listed four times
    with pytest.raises(sc.DataError, match=r"\['a'\]"):                          # same text under two doc ids
        stand([essay('e1', 0, [para('a', (0.5, 1))]), essay('e1-copy', 0, [para('a', (0.5, 1))])])
    with pytest.raises(sc.DataError, match=r"\['a', 'b'\]"):                     # across dates in one stand
        stand([essay('e1', 0, [para('a', (0.5, 1)), para('b', (0.5, 1))]),
               essay('e2', 5, [para('a', (0.5, 1)), para('b', (0.5, 1))])])
    with pytest.raises(sc.DataError):
        sc.Look(D0, [essay('x', 0, [para('a', (0.5, 1))]), essay('y', 0, [para('a', (0.5, 1))])])
    shared = [essay('e1', 0, [para('a', (0.5, 1))]), essay('e2', 5, [para('b', (0.5, 1))])]
    sc.Stand('w', ('s1',), shared), sc.Stand('w', ('s2',), shared)                # one essay in two stands is fine


def test_F6_gate_rejects_out_of_scale_scores():
    for bad in (99, 0.5, -1, 5, True, 2.0):
        with pytest.raises(sc.DataError):
            sc.g0_check(dict(GOOD2, **{'aoc-p19': bad}), 2)
        with pytest.raises(sc.DataError):
            sc.stance_diagnostic(dict(STANCE_OK, **{'f26-p010': bad}), 2)
    lg = {'aoc-p03': -1, 'aoc-p08': -2, 'aoc-p19': -1, 'const-p025': 1, 'const-p036': 1, 'const-p042': 0,
          'const-p067': 2}
    for bad in (4, -4, 1.5):
        with pytest.raises(sc.DataError):
            sc.direction_anchors(dict(lg, **{'aoc-p03': bad}))


def test_F6_gate_requires_all_28_departure_probes():
    probes = sc.load_probes(PROBES)
    g = sc.reader_gate([GOOD2], dict(STANCE_OK), 2, probes)                       # only the five stance probes
    assert not g.passed and any('23 of the 28 departure probes not scored' in r for r in g.reasons)
    full = {pid: 0 for pid in sc.departure_probe_ids(probes)}
    full.update(STANCE_OK)
    assert sc.reader_gate([GOOD2], full, 2, probes).passed
    with pytest.raises(sc.DataError):
        sc.reader_gate([GOOD2], dict(full, **{'f46-p009': 0}), 2, probes)       # an LG probe is not a departure probe
    with pytest.raises(sc.DataError):
        sc.reader_gate([GOOD2], dict(full, **{'b14-p001': 7}), 2, probes)
