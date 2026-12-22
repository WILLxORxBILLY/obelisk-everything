"""tracker #95 (R2, the second-reader replicate, W-045): a copy of tracker #92's test_runner.py with the
smallest changes (the same 45 tests against this folder's modules; inputs from #92's folder and its mock/; a MOCK
Sonnet template (Haiku's with the model swapped) in each test's tmp_path stands in for the one the capture call will
write; the template test checks the real Sonnet path; the [F7] test points the verdict's INPUT at its tmp_path too).
DIFF.md shows every changed line; the text below is #92's except where DIFF.md shows a change.

tracker #92: tests of the runner, the gate, the reads and the verdict against the MOCK reader (mock_reader.py).
No test starts the Claude Code CLI or makes any model call: reader_call.SPAWN is replaced by the mock in every
test, and reader_call.CLAUDE points at a path that does not exist, so a slip would fail, not call.
Inputs for the end-to-end tests: mock/ (the draws step0.py --mock-draws made after the failed blinding check, NOT
FROZEN) plus the top-level gate_items.jsonl and provisions.jsonl; outputs go to pytest's tmp_path only.
Run: ~/.venvs/obelisk/bin/python -m pytest records/runs/20261028-direction-check-run/test_runner.py -q -p no:cacheprovider
tracker #92
"""
import builtins
import datetime
import json
import os
import shutil
import sys

import pytest

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
sys.dont_write_bytecode = True
import gate as G  # noqa: E402
import inputs as INP  # noqa: E402  (tracker #95)
import mock_reader as MR  # noqa: E402
import reader_call as rc  # noqa: E402
import reads as RD  # noqa: E402
import request_check as RQ  # noqa: E402  (tracker #95)
import runloop as RL  # noqa: E402
import verdict as V  # noqa: E402

SC = V.load_sc()
MOCK = os.path.join(INP.INPUT, 'mock')             # tracker #95: #92's mock draws, read only
REAL_SONNET = RQ.TEMPLATES['claude-sonnet-5-5']    # tracker #95: the path the capture call will write


@pytest.fixture(autouse=True)
def no_real_cli(tmp_path, monkeypatch):
    monkeypatch.setattr(rc, 'CLAUDE', '/nonexistent/claude-must-not-run')
    monkeypatch.setattr(rc, 'SPAWN', lambda *a, **k: (_ for _ in ()).throw(AssertionError('real SPAWN reached')))
    root = tmp_path / 'bodies'
    root.mkdir()
    monkeypatch.setattr(rc, 'BODY_ROOT', str(root))
    t = json.load(open(RQ.PREAMBLE, encoding='utf-8'))          # tracker #95: a MOCK Sonnet template, tmp only
    t['normalised']['model'] = 'claude-sonnet-5-5'
    t['normalised']['params'] = MR.mock_params(t['normalised'])   # tracker #95 (second pass): the recorded values
    t['what'] = 'MOCK for the tests: the Haiku template with only its model swapped'
    mock_tpl = tmp_path / 'mock-preamble-claude-sonnet-5-5.json'
    json.dump(t, open(mock_tpl, 'w'))
    monkeypatch.setitem(RQ.TEMPLATES, 'claude-sonnet-5-5', str(mock_tpl))
    yield


def use(monkeypatch, behaviour, delay=0.0):
    m = MR.Mock(behaviour, delay)
    monkeypatch.setattr(rc, 'SPAWN', m)
    return m


def cwd_of(tmp_path):
    d = tmp_path / 'cwd'
    d.mkdir(exist_ok=True)
    return os.path.realpath(str(d))


SP = rc.system_prompt(['Provision one.', 'Provision two.'])


# ------------------------------------------------------------------------------------------- the frozen prompt
def test_prompt_slot_joined_by_one_space_in_order():
    assert rc.PLACEHOLDER not in SP
    assert 'Provision one. Provision two.' in SP
    assert rc.frozen_template().count('\n') == 7


# ------------------------------------------------------------------------------------------- one call
def test_valid_call_is_a_read_with_every_condition(tmp_path, monkeypatch):
    use(monkeypatch, lambda u, s, n: MR.valid())
    rec = rc.one_call('x', 'a paragraph', SP, cwd_of(tmp_path))
    assert rec['outcome'] == 'read' and rec['conditions_ok'], rec['conditions']
    assert rec['request_check']['n_requests'] == 1 and rec['date_line'] == MR.DATE
    assert os.listdir(rc.BODY_ROOT) == []          # the per-call body folder (with the e-mail) is deleted


@pytest.mark.parametrize('fault,cond', [('tools', 'tools_empty'), ('version', 'claude_code_version'),
                                        ('api_key', 'subscription_not_key'), ('model', 'model_pinned_init'),
                                        ('mismatch', 'request_matches_preamble'),
                                        ('extra_block', 'request_matches_preamble'),
                                        ('prompt', 'request_matches_preamble')])
def test_each_broken_condition_is_broken_and_never_retried(tmp_path, monkeypatch, fault, cond):
    m = use(monkeypatch, lambda u, s, n: fault)
    log = rc.Log(str(tmp_path / 'log.jsonl'))
    rec, used = rc.read_with_retry('x', 'p', SP, cwd_of(tmp_path), log)
    assert rec['final'] == 'broken' and not rec['conditions'][cond] and used == 1 and m.n == 1


def test_invalid_json_one_retry_then_missing(tmp_path, monkeypatch):
    use(monkeypatch, lambda u, s, n: 'invalid')
    log = rc.Log(str(tmp_path / 'log.jsonl'))
    rec, used = rc.read_with_retry('x', 'p', SP, cwd_of(tmp_path), log)
    assert rec['final'] == 'missing' and used == 2


def test_invalid_then_valid_retry_is_a_read(tmp_path, monkeypatch):
    use(monkeypatch, lambda u, s, n: 'invalid' if n == 1 else MR.valid())
    rec, used = rc.read_with_retry('x', 'p', SP, cwd_of(tmp_path), rc.Log(str(tmp_path / 'l.jsonl')))
    assert rec['final'] == 'read' and rec['attempt'] == 2 and used == 2


def test_provider_error_is_not_broken_and_not_missing(tmp_path, monkeypatch):
    for fault in ('provider_error', 'no_body'):
        use(monkeypatch, lambda u, s, n: fault)
        rec, used = rc.read_with_retry('x', 'p', SP, cwd_of(tmp_path), rc.Log(str(tmp_path / 'l.jsonl')))
        assert rec['final'] == 'provider_error' and rec['conditions_ok'] and used == 1


# ------------------------------------------------------------------------------------------- a batch
def jobs(n):
    return [(f'i{k}', f'paragraph {k}', SP) for k in range(n)]


def test_at_most_four_in_flight(tmp_path, monkeypatch):
    m = use(monkeypatch, lambda u, s, n: MR.valid(), delay=0.03)
    res, calls, stop, _ = rc.run_batch(jobs(24), cwd_of(tmp_path), rc.Log(str(tmp_path / 'l.jsonl')), cap_calls=100)
    assert stop is None and calls == 24 and len(res) == 24
    assert m.max_live == 4


def test_call_cap_stops_dispatch_and_is_never_exceeded(tmp_path, monkeypatch):
    m = use(monkeypatch, lambda u, s, n: MR.valid(), delay=0.01)
    res, calls, stop, _ = rc.run_batch(jobs(20), cwd_of(tmp_path), rc.Log(str(tmp_path / 'l.jsonl')), cap_calls=10)
    assert stop[0] == 'cap' and calls <= 10 and m.n <= 10


def test_call_cap_counts_retries(tmp_path, monkeypatch):
    m = use(monkeypatch, lambda u, s, n: 'invalid')
    res, calls, stop, _ = rc.run_batch(jobs(20), cwd_of(tmp_path), rc.Log(str(tmp_path / 'l.jsonl')), cap_calls=9)
    assert stop[0] == 'cap' and m.n == calls <= 9


def test_broken_condition_stops_dispatch(tmp_path, monkeypatch):
    m = use(monkeypatch, lambda u, s, n: 'tools' if u == 'paragraph 5' else MR.valid(), delay=0.01)
    logp = str(tmp_path / 'l.jsonl')
    after = []
    monkeypatch.setattr(rc, 'ON_DISPATCH', lambda iid: after.append(
        any(r['final'] == 'broken' for r in RL.jl(logp))))
    res, calls, stop, _ = rc.run_batch(jobs(40), cwd_of(tmp_path), rc.Log(logp), cap_calls=100)
    assert stop[0] == 'broken' and 'tools_empty' in stop[1] and m.n < 40
    # in-flight calls finish; at most one dispatch can slip into the moment between the broken call writing its
    # log line and its result reaching the dispatcher; none after that
    assert sum(after) <= 1


def test_time_cap_stops_before_dispatch(tmp_path, monkeypatch):
    m = use(monkeypatch, lambda u, s, n: MR.valid())
    res, calls, stop, _ = rc.run_batch(jobs(5), cwd_of(tmp_path), rc.Log(str(tmp_path / 'l.jsonl')), cap_calls=100,
                                       time_cap_s=10, elapsed_so_far=11)
    assert stop[0] == 'time' and m.n == 0


# ------------------------------------------------------------------------------------------- a step, with resume
class Clock:
    def __init__(self):
        self.t = 1_000_000.0

    def now(self):
        return self.t

    def sleep(self, s):
        self.t += s


def test_provider_error_waits_then_resumes_the_same_step(tmp_path, monkeypatch):
    ck = Clock()
    use(monkeypatch, lambda u, s, n: 'provider_error' if 3 <= n <= 6 else MR.valid())
    out = str(tmp_path)
    st = RL.run_step('3', jobs(12), out, 'reads_log.jsonl', 100, cwd_of(tmp_path), sleep=ck.sleep, now=ck.now,
                     wait_s=60)
    assert st == 'done'
    kinds = [s['kind'] for s in RL.jl(os.path.join(out, 'stops.jsonl'))]
    assert kinds[0] == 'error_state' and 'error_state_ended' in kinds and not RL.final_stops(out)
    finals = {r['item'] for r in RL.jl(os.path.join(out, 'reads_log.jsonl')) if r.get('final') == 'read'}
    assert finals == {f'i{k}' for k in range(12)}
    assert not os.path.exists(os.path.join(out, 'outage.json'))


def test_error_state_over_ten_minutes_pauses_the_clock(tmp_path, monkeypatch):
    ck = Clock()
    use(monkeypatch, lambda u, s, n: 'provider_error' if n <= 15 else MR.valid())
    out = str(tmp_path)
    st = RL.run_step('3', jobs(2), out, 'reads_log.jsonl', 100, cwd_of(tmp_path), sleep=ck.sleep, now=ck.now,
                     wait_s=60, max_session_wait_s=10_000, in_flight=1)
    assert st == 'done'
    waits = [r for r in RL.jl(os.path.join(out, 'clock.jsonl')) if r['what'].startswith('wait')]
    assert sum(r['counted_s'] for r in waits) <= RL.ERROR_GRACE_S < sum(r['seconds'] for r in waits)


def test_outage_unresolved_in_seven_days_is_a_final_stop(tmp_path, monkeypatch):
    ck = Clock()
    use(monkeypatch, lambda u, s, n: 'provider_error')
    out = str(tmp_path)
    json.dump({'began': ck.t - 8 * 24 * 3600, 'began_utc': 'then', 'reason': 'r'}, open(tmp_path / 'outage.json', 'w'))
    st = RL.run_step('3', jobs(3), out, 'reads_log.jsonl', 100, cwd_of(tmp_path), sleep=ck.sleep, now=ck.now)
    assert st == 'outage_unresolved' and RL.final_stops(out)[0]['kind'] == 'outage_unresolved'


def test_pause_then_rerun_reads_only_the_remaining_items(tmp_path, monkeypatch):
    ck = Clock()
    out = str(tmp_path)
    use(monkeypatch, lambda u, s, n: 'provider_error' if u == 'paragraph 3' else MR.valid())
    st = RL.run_step('3', jobs(6), out, 'reads_log.jsonl', 100, cwd_of(tmp_path), sleep=ck.sleep, now=ck.now,
                     max_session_wait_s=0, in_flight=1)
    assert st == 'paused'
    m = use(monkeypatch, lambda u, s, n: MR.valid())
    st = RL.run_step('3', jobs(6), out, 'reads_log.jsonl', 100, cwd_of(tmp_path), sleep=ck.sleep, now=ck.now,
                     in_flight=1)
    assert st == 'done' and set(m.started) <= {f'paragraph {k}' for k in range(3, 6)} and 'paragraph 3' in m.started


def test_resume_after_invalid_then_provider_error_starts_at_the_retry(tmp_path):
    p = tmp_path / 'l.jsonl'
    RL.append(str(p), {'item': 'i0', 'attempt': 1, 'outcome': 'invalid', 'final': None})
    RL.append(str(p), {'item': 'i0', 'attempt': 2, 'outcome': 'provider_error', 'final': 'provider_error'})
    assert RL.pending(jobs(1), str(p)) == [('i0', 'paragraph 0', SP, 2)]


def test_a_final_stop_blocks_any_later_dispatch(tmp_path, monkeypatch):
    m = use(monkeypatch, lambda u, s, n: MR.valid())
    RL.append(str(tmp_path / 'stops.jsonl'), {'step': '2', 'kind': 'cap', 'reason': 'r'})
    st = RL.run_step('3', jobs(3), str(tmp_path), 'reads_log.jsonl', 100, cwd_of(tmp_path))
    assert st.startswith('stopped earlier') and m.n == 0


# ------------------------------------------------------------------------------------------- the guard
def test_scripts_refuse_without_the_word_and_a_passed_step0(tmp_path, monkeypatch, capsys):
    assert G.main([]) == 2 and RD.main([]) == 2                    # no --word: no call, whatever step 0 says
    stopped = tmp_path / 'step0_report.txt'
    stopped.write_text('...\nSTEP 0 (this run): STOP\n')
    why = RL.guard(None, [os.path.join(INP.INPUT, 'gate_items.jsonl'), str(tmp_path / 'not-in-git.json')], str(stopped))
    assert any('--word' in w for w in why) and any('step 0 has not passed' in w for w in why)
    assert any('not-in-git.json is not committed' in w for w in why)
    assert not any('gate_items.jsonl' in w for w in why)                         # committed at 8b2584c


# ------------------------------------------------------------------------------------------- end to end on mock/
@pytest.fixture
def inp(tmp_path):
    d = tmp_path / 'inp'
    d.mkdir()
    for f in os.listdir(MOCK):
        shutil.copy(os.path.join(MOCK, f), d / f)
    for f in ('gate_items.jsonl', 'provisions.jsonl', 'paragraphs.jsonl'):
        shutil.copy(os.path.join(INP.INPUT, f), d / f)   # tracker #95
    return str(d)


def gate_behaviour(inp, bad_anchor=None):
    items = {g['shown']: g for g in G.body(os.path.join(inp, 'gate_items.jsonl'))}

    def f(u, s, n):
        g = items.get(u)
        if g is None:
            return MR.valid()
        lo, hi = SC.parse_range(g['expected_option_2'])
        d = lo if lo is not None else hi
        if g['unit_id'] == bad_anchor:
            d = 4 if d == 0 else 0
        lg = -2 if g['unit_id'] in SC.LG_LOW else (2 if g['unit_id'] in SC.LG_HIGH else 0)
        return MR.valid(departure=d, lg=lg)
    return f


def test_gate_end_to_end_passes_on_in_range_scores(tmp_path, inp, monkeypatch):
    use(monkeypatch, gate_behaviour(inp))
    out = str(tmp_path / 'out')
    os.mkdir(out)
    res = G.run_gate(inp, out, cwd_of(tmp_path), SC, require_committed=False)
    assert res['passed'] and res['version'] == 1 and res['calls_counted_by_module'] == 40
    assert len(RL.jl(os.path.join(out, 'gate_log.jsonl'))) == 40


def test_gate_first_call_is_alone_and_checked_before_any_other(tmp_path, inp, monkeypatch):
    m = use(monkeypatch, gate_behaviour(inp), delay=0.01)
    out = str(tmp_path / 'out')
    os.mkdir(out)
    logged_at_dispatch = []
    monkeypatch.setattr(rc, 'ON_DISPATCH',
                        lambda iid: logged_at_dispatch.append(len(RL.jl(os.path.join(out, 'gate_log.jsonl')))))
    res = G.run_gate(inp, out, cwd_of(tmp_path), SC, require_committed=False)
    assert res['passed'] and m.n == 40
    assert logged_at_dispatch[0] == 0 and logged_at_dispatch[1] == 1   # call 2 waits for call 1's logged check


def test_gate_template_mismatch_stops_after_one_call(tmp_path, inp, monkeypatch):
    m = use(monkeypatch, lambda u, s, n: 'mismatch', delay=0.01)
    out = str(tmp_path / 'out')
    os.mkdir(out)
    res = G.run_gate(inp, out, cwd_of(tmp_path), SC, require_committed=False)
    assert not res['passed'] and res['stopped'] == 'broken' and m.n == 1
    assert RL.final_stops(out)[0]['step'] == '1b'


def test_template_is_chosen_by_model_and_sonnet_has_none_yet(monkeypatch):
    assert RQ.load_template('claude-haiku-5-5')[0]['model'] == 'claude-haiku-5-5'
    monkeypatch.setitem(RQ.TEMPLATES, 'claude-sonnet-5-5', REAL_SONNET)   # tracker #95: the real path, not the mock
    if os.path.exists(REAL_SONNET):                                       # after the capture call
        assert RQ.load_template('claude-sonnet-5-5')[0]['model'] == 'claude-sonnet-5-5'
    else:
        with pytest.raises(FileNotFoundError):
            RQ.load_template('claude-sonnet-5-5')


def test_sonnet_capture_refuses_without_the_word(monkeypatch):
    import capture_sonnet_template as CS
    assert CS.main([]) == 2


def test_gate_g0_failure_stops_without_a_head_written_version(tmp_path, inp, monkeypatch):
    m = use(monkeypatch, gate_behaviour(inp, bad_anchor='aoc-p19'))
    out = str(tmp_path / 'out')
    os.mkdir(out)
    res = G.run_gate(inp, out, cwd_of(tmp_path), SC, require_committed=False)
    assert not res['passed'] and m.n == 12 and 'gate_prompt_v2.txt' in res['g0'][-1]


def test_gate_version_two_must_keep_the_locked_lines(tmp_path, inp, monkeypatch):
    v1 = rc.frozen_template()
    open(os.path.join(inp, 'gate_prompt_v2.txt'), 'w').write(v1.replace('HEIGHT', 'HEIGHT (changed)', 1))
    with pytest.raises(SystemExit, match='locked line'):
        G.prompt_version(2, inp, require_committed=False)
    open(os.path.join(inp, 'gate_prompt_v2.txt'), 'w').write(v1 + '\nA line the head added.')
    assert G.prompt_version(2, inp, require_committed=False).endswith('A line the head added.')


def test_gate_refuses_a_text_that_differs_from_gate_items(tmp_path, inp, monkeypatch):
    use(monkeypatch, gate_behaviour(inp))
    rows = [json.loads(l) for l in open(os.path.join(inp, 'blinded.jsonl'))]
    first = json.load(open(os.path.join(inp, 'plan_gate.json')))['anchors'][0]
    for r in rows:
        if r.get('oid') == first:
            r['shown'] += ' tampered'
    open(os.path.join(inp, 'blinded.jsonl'), 'w').write(''.join(json.dumps(r) + '\n' for r in rows))
    with pytest.raises(SystemExit, match='does not match gate_items'):
        G.run_gate(inp, str(tmp_path), cwd_of(tmp_path), SC, require_committed=False)


def reads_behaviour():
    import random
    rng = random.Random(92)
    return lambda u, s, n: MR.valid(height=rng.randint(3, 7), departure=rng.randint(0, 2))


def test_reads_end_to_end_order_counts_and_no_key_opened(tmp_path, inp, monkeypatch):
    m = use(monkeypatch, reads_behaviour())
    opened = []
    real_open = builtins.open

    def spy(p, *a, **k):
        opened.append(os.path.basename(str(p)))
        return real_open(p, *a, **k)
    monkeypatch.setattr(builtins, 'open', spy)
    dispatched = []
    monkeypatch.setattr(rc, 'ON_DISPATCH', dispatched.append)
    out = str(tmp_path / 'out')
    os.mkdir(out)
    st = RD.run_reads(inp, out, cwd_of(tmp_path), rc.frozen_template())
    monkeypatch.setattr(builtins, 'open', real_open)
    assert st == {'step2': 'done', 'step3': 'done'}
    plan = json.load(open(os.path.join(inp, 'plan_reads.json')))
    shown = {b['oid']: b['shown'] for b in G.body(os.path.join(inp, 'blinded.jsonl'))}
    assert m.n == 250 + len(plan['single_order']) == 872
    planned = [shown[o] for o in plan['jitter_order']] * 5 + [shown[o] for o in plan['single_order']]
    assert sorted(m.started[:250]) == sorted(planned[:250]) and sorted(m.started[250:]) == sorted(planned[250:])
    want = [f'{o}#r{r}' for r in range(1, 6) for o in plan['jitter_order']] + plan['single_order']
    assert dispatched == want                         # the frozen order: jitter round by round, then the singles
    assert not {'key.jsonl', 'gate_key.jsonl', 'stands.json'} & set(opened)


def test_verdict_end_to_end_on_mock_reads(tmp_path, inp, monkeypatch):
    use(monkeypatch, reads_behaviour())
    out = str(tmp_path / 'out')
    os.mkdir(out)
    RD.run_reads(inp, out, cwd_of(tmp_path), rc.frozen_template())
    reads = {}
    for x in RL.jl(os.path.join(out, 'reads_log.jsonl')):
        if x.get('final') == 'read':
            reads.setdefault(x['item'].split('#')[0], []).append(x['parsed'])
    sj = json.load(open(os.path.join(inp, 'stands.json')))
    raw = {p['unit_id']: p['raw'] for p in RL.jl(os.path.join(inp, 'paragraphs.jsonl'))}
    stands, jitter, subset = V.build(SC, sj, reads, raw)
    assert len(jitter) == 50 and all(len(p.reads) == 5 for p in jitter)
    res = V.compute(SC, [], stands, jitter, subset)
    assert res['verdict'] in ('WITH', 'AGAINST', 'UNDECIDED', 'NO COUNT')
    gov = [l for l in res['lines'] if 'governing' in l.lower()]
    assert gov[0].startswith('GOVERNING: error rule B') and sum('governing)' in l for l in res['lines']) == 1
    n_verdict_lines = 1 + len([l for l in res['lines'] if l.startswith('beside, never governing')])
    assert sum(1 for l in res['lines'] if l.strip().startswith(('Error rule:', '(side', '(without'))) >= n_verdict_lines
    assert not any('place' in l and 'look' in l and 'mean' in l for l in res['lines'])


def test_option_e_trimming_gives_57_steps_and_agrees_with_step0(inp):
    sj = json.load(open(os.path.join(inp, 'stands.json')))
    stands, _, _ = V.build(SC, sj, {})
    keys = set()
    for st in [V.option_e(SC, s) for s in stands]:
        for a, b in SC.reading_windows(SC.looks_of(st), 'A'):
            keys.add((st.writer.lower(), a.key, b.key))
    assert len(keys) == 57


# ------------------------------------------------------------------------------------------- INCOMPLETE (review91 finding 6)
def twenty_stands(missing_one=True):
    d0 = datetime.date(1788, 1, 1)
    sts = []
    for i in range(20):
        a = [SC.Paragraph(f'a{i}{k}', [(0.8, 3.0)], planned_reads=1) for k in range(3)]
        b = [SC.Paragraph(f'b{i}{k}', [] if (missing_one and i == 19 and k == 0) else [(0.2, 0.0)], planned_reads=1)
             for k in range(3)]
        sts.append(SC.Stand(f'w{i}', ('s',), [SC.Essay(f'e{i}a', d0, f'w{i}', 'defender', a),
                                              SC.Essay(f'e{i}b', d0 + datetime.timedelta(days=5), f'w{i}', 'defender', b)]))
    jit = [SC.Paragraph(f'j{k}', [(0.5, 1.0), (0.5, 1.0), (0.6, 1.0), (0.5, 2.0), (0.5, 1.0)], planned_reads=5)
           for k in range(4)]
    return sts, jit


def test_cap_stop_with_19_of_20_complete_prints_incomplete_without_calling_the_module(monkeypatch):
    sts, jit = twenty_stands()
    real = SC.direction_check(sts, V.READER, rule='B', reading='A', jitter_paragraphs=jit)
    assert real['W_complete'] == 19 and real['W_all'] == 20 and real['verdict'].name == 'WITH'   # the module alone
    stops = [{'step': '3', 'kind': 'cap', 'reason': 'call cap: 1076 used, next item needs up to 2, cap 1077'}]
    calls = []
    monkeypatch.setattr(SC, 'direction_check', lambda *a, **k: calls.append(1))
    res = V.compute(SC, stops, sts, jit)
    assert res['verdict'] == 'INCOMPLETE' and 'INCOMPLETE' in res['lines'][0] and calls == []


def test_same_reads_without_a_stop_give_the_modules_verdict():
    sts, jit = twenty_stands()
    res = V.compute(SC, [{'step': '3', 'kind': 'error_state_ended'}], sts, jit)
    real = SC.direction_check(sts, V.READER, rule='B', reading='A', jitter_paragraphs=jit)
    assert res['verdict'] == real['verdict'].name == 'WITH'


@pytest.mark.parametrize('kind', ['broken', 'time', 'outage_unresolved'])
def test_every_final_stop_kind_at_steps_2_3_gives_incomplete(kind):
    sts, jit = twenty_stands(missing_one=False)
    for step in ('2', '3'):
        assert V.compute(SC, [{'step': step, 'kind': kind}], sts, jit)['verdict'] == 'INCOMPLETE'


# ------------------------------------------------------------------------------------------- blinding and condition 3
def test_quote_share_is_taken_on_the_tool_text():
    import blind as B
    raw = 'He wrote “one two three four” and then five six seven eight.'
    assert abs(B.quote_share(raw) - 4 / 12) < 1e-9                       # curly double quotes count (B9)
    assert abs(B.quote_share('a "b c["] d') - 2 / 4) < 1e-9              # the editorial ["] closes a quotation
    assert B.quote_share('a b " c d') == 0.0                             # an unpaired quote counts nothing
    t0, q0, _ = B.blind('Word — word: word.', fix=False)
    t1, q1, _ = B.blind('Word — word: word.', fix=True)
    assert '—' in t0 and ':' in t0 and '—' not in t1 and ':' not in t1 and q0 == q1


def test_keyword_rule_needs_a_strict_maximum():
    assert V.keyword_topic('The militia and the army and the tax.') == 'T2'
    assert V.keyword_topic('The militia and the tax.') is None
    assert V.keyword_topic('Nothing here.') is None


def test_side_auc_sentence_beside_every_cost_sentence_and_the_against_line():
    fg = json.load(open(os.path.join(INP.INPUT, 'format_gate.json')))
    sts, jit = twenty_stands()
    res = V.compute(SC, [], sts, jit, fg=fg)
    n_power = sum(1 for l in res['lines'] if V.POWER in l)
    n_side = sum(1 for l in res['lines'] if 'Blinding: the reader protocol' in l)
    assert n_power >= 4 and n_side == n_power
    # an AGAINST table: every stand rises
    d0 = datetime.date(1788, 1, 1)
    up = []
    for i in range(20):
        a = [SC.Paragraph(f'a{i}{k}', [(0.2, 0.0)], planned_reads=1) for k in range(3)]
        b = [SC.Paragraph(f'b{i}{k}', [(0.8, 3.0)], planned_reads=1) for k in range(3)]
        up.append(SC.Stand(f'w{i}', ('s',), [SC.Essay(f'e{i}a', d0, f'w{i}', 'defender', a),
                                             SC.Essay(f'e{i}b', d0 + datetime.timedelta(days=5), f'w{i}', 'defender', b)]))
    res = V.compute(SC, [], up, jit, fg=fg)
    assert res['verdict'] == 'AGAINST' and any('measured part of "a fixed per-essay offset"' in l for l in res['lines'])


# ------------------------------------------------------------------------------------------- [F7] (review92)
def test_F7_an_extra_or_unplanned_read_stops_the_verdict(tmp_path, monkeypatch, capsys):
    plan = {'jitter_rounds': 1, 'jitter_order': ['x0001'], 'single_order': ['x0002', 'x0003']}
    good = [{'item': i, 'final': 'read', 'parsed': MR.valid(), 'command': ['--model', 'claude-sonnet-5-5']}   # #95
            for i in ('x0001#r1', 'x0002', 'x0003')]
    planned = ['x0001#r1', 'x0002', 'x0003']
    assert V.log_check(planned, good) == []
    extra = good + [{'item': 'x0002', 'final': 'read', 'parsed': MR.valid(height=9, departure=4),
                     'command': ['--model', 'claude-sonnet-5-5']}]                     # tracker #95
    assert any('more than one final record' in w for w in V.log_check(planned, extra))
    stray = good + [{'item': 'x9999', 'final': 'read', 'parsed': MR.valid()}]
    assert any('not in the plan' in w for w in V.log_check(planned, stray))
    # the whole script: it refuses before loading the module or joining the key
    json.dump(plan, open(tmp_path / 'plan_reads.json', 'w'))
    with open(tmp_path / 'reads_log.jsonl', 'w') as f:
        for r in extra:
            f.write(json.dumps(r) + '\n')
    monkeypatch.setattr(V, 'HERE', str(tmp_path))
    monkeypatch.setattr(V, 'INPUT', str(tmp_path))   # tracker #95
    monkeypatch.setattr(V, 'load_sc', lambda: (_ for _ in ()).throw(AssertionError('verdict computed')))
    assert V.main([]) == 2 and 'does not match the plan' in capsys.readouterr().out   # tracker #95: past the F4 check
    assert not (tmp_path / 'verdict_report.txt').exists()


def test_F7_the_real_reads_log_matches_the_plan():
    plan = json.load(open(os.path.join(INP.INPUT, 'plan_reads.json')))   # tracker #95: R2's log (empty before the run)
    planned = [f'{o}#r{k}' for k in range(1, plan['jitter_rounds'] + 1) for o in plan['jitter_order']] + plan['single_order']
    assert V.log_check(planned, RL.jl(os.path.join(HERE, 'reads_log.jsonl'))) == []
