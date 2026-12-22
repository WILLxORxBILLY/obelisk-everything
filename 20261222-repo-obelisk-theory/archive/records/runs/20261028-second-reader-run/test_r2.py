"""tracker #95: tests of what the second-reader replicate adds to #92's scripts, built to Amendment v3.0 as reviewed
(v3.2, commit c38147a), its required tests T1-T11 (A3.10) named in each test's name, plus: the pins, the Sonnet
template's selection, the parameter values, the R1 prompt-hash check, the gate's hold, the time projection, the
identity check of verdict.py, and a whole mock run (capture, gate, reads, verdict, compare) in a copy of this folder
under an audit hook, checking that no script writes outside its folder (except the reader's empty folders and body
folders under /private/tmp/obelisk95-*), starts no `claude` process and never opens key.jsonl.
No test starts the Claude Code CLI or makes any model call: reader_call.SPAWN is the mock (mock_reader.py) or a trap,
and reader_call.CLAUDE points at a path that does not exist.
Run: ~/.venvs/obelisk/bin/python -m pytest records/runs/20261028-second-reader-run/test_r2.py -q -p no:cacheprovider
tracker #95

tracker #96 (Amendment v4.0, A4.7): T1 for the v4.0 guard on a made-up repository (v3.0 frozen above it, no key-move
exception, the head's constants refused until set), T2 for CALLS_SPENT 2 and the stopped-run logs, T12 the settings
string, T13 the masked diff, T14 the capture's usage, T15 the restart through the mock pipeline under the audit hook.
"""
import ast
import datetime
import hashlib
import importlib.util
import json
import os
import random
import re
import shutil
import subprocess
import sys

import pytest

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
sys.dont_write_bytecode = True
import capture_sonnet_template as CS  # noqa: E402
import compare as C  # noqa: E402
import gate as G  # noqa: E402
import inforce as INF  # noqa: E402
import inputs as INP  # noqa: E402
import mock_reader as MR  # noqa: E402
import reader_call as rc  # noqa: E402
import reads as RD  # noqa: E402
import request_check as RQ  # noqa: E402
import runloop as RL  # noqa: E402
import verdict as V  # noqa: E402

SC = V.load_sc()
MOCK = os.path.join(INP.INPUT, 'mock')
SONNET, HAIKU = 'claude-sonnet-5-5', 'claude-haiku-5-5'
SP = rc.system_prompt(['Provision one.'])
GIT_ID = ['-c', 'user.name=t95', '-c', 'user.email=t95@example.invalid', '-c', 'commit.gpgsign=false']


@pytest.fixture(autouse=True)
def no_real_cli(tmp_path, monkeypatch):
    monkeypatch.setattr(rc, 'CLAUDE', '/nonexistent/claude-must-not-run')
    monkeypatch.setattr(rc, 'SPAWN', lambda *a, **k: (_ for _ in ()).throw(AssertionError('real SPAWN reached')))
    root = tmp_path / 'bodies'
    root.mkdir()
    monkeypatch.setattr(rc, 'BODY_ROOT', str(root))
    monkeypatch.setattr(MR, 'COST', 0.0)
    yield


def mock_sonnet_template(tmp_path, monkeypatch):
    t = json.load(open(RQ.PREAMBLE, encoding='utf-8'))
    t['normalised']['model'] = SONNET
    t['normalised']['params'] = MR.mock_params(t['normalised'])
    p = tmp_path / 'mock-preamble-claude-sonnet-5-5.json'
    json.dump(t, open(p, 'w'))
    monkeypatch.setitem(RQ.TEMPLATES, SONNET, str(p))
    return str(p)


def cwd_of(tmp_path):
    d = tmp_path / 'cwd'
    d.mkdir(exist_ok=True)
    return os.path.realpath(str(d))


def use(monkeypatch, behaviour):
    m = MR.Mock(behaviour)
    monkeypatch.setattr(rc, 'SPAWN', m)
    return m


def gate_behaviour(bad_anchor_until_v=None):
    """In-range gate scores; with bad_anchor_until_v=n, one anchor out of range under every version below n."""
    items = {g['shown']: g for g in G.body(os.path.join(INP.INPUT, 'gate_items.jsonl'))}

    def f(u, s, n):
        g = items.get(u)
        if g is None:
            return MR.valid()
        lo, hi = SC.parse_range(g['expected_option_2'])
        d = lo if lo is not None else hi
        if bad_anchor_until_v and g['unit_id'] == 'aoc-p19' and 'VERSION-2-LINE' not in s:
            d = 4 if d == 0 else 0
        lg = -2 if g['unit_id'] in SC.LG_LOW else (2 if g['unit_id'] in SC.LG_HIGH else 0)
        return MR.valid(departure=d, lg=lg)
    return f


# ------------------------------------------------------------------------------------------- T2 and the pins
def test_T2_ceiling_and_cap_follow_the_capture_log(tmp_path):
    assert rc.MODEL == SONNET and rc.TRACKER == '#95' and rc.CC_VERSION == '2.1.311' and RL.CEILING == 1078
    proj = json.load(open(os.path.join(INP.INPUT, 'projection.json')))['projected']
    cap = lambda out: min(-(-115 * proj // 100), RL.CEILING - RL.calls_spent(out))  # noqa: E731  (gate/reads' formula)
    out = str(tmp_path)
    RL.append(os.path.join(out, 'capture_sonnet_calls.jsonl'), {'item': 'capture:sonnet-template'})
    assert RL.calls_spent(out) == 1 and cap(out) == 1077 and RL.calls_spent(out) + cap(out) == 1078
    RL.append(os.path.join(out, 'capture_sonnet_calls.jsonl'), {'item': 'capture:sonnet-template'})   # a recapture
    assert RL.calls_spent(out) == 2 and cap(out) == 1076
    src = open(os.path.join(HERE, 'gate.py')).read() + open(os.path.join(HERE, 'reads.py')).read()
    assert src.count('RL.CEILING - RL.calls_spent(out)') == 2 and RL.TIME_CAP_S == 3 * 3600


def test_every_pin_matches_head_and_only_the_pin_file_itself_waits_for_its_commit():
    assert INP.verify(require_committed_pins=False) == []
    assert all('hashes.json' in w for w in INP.verify())   # before the head commits this hashes.json
    pins = INP.load_pins()
    want = {os.path.relpath(os.path.join(INP.INPUT, f), INP.REPO) for f in (
        'blinded.jsonl', 'gate_items.jsonl', 'gate_key.jsonl', 'plan_gate.json', 'plan_reads.json', 'projection.json',
        'provisions.jsonl', 'paragraphs.jsonl', 'stands.json', 'step0_report.txt', 'format_gate.json', 'preamble.json',
        'blind.py', 'verify.py', 'verify_calls.jsonl', 'reads_log.jsonl', 'gate_log.jsonl', 'verdict_report.txt',
        'reader_call.py', 'request_check.py', 'runloop.py', 'gate.py', 'reads.py', 'verdict.py',
        'capture_sonnet_template.py', 'mock_reader.py', 'test_runner.py')}
    want |= {'records/runs/20261028-first-real-check/predictions96.md'} | {   # tracker #96
        os.path.relpath(os.path.join(HERE, f), INP.REPO) for f in ('capture_sonnet_calls.jsonl',
                                                                   'gate_log-run1-stopped.jsonl', 'stops-run1-stopped.jsonl')}
    assert want <= set(pins['files'])
    assert set(pins['r2_scripts']) == set(INP.r2_scripts())          # every R2 script pinned by full sha256 (F9)
    for rel, pin in pins['files'].items():
        out = subprocess.run(['git', '-C', INP.REPO, 'hash-object', rel], capture_output=True, text=True).stdout.strip()
        assert out == pin['git_blob'], rel
    assert pins['files']['records/runs/20261028-direction-check-run/blind.py']['sha256'] == \
        'c9d685bb730723445eb9b49952cf16161179f616f7ec19b05d281231541ff4b2'               # A3.2 (a) v3.2
    assert pins['files']['records/runs/20261028-direction-check-run/reader_call.py']['sha256'] == \
        '5d024108ebd81ba08644f9dde1ea2a68d0c5215f1cdad82f145b1ce4767fc126'               # A3.2 (e) v3.2


def test_the_guards_pin_check_never_opens_the_key(monkeypatch):
    seen = []
    real_sha, real_blob = INP.sha256_file, INP.blob_id
    monkeypatch.setattr(INP, 'sha256_file', lambda p: seen.append(os.path.basename(p)) or real_sha(p))
    monkeypatch.setattr(INP, 'blob_id', lambda p: seen.append(os.path.basename(p)) or real_blob(p))
    assert INP.verify(require_committed_pins=False, open_key=False) == []
    keys = {os.path.basename(r) for r, p in INP.load_pins()['files'].items() if p.get('key')}
    assert keys == {'stands.json', 'key.jsonl'} and seen and not keys & set(seen)
    assert 'INP.verify(open_key=False)' in open(os.path.join(HERE, 'runloop.py')).read()


def test_a_changed_input_an_r2_script_change_and_an_absent_file_are_refused(tmp_path, monkeypatch):
    f = tmp_path / 'x.jsonl'
    f.write_text('{"a": 1}\n')
    pin = {'sha256': INP.sha256_file(str(f)), 'git_blob': INP.blob_id(str(f))}
    assert INP.check_file(str(f), pin, 'x.jsonl', use_git=False) == []
    f.write_text('{"a": 2}\n')
    why = INP.check_file(str(f), pin, 'x.jsonl', use_git=False)
    assert any('sha256 differs' in w for w in why) and any('blob id differs' in w for w in why)
    doc = INP.load_pins()
    doc['absent'] = [os.path.relpath(os.path.join(INP.INPUT, 'reads_log.jsonl'), INP.REPO)]
    first = sorted(doc['r2_scripts'])[0]
    doc['r2_scripts'][first] = {'sha256': '0' * 64}
    p = tmp_path / 'hashes.json'
    json.dump(doc, open(p, 'w'))
    why = INP.verify(False, str(p))
    assert any('was absent when the inputs were pinned' in w for w in why)
    assert any(first in w and 'differs from its pin' in w for w in why)


def test_92s_folder_is_clean_now():
    assert INP.input_clean() == []


# ------------------------------------------------------------------------------------------- T1 the in-force guard
# tracker #96: T1 (v4.0), A4.7: the guard of Amendment v4.0 on a made-up repository whose PROTOCOL.md holds v3.0 as it
# went in force (commit 'v3', standing for 8cef71a), then the v4.0 candidate (the reviewed state), then the head's
# one-line in-force commit.
V3_LINE = 'AMENDMENT v3.0 STATUS: IN FORCE (tracker #94)'
CAND4 = 'AMENDMENT v4.0 STATUS: NOT IN FORCE (tracker #96): a candidate for review'


def make_repo(tmp_path, first=None, extra_body='', with_pred=True, pred='p\n', pred96='q\n'):
    """A made-up repository: commit 'v3' (v3.0 in force), commit 'reviewed' (the v4.0 candidate after one empty line,
    as A4.5 item 7 has it), commit 'in force' (v4.0's first block line replaced by `first`, unless first is None)."""
    r = tmp_path / 'repo'
    (r / 'p').mkdir(parents=True)
    g = lambda *a: subprocess.run(['git', *GIT_ID, '-C', str(r), *a], capture_output=True, check=True)  # noqa: E731
    g('init', '-q')
    v3 = ('# Protocol\n\n## Amendment v2.0\n\nold\n\n## Amendment v3.0: the replicate\n\n'
          f'```text\n{V3_LINE}\nreplaces this first line\n```\n\nthe first run\'s rules\n')
    (r / 'p' / 'PROTOCOL.md').write_text(v3)
    if with_pred:
        (r / 'p' / 'pred.md').write_text(pred)
    g('add', '-A')
    g('commit', '-q', '-m', 'v3')
    v3c = g('rev-parse', 'HEAD').stdout.decode().strip()
    v3sha = hashlib.sha256(b'\n'.join(INF.section(v3.encode(), INF.V3_HEADING))).hexdigest()
    text = lambda line, body='', top=v3: (top + '\n## Amendment v4.0: the line restored\n\n'  # noqa: E731
                                          f'```text\n{line}\nreplaces this first line\n```\n\nbody\n{body}')
    (r / 'p' / 'PROTOCOL.md').write_text(text(CAND4))
    if with_pred:
        (r / 'p' / 'pred96.md').write_text(pred96)
    g('add', '-A')
    g('commit', '-q', '-m', 'reviewed')
    rev = g('rev-parse', 'HEAD').stdout.decode().strip()
    rev_sha = INF.section_sha(rev, str(r), 'p/PROTOCOL.md')
    word = rev
    if first is not None:
        (r / 'p' / 'PROTOCOL.md').write_text(text(first, extra_body))
        g('commit', '-q', '-am', 'in force')
        word = g('rev-parse', 'HEAD').stdout.decode().strip()
    kw = dict(repo=str(r), protocol='p/PROTOCOL.md', predictions='p/pred.md',
              pred_sha=hashlib.sha256(pred.encode()).hexdigest(), reviewed=rev, reviewed_sha=rev_sha,
              predictions96='p/pred96.md', pred96_sha=hashlib.sha256(pred96.encode()).hexdigest(), v3_commit=v3c,
              v3_sha=v3sha)
    return r, g, word, rev, kw, text


def test_T1_the_exact_line_first_in_the_block_with_predictions_is_accepted(tmp_path):
    r, g, word, rev, kw, _ = make_repo(tmp_path, first=INF.IN_FORCE_LINE)
    assert INF.word_reasons(word, **kw) == []                        # after the head's one-line commit: accepted
    assert INF.IN_FORCE_LINE == 'AMENDMENT v4.0 STATUS: IN FORCE (tracker #96)' and INF.HEADING == '## Amendment v4.0'


def test_T1_no_word_and_a_commit_outside_heads_history_are_refused(tmp_path):
    r, g, word, rev, kw, _ = make_repo(tmp_path, first=INF.IN_FORCE_LINE)
    assert INF.word_reasons(None, **kw) == ['no --word <commit>']
    tree = g('rev-parse', word + '^{tree}').stdout.decode().strip()
    stray = g('commit-tree', tree, '-p', rev, '-m', 'stray').stdout.decode().strip()   # in no branch
    assert any("not in HEAD's history" in w for w in INF.word_reasons(stray, **kw))


def test_T1_the_not_in_force_line_which_contains_IN_FORCE_is_refused(tmp_path):
    r, g, word, rev, kw, _ = make_repo(tmp_path)              # word = the v4.0 candidate itself
    why = INF.word_reasons(word, **kw)
    assert any('Amendment v4.0 is not in force' in w for w in why) and 'IN FORCE' in CAND4


def test_T1_a_v3_only_word_is_refused(tmp_path):
    r, g, word, rev, kw, _ = make_repo(tmp_path, first=INF.IN_FORCE_LINE)
    assert any('no section "## Amendment v4.0"' in w for w in INF.word_reasons(kw['v3_commit'], **kw))
    for w in ('8cef71a', '6056d7b'):                          # the real v3.0 words (A4.7 T1)
        assert any('no section "## Amendment v4.0"' in x for x in INF.word_reasons(w))


def test_T1_the_exact_line_elsewhere_but_not_first_is_refused(tmp_path):
    r, g, word, rev, kw, _ = make_repo(tmp_path, first=CAND4, extra_body=INF.IN_FORCE_LINE + '\n')
    why = INF.word_reasons(word, **kw)
    assert any('is not in force' in w for w in why)


def test_T1_no_predictions_or_other_predictions_are_refused(tmp_path):
    _, _, word, _, kw, _ = make_repo(tmp_path, first=INF.IN_FORCE_LINE, with_pred=False)
    why = INF.word_reasons(word, **kw)
    assert any('pred.md does not exist' in w for w in why) and any('pred96.md does not exist' in w for w in why)
    shutil.rmtree(tmp_path / 'repo')
    _, _, word, _, kw, _ = make_repo(tmp_path, first=INF.IN_FORCE_LINE)
    assert any('pred.md at' in w and 'another sha256' in w for w in INF.word_reasons(word, **dict(kw, pred_sha='0' * 64)))
    assert any('pred96.md at' in w and 'another sha256' in w
               for w in INF.word_reasons(word, **dict(kw, pred96_sha='0' * 64)))


def test_T1_heads_section_edited_after_the_word_is_refused(tmp_path):
    r, g, word, rev, kw, text = make_repo(tmp_path, first=INF.IN_FORCE_LINE)
    (r / 'p' / 'PROTOCOL.md').write_text(text(INF.IN_FORCE_LINE, 'an edit after the word\n'))
    g('commit', '-q', '-am', 'edit')
    assert any("HEAD's Amendment v4.0 section differs" in w for w in INF.word_reasons(word, **kw))


def test_T1_the_v3_text_above_edited_is_refused(tmp_path):
    """A4.5 item 7: the v3.0 text up to the v4.0 heading stays byte for byte the in-force v3.0 section."""
    r, g, word, rev, kw, text = make_repo(tmp_path, first=INF.IN_FORCE_LINE)
    top = (r / 'p' / 'PROTOCOL.md').read_text().split('\n## Amendment v4.0')[0] + '\n'
    edited = top.replace("the first run's rules", "the first run's rules, amended")
    v4 = (r / 'p' / 'PROTOCOL.md').read_text()[len(top):]
    (r / 'p' / 'PROTOCOL.md').write_text(edited + v4)
    g('commit', '-q', '-am', 'v3.0 edited')
    w2 = g('rev-parse', 'HEAD').stdout.decode().strip()
    assert any('Amendment v3.0 text at HEAD is not byte for byte' in w for w in INF.word_reasons(word, **kw))
    assert any('Amendment v3.0 text at ' + w2 in w for w in INF.word_reasons(w2, **kw))
    shutil.rmtree(tmp_path / 'repo')                          # one more empty line before v4.0: refused too
    r, g, word, rev, kw, text = make_repo(tmp_path, first=INF.IN_FORCE_LINE)
    raw = (r / 'p' / 'PROTOCOL.md').read_text()
    (r / 'p' / 'PROTOCOL.md').write_text(raw.replace('\n## Amendment v4.0', '\n\n## Amendment v4.0'))
    g('commit', '-q', '-am', 'blank line')
    assert any('Amendment v3.0 text at HEAD' in w for w in INF.word_reasons(word, **kw))


def test_T1_the_real_v3_section_is_8cef71as_and_pinned():
    assert INF.section_sha(INF.V3_COMMIT, heading=INF.V3_HEADING) == INF.V3_SECTION_SHA
    assert len(INF.section(INF.show(INP.REPO, INF.V3_COMMIT, INF.PROTOCOL), INF.V3_HEADING)) == 627
    assert INF.v3_reasons(INP.REPO, INF.PROTOCOL, ('HEAD', INF.V3_COMMIT)) == []


def test_T1_an_in_force_commit_changing_more_than_the_first_line_is_refused(tmp_path):
    r, g, word, rev, kw, _ = make_repo(tmp_path, first=INF.IN_FORCE_LINE, extra_body='and a changed rule\n')
    why = INF.word_reasons(word, **kw)
    assert any('changed more of the Amendment v4.0 section' in w for w in why)
    assert any('differs from the reviewed state' in w for w in why)          # N1: against the pinned reviewed state


def test_T1_the_reviewed_state_is_pinned_not_merely_the_parent(tmp_path):
    r, g, word, rev, kw, _ = make_repo(tmp_path, first=INF.IN_FORCE_LINE)
    assert any('not the pinned one' in w for w in INF.word_reasons(word, **dict(kw, reviewed_sha='0' * 64)))
    if INF.REVIEWED_COMMIT and INF.REVIEWED_SECTION_SHA:                     # once the head has set the pin
        assert INF.section_sha(INF.REVIEWED_COMMIT) == INF.REVIEWED_SECTION_SHA


def test_T1_the_heads_constants_refuse_until_set(tmp_path):
    """tracker #96: REVIEWED_COMMIT, REVIEWED_SECTION_SHA and PREDICTIONS96_SHA are the head's; None refuses."""
    r, g, word, rev, kw, _ = make_repo(tmp_path, first=INF.IN_FORCE_LINE)
    for k, n in (('reviewed', 'REVIEWED_COMMIT'), ('reviewed_sha', 'REVIEWED_SECTION_SHA'),
                 ('pred96_sha', 'PREDICTIONS96_SHA')):
        assert any(f'inforce.{n} is not set' in w for w in INF.word_reasons(word, **dict(kw, **{k: None})))
    unset = [n for n in ('REVIEWED_COMMIT', 'REVIEWED_SECTION_SHA', 'PREDICTIONS96_SHA') if not getattr(INF, n)]
    why = INF.word_reasons('HEAD')                                           # the real module, as it stands
    assert all(any(f'inforce.{n} is not set' in w for w in why) for n in unset)
    if INF.PREDICTIONS96_SHA:
        assert hashlib.sha256(INF.show(INP.REPO, 'HEAD', INF.PREDICTIONS96)).hexdigest() == INF.PREDICTIONS96_SHA


def test_T1_scripts_frozen_at_the_in_force_commit_with_no_exception(tmp_path):
    """A4.5 item 6 as review96 finding 2 has it: no step (c) under v4.0, so request_check.py's key move (the one change
    v3.0 allowed) is refused like any other change after the in-force commit, and so is a changed hashes.json."""
    rq = open(os.path.join(HERE, 'request_check.py'), 'rb').read()
    v = "VALUE_KEYS = ('thinking', 'max_tokens', 'betas', 'context_management', 'stream', 'temperature', 'top_p', 'top_k')"
    p = "PRESENCE_ONLY = ('metadata', 'diagnostics', 'thread')"
    assert v.encode() in rq and p.encode() in rq
    moved = rq.replace(v.encode(), v.replace("'betas', ", '').encode()).replace(
        p.encode(), p.replace("'thread')", "'thread', 'betas')").encode())
    assert not hasattr(INF, 'allowed_change')                    # the exception is gone from the guard
    r, g, word, rev, kw, _ = make_repo(tmp_path, first=INF.IN_FORCE_LINE)   # through git, in a made-up repo
    (r / 'request_check.py').write_bytes(rq)
    (r / 'gate.py').write_text('x = 1\n')
    (r / 'hashes.json').write_text('{"pinned_at_commit": "a"}\n')
    g('add', '-A')
    g('commit', '-q', '--amend', '--no-edit')                    # the scripts are in the in-force commit
    inf = INF.inforce_commit(str(r), 'p/PROTOCOL.md')
    rels = ['request_check.py', 'gate.py', 'hashes.json']
    assert INF.scripts_reasons(inf, rels, repo=str(r), inforce=inf) == []
    for rel, new in (('request_check.py', moved), ('hashes.json', b'{"pinned_at_commit": "b"}\n'), ('gate.py', b'x = 2\n')):
        old = (r / rel).read_bytes()
        (r / rel).write_bytes(new)
        g('commit', '-q', '-am', f'a change to {rel}')
        w = g('rev-parse', 'HEAD').stdout.decode().strip()
        why = INF.scripts_reasons(w, rels, repo=str(r), inforce=inf)
        assert any(rel in x and 'differs from the in-force commit' in x for x in why), (rel, why)
        (r / rel).write_bytes(old)
        g('commit', '-q', '-am', f'{rel} back')


def test_a_reviewers_probe_in_the_folder_is_not_an_r2_script(tmp_path, monkeypatch):
    d = tmp_path / 'records' / 'runs' / 'f'
    d.mkdir(parents=True)
    for f in ('gate.py', 'review-probe-p1.py', 'review.md'):
        (d / f).write_text('')
    monkeypatch.setattr(INP, 'HERE', str(d))
    monkeypatch.setattr(INP, 'REPO', str(tmp_path))
    assert INP.r2_scripts() == ['records/runs/f/gate.py']           # review95 F2, the head's decision 2


def test_T1_an_r2_script_uncommitted_or_changed_after_the_word_is_refused(tmp_path):
    r, g, word, rev, kw, _ = make_repo(tmp_path, first=INF.IN_FORCE_LINE)
    (r / 's.py').write_text('x = 1\n')
    assert any('not committed at --word' in w for w in INF.scripts_reasons(word, ['s.py'], repo=str(r)))
    g('add', 's.py')
    g('commit', '-q', '-m', 'script')
    w2 = g('rev-parse', 'HEAD').stdout.decode().strip()
    assert INF.scripts_reasons(w2, ['s.py'], repo=str(r)) == []
    (r / 's.py').write_text('x = 2\n')
    assert any('differs from its blob' in w for w in INF.scripts_reasons(w2, ['s.py'], repo=str(r)))
    g('commit', '-q', '-am', 'changed')
    assert any('changed between' in w for w in INF.scripts_reasons(w2, ['s.py'], repo=str(r)))


def test_T1_the_real_guard_refuses_now_without_any_call(capsys):
    head = INP.git('rev-parse', 'HEAD').stdout.strip()
    for m in (CS.main, G.main, RD.main):
        assert m([]) == 2 and m(['--word', head]) == 2      # no word; the amendment is not in force at HEAD
    out = capsys.readouterr().out
    assert out.count('makes no call') == 6 and 'is not in force' in out


def stopped_run_in(d):
    """tracker #96: the stopped first run's two logs, byte for byte, in folder d."""
    for f in RL.STOPPED_PINS:
        shutil.copy(os.path.join(HERE, f), os.path.join(str(d), f))


def test_the_stage_checks(tmp_path, monkeypatch):
    log = tmp_path / 'capture_sonnet_calls.jsonl'
    tpl = tmp_path / 'preamble-claude-sonnet-5-5.json'
    monkeypatch.setattr(RL, 'CAPTURE_LOG', str(log))
    monkeypatch.setattr(RL, 'TEMPLATE', str(tpl))
    stopped_run_in(tmp_path)                                    # tracker #96: the gate and reads need them (A4.4)
    assert RL.stage_reasons(None, 'capture') == []
    assert any('no capture call wrote a template' in w for w in RL.stage_reasons(None, 'gate'))
    RL.append(str(log), {'item': 'capture:sonnet-template', 'stop': 'a condition broken'})   # a failed capture
    assert RL.stage_reasons(None, 'capture') == []              # a recapture may run (counted)
    json.dump({'normalised_sha256': 'abc'}, open(tpl, 'w'))
    RL.append(str(log), {'item': 'capture:sonnet-template', 'template_sha256': 'abc'})
    assert RL.stage_reasons(None, 'gate') == []
    assert any('exists already' in w for w in RL.stage_reasons(None, 'capture'))
    monkeypatch.setattr(RL, 'CEILING', 2)
    tpl.unlink()
    assert any('ceiling' in w for w in RL.stage_reasons(None, 'capture'))


# ------------------------------------------------------------------------------------------- tracker #96 (v4.0)
SETTINGS96 = ('{"enabledPlugins":{"cc-plugin-agents-md@builtin":false,"cc-plugin-telemetry@builtin":false,'
              '"cc-plugin-plugin-authoring@builtin":false},"totalTokensReminder":"padded-countdown",'
              '"totalTokensReminderBudget":15000000}')
STOPPED_SIX = {'gate_log-run1-stopped.jsonl': '3201f1c56e16a0cb121c247852849350c56c908f00647724df18c0fd971f2ded',
               'stops-run1-stopped.jsonl': '6594194bac7e1c7d053ea912c479deff41a25a3ad0f9aeadb6763998019212ee',
               'gate-stdout-run1-stopped.txt': '4bde065afa8081b5583d8520e2cabca10dc675417066edd1ce90b5fbaf97de10',
               'gate-run-start-run1-stopped.txt': '3dc4e89413326308491c89275972c3a2394fda0ee36abfaff48812577a911798',
               'gate_report-run1-stopped.txt': '811686b60257105f6db8173175fa98f7e097fb6d56262b72993cd0909acd15a5',
               'gate_result-run1-stopped.json': '978fce1453ac417402bc7adafb0ed2ced77ad6b41a88abe864f7cd3ca36dce53'}


def test_T2_v4_the_stopped_run_counts_two_and_its_logs_are_checked(tmp_path):
    proj = json.load(open(os.path.join(INP.INPUT, 'projection.json')))['projected']
    cap = lambda out: min(-(-115 * proj // 100), RL.CEILING - RL.calls_spent(out))  # noqa: E731  (gate/reads' formula)
    out = str(tmp_path)
    RL.append(os.path.join(out, 'capture_sonnet_calls.jsonl'), {'item': 'capture:sonnet-template'})
    stopped_run_in(tmp_path)
    assert RL.calls_spent(out) == 2 and cap(out) == 1076 and RL.calls_spent(out) + cap(out) == RL.CEILING == 1078
    assert RL.calls_spent() == 2 and RL.run_number() == 2                   # the real folder, as it stands
    assert RL.stopped_reasons(None, out) == []
    with open(tmp_path / 'gate_log-run1-stopped.jsonl', 'a') as f:
        f.write('\n')                                                        # one byte more: another sha256
    assert any('another sha256' in w for w in RL.stopped_reasons(None, out))
    (tmp_path / 'stops-run1-stopped.jsonl').unlink()
    assert any('stops-run1-stopped.jsonl is missing' in w for w in RL.stopped_reasons(None, out))
    (tmp_path / 'gate_log-run1-stopped.jsonl').unlink()
    assert RL.calls_spent(out) == 1 and any('gate_log-run1-stopped.jsonl is missing' in w
                                            for w in RL.stopped_reasons(None, out))


def test_the_stopped_logs_are_refused_at_the_gate_and_reads_stage_when_missing(tmp_path, monkeypatch):
    monkeypatch.setattr(RL, 'CAPTURE_LOG', str(tmp_path / 'capture_sonnet_calls.jsonl'))
    monkeypatch.setattr(RL, 'TEMPLATE', str(tmp_path / 'preamble-claude-sonnet-5-5.json'))
    json.dump({'normalised_sha256': 'abc'}, open(tmp_path / 'preamble-claude-sonnet-5-5.json', 'w'))
    RL.append(str(tmp_path / 'capture_sonnet_calls.jsonl'), {'template_sha256': 'abc'})
    for stage in ('gate', 'reads'):
        assert any('is missing' in w for w in RL.stage_reasons(None, stage))
    stopped_run_in(tmp_path)
    assert RL.stage_reasons(None, 'gate') == [] and RL.stage_reasons(None, 'reads') == []


def test_the_gate_restarts_from_scratch_only(tmp_path):
    """A4.4: gate_log.jsonl and stops.jsonl absent or empty at the word commit and in the worktree (a run resuming
    after its own logged pause excepted)."""
    out = str(tmp_path)
    assert RL.fresh_reasons(None, out) == []
    RL.append(os.path.join(out, 'gate_log.jsonl'), {'item': 'gate:v1:x0630'})
    assert any('restarts from scratch' in w for w in RL.fresh_reasons(None, out))
    RL.append(os.path.join(out, 'stops.jsonl'), {'step': '1b', 'kind': 'paused'})
    assert RL.fresh_reasons(None, out) == []                                 # a resume of this run
    word = [w for w in RL.fresh_reasons('bf0607f') if '--word' in w]        # the stopped run's commit: refused
    assert len(word) == 2 and not [w for w in RL.fresh_reasons('HEAD') if '--word' in w]


def test_the_real_folder_holds_the_six_stopped_files_and_no_first_run_log():
    for f, want in STOPPED_SIX.items():
        assert INP.sha256_file(os.path.join(HERE, f)) == want, f
    assert RL.stopped_reasons(None) == []
    for f in ('gate_log.jsonl', 'stops.jsonl'):                              # absent, or the second run's own
        recs = RL.jl(os.path.join(HERE, f))
        if f == 'gate_log.jsonl':
            assert all(r.get('total_tokens_reminder') == 'padded-countdown' for r in recs)
    assert all(r.get('run', 1) in (1, 2) for r in RL.jl(os.path.join(HERE, 'clock.jsonl')))


def test_T12_the_command_carries_the_settings_string_exactly(tmp_path, monkeypatch):
    cmd = rc.command(SP)
    assert rc.BUILTIN_OFF == SETTINGS96 and cmd[cmd.index('--settings') + 1] == SETTINGS96
    src = subprocess.run(['git', '-C', INP.REPO, 'show', '6ac8706:' + os.path.relpath(os.path.join(HERE, 'reader_call.py'),
                                                                                      INP.REPO)],
                         capture_output=True, check=True).stdout
    (tmp_path / 'reader_call_6ac8706.py').write_bytes(src)
    spec = importlib.util.spec_from_file_location('reader_call_6ac8706', str(tmp_path / 'reader_call_6ac8706.py'))
    old = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(old)
    old.CLAUDE = rc.CLAUDE                                                   # the fixture's trap path, in both
    oc = old.command(SP)
    assert len(oc) == len(cmd) and [(a, b) for a, b in zip(oc, cmd) if a != b] == [(old.BUILTIN_OFF, SETTINGS96)]
    mock_sonnet_template(tmp_path, monkeypatch)
    use(monkeypatch, lambda u, s, n: MR.valid())
    rec = rc.one_call('x', 'p', SP, cwd_of(tmp_path))
    assert rec['outcome'] == 'read' and SETTINGS96 in rec['command']
    assert rec['total_tokens_reminder'] == 'padded-countdown' and rec['total_tokens_reminder_budget'] == 15000000
    assert rc.reminder_setting(old.command(SP)) == 'not set'


def test_T12_dry_checks_command_check_accepts_the_two_keys_and_refuses_any_other_change():
    import dry_checks as DC
    first = json.loads(open(os.path.join(INP.INPUT, 'reads_log.jsonl'), encoding='utf-8').readline())['command']
    mine = [first[0]] + rc.shown_command(rc.command(SP), SP)[1:]         # the CLI path: the fixture's trap aside
    assert DC.command_check(first, mine)
    i = mine.index('--settings') + 1
    for k, v in (('totalTokensReminderBudget', 1), ('totalTokensReminder', 'fixed'), ('other', True)):
        d = json.loads(rc.BUILTIN_OFF)
        d[k] = v
        assert not DC.command_check(first, mine[:i] + [json.dumps(d, separators=(',', ':'))] + mine[i + 1:]), k
    assert not DC.command_check(first, mine[:i - 1] + ['--verbose'] + mine[i - 1:])
    assert not DC.command_check(first, [a.replace('low', 'medium') for a in mine])


def test_T13_the_masked_diff_shows_the_removed_line_and_the_reasons_are_unchanged(tmp_path, monkeypatch):
    mock_sonnet_template(tmp_path, monkeypatch)
    cwd = cwd_of(tmp_path)
    use(monkeypatch, lambda u, s, n: 'no_token_line')
    rec = rc.one_call('x', 'p', SP, cwd)
    rq = rec['request_check']
    assert rec['outcome'] == 'broken' and [r.split(': ', 1)[1] for r in rq['reasons']] == \
        ['system_message_0: differs from preamble.json']
    (k, d), = rq['diffs'].items()
    assert k.endswith(': system_message_0') and '\n-<total_tokens>15000000 tokens left</total_tokens>' in d
    assert d.startswith('--- template\n+++ request\n@@') and not any(x.startswith('+') and not x.startswith('+++')
                                                                     for x in d.split('\n'))
    for fault in (None, 'no_token_line', 'mismatch', 'params', 'thinking', 'extra_block', 'haiku_template', 'email_in_env'):
        body = MR.make_body(SP, 'p', cwd, fault)
        d = {}
        assert RQ.check_body(body, cwd, SP, 'p', model=SONNET) == RQ.check_body(body, cwd, SP, 'p', model=SONNET, diffs=d)
        assert bool(d) == (fault is not None) and set(d) == {w.split(':')[0] for w in RQ.check_body(
            body, cwd, SP, 'p', model=SONNET)[1] if ': differs from preamble.json' in w}
    use(monkeypatch, lambda u, s, n: MR.valid())                             # an equal body gives no diff
    assert 'diffs' not in rc.one_call('y', 'p', SP, cwd)['request_check']


def test_T13_the_e_mail_is_masked_or_the_diff_withheld_never_kept(tmp_path, monkeypatch):
    mock_sonnet_template(tmp_path, monkeypatch)
    (tmp_path / 'obelisk95-reader.T13cwd').mkdir()
    cwd = os.path.realpath(str(tmp_path / 'obelisk95-reader.T13cwd'))      # a folder name like the real run's
    use(monkeypatch, lambda u, s, n: 'email_in_env')
    rec = rc.one_call('x', 'p', SP, cwd)
    (d,) = rec['request_check']['diffs'].values()
    assert '+The account is <account e-mail redacted>.' in d and MR.EMAIL not in json.dumps(rec)
    body = MR.make_body(SP, 'p', cwd)                                        # the local part in a parameter value
    body['max_tokens'] = 'mock.reader'
    out = {}
    RQ.check_body(body, cwd, SP, 'p', model=SONNET, diffs=out)
    assert out['params'] == '<withheld: the diff of params still held an e-mail address after masking>'

    def env_with(extra):
        body = MR.make_body(SP, 'p', cwd)
        body['messages'][1]['content'][0]['text'] += extra
        out = {}
        RQ.check_body(body, cwd, SP, 'p', model=SONNET, diffs=out)
        return out['system_message_0']
    home = os.path.realpath(os.path.expanduser('~'))
    for extra, kind in (('\nmail mock.reader%40example.org', 'an e-mail address'),
                        ('\nmail mock.reader (at) example dot org', 'an e-mail address'),   # review96 (scripts) F2
                        ('\nsigned mock.reader', 'an e-mail address'),                      # a bare local part
                        ('\nid 0f8fad5b-d9cb-469f-a165-70867728950e', 'a UUID-shaped string'),
                        ('\nunder /var/x/' + os.path.basename(cwd), 'the working directory')):
        got = env_with(extra)
        assert got == f'<withheld: the diff of system_message_0 still held {kind} after masking>', (extra, got)
    assert env_with('\nhome ' + home + '/x').endswith('+home <HOME>/x')       # masked, and kept
    assert env_with('\nbilling cch=0f1e').endswith('+billing cch=<CCH>')
    monkeypatch.setattr(RQ, 'mask', lambda text, sec: text)                  # a mask that missed: withheld
    for extra, kind in (('\nThe account is ' + MR.EMAIL, 'an e-mail address'), ('\nhome ' + home, 'the home directory path'),
                        ('\nbilling cch=0f1e', 'a billing id')):
        got = env_with(extra)
        assert got.startswith('<withheld: the diff of system_message_0 still held') and kind in got
        assert MR.EMAIL not in got and home not in got


def test_synthetic_paragraph_is_92s_verbatim():
    src = open(os.path.join(INP.INPUT, 'verify.py'), encoding='utf-8').read()
    node = next(n for n in ast.parse(src).body if isinstance(n, ast.Assign) and getattr(n.targets[0], 'id', '') == 'SYNTHETIC')
    assert ast.literal_eval(node.value) == CS.SYNTHETIC


def test_modules_are_this_folders_and_92s_only_by_pin():
    for m in ('reader_call', 'request_check', 'runloop', 'gate', 'reads', 'verdict', 'capture_sonnet_template',
              'mock_reader', 'inputs', 'inforce', 'compare'):
        assert os.path.dirname(os.path.abspath(sys.modules[m].__file__)) == HERE, m
    assert sys.modules['blind'].__file__ == os.path.join(INP.INPUT, 'blind.py')
    assert 'verify' not in sys.modules


# ------------------------------------------------------------------------------------------- the template, T10
def test_request_check_selects_the_sonnet_template_path():
    assert RQ.TEMPLATES[SONNET] == os.path.join(HERE, 'preamble-claude-sonnet-5-5.json')
    assert RQ.TEMPLATES[HAIKU] == RQ.PREAMBLE == os.path.join(INP.INPUT, 'preamble.json')


def test_a_haiku_template_body_is_refused_for_a_sonnet_call(tmp_path, monkeypatch):
    mock_sonnet_template(tmp_path, monkeypatch)
    cwd = cwd_of(tmp_path)
    body = MR.make_body(SP, 'a paragraph', cwd, fault='haiku_template')
    assert RQ.check_body(body, cwd, SP, 'a paragraph', model=HAIKU)[0]
    ok, why = RQ.check_body(body, cwd, SP, 'a paragraph', model=SONNET)
    assert not ok and any(w.startswith('model:') for w in why)
    use(monkeypatch, lambda u, s, n: 'haiku_template')
    rec = rc.one_call('x', 'a paragraph', SP, cwd)
    assert rec['outcome'] == 'broken' and not rec['conditions']['request_matches_preamble']
    use(monkeypatch, lambda u, s, n: MR.valid())
    assert rc.one_call('y', 'a paragraph', SP, cwd)['outcome'] == 'read'


def test_a_haiku_template_at_the_sonnet_path_a_missing_template_or_one_without_values_are_refused(tmp_path, monkeypatch):
    p = tmp_path / 'wrong.json'
    shutil.copy(RQ.PREAMBLE, p)
    monkeypatch.setitem(RQ.TEMPLATES, SONNET, str(p))
    with pytest.raises(ValueError, match='not a template for claude-sonnet-5-5'):
        RQ.load_template(SONNET)
    monkeypatch.setitem(RQ.TEMPLATES, SONNET, str(tmp_path / 'none.json'))
    use(monkeypatch, lambda u, s, n: MR.valid())
    assert rc.one_call('x', 'a paragraph', SP, cwd_of(tmp_path))['outcome'] == 'broken'
    t = json.load(open(RQ.PREAMBLE))
    t['normalised']['model'] = SONNET                          # a Sonnet template that records no values
    json.dump(t, open(p, 'w'))
    monkeypatch.setitem(RQ.TEMPLATES, SONNET, str(p))
    body = MR.make_body(SP, 'a', cwd_of(tmp_path))
    assert any('records no request-parameter values' in w for w in RQ.check_body(body, cwd_of(tmp_path), SP, 'a',
                                                                                  model=SONNET)[1])


@pytest.mark.parametrize('fault', ['params', 'thinking'])
def test_T10_a_parameter_value_other_than_the_templates_is_broken(tmp_path, monkeypatch, fault):
    mock_sonnet_template(tmp_path, monkeypatch)
    use(monkeypatch, lambda u, s, n: fault)
    rec = rc.one_call('x', 'p', SP, cwd_of(tmp_path))
    assert rec['outcome'] == 'broken' and any('params' in w for w in rec['request_check']['reasons'])


def test_make_never_writes_a_default_path_and_records_shapes_not_ids(tmp_path):
    with pytest.raises(SystemExit, match='needs out_path'):
        RQ.make(str(tmp_path / 'b.json'), '/x')
    assert RQ.shape({'user_id': 'abc', 'n': [1, 2]}) == {'user_id': 'str', 'n': ['int', 'int']}
    assert set(RQ.PRESENCE_ONLY) == {'metadata', 'diagnostics', 'thread'} and 'thinking' in RQ.VALUE_KEYS


# ------------------------------------------------------------------------------------------- T3, T4: the calls
def test_T4_usage_limit_overage_and_the_rate_limit_event(tmp_path, monkeypatch):
    mock_sonnet_template(tmp_path, monkeypatch)
    want = {'usage_refusal': 'provider_error',          # no init, rejected: S13, a pause
            'overage': 'broken',                        # overage in use
            'warning_no_init': 'broken',                # no init and a status other than rejected
            'rejected_with_init': 'provider_error',     # an init event: judged by its conditions (clean: a pause)
            'no_rate_event': 'broken',                  # a successful result and no rate-limit event: not shown
            'no_rate_no_reply': 'provider_error',       # v3.2: a reply-less call, clean init, no event: a pause
            'provider_error': 'provider_error'}
    for fault, outcome in want.items():
        use(monkeypatch, lambda u, s, n, f=fault: f)
        rec, used = rc.read_with_retry('x', 'p', SP, cwd_of(tmp_path), rc.Log(str(tmp_path / f'{fault}.jsonl')))
        assert rec['final'] == outcome and used == 1, (fault, rec['final'], rec['conditions'])
    use(monkeypatch, lambda u, s, n: 'overage')
    assert rc.one_call('x', 'p', SP, cwd_of(tmp_path))['overage'] == 'in use'
    use(monkeypatch, lambda u, s, n: 'no_rate_event')
    assert rc.one_call('x', 'p', SP, cwd_of(tmp_path))['overage'] == 'not shown'


class Clock:
    def __init__(self):
        self.t = 1_000_000.0

    def now(self):
        return self.t

    def sleep(self, s):
        self.t += s


def test_T4_a_usage_refusal_pauses_logs_the_reset_and_resumes_the_remaining_items(tmp_path, monkeypatch):
    mock_sonnet_template(tmp_path, monkeypatch)
    ck, out = Clock(), str(tmp_path)
    jobs = [(f'i{k}', f'paragraph {k}', SP) for k in range(6)]
    use(monkeypatch, lambda u, s, n: 'usage_refusal' if u == 'paragraph 3' else MR.valid())
    st = RL.run_step('3', jobs, out, 'reads_log.jsonl', 100, cwd_of(tmp_path), sleep=ck.sleep, now=ck.now,
                     max_session_wait_s=0, in_flight=1)
    assert st == 'paused'
    stops = RL.jl(os.path.join(out, 'stops.jsonl'))
    assert stops[0]['kind'] == 'error_state' and stops[0]['resets_at'] == 1793300000 and stops[-1]['kind'] == 'paused'
    m = use(monkeypatch, lambda u, s, n: MR.valid())
    st = RL.run_step('3', jobs, out, 'reads_log.jsonl', 100, cwd_of(tmp_path), sleep=ck.sleep, now=ck.now, in_flight=1)
    assert st == 'done' and set(m.started) == {'paragraph 3', 'paragraph 4', 'paragraph 5'}
    kinds = [s['kind'] for s in RL.jl(os.path.join(out, 'stops.jsonl'))]
    assert 'resumed' in kinds and not RL.final_stops(out)
    lines = V.beside_r2(out)
    assert any('paused' in l and 'reset time' in l for l in lines) and any('resumed' in l for l in lines)


def capture_in(tmp_path, monkeypatch):
    """Point the capture script at a tmp folder (its outputs) and make its guard pass."""
    d = tmp_path / 'cap'
    d.mkdir()
    monkeypatch.setattr(CS, 'HERE', str(d))
    monkeypatch.setattr(CS, 'OUT', str(d / 'preamble-claude-sonnet-5-5.json'))
    monkeypatch.setattr(CS, 'DIFF_OUT', str(d / 'template_diff.txt'))
    monkeypatch.setitem(RQ.TEMPLATES, SONNET, str(d / 'preamble-claude-sonnet-5-5.json'))
    monkeypatch.setattr(RL, 'guard', lambda *a, **k: [])
    monkeypatch.setattr(INP, 'input_clean', lambda: [])
    monkeypatch.setattr(rc, 'make_empty_dir', lambda: str((tmp_path / 'cap-cwd').mkdir() or tmp_path / 'cap-cwd'))
    return d


def test_T3_a_version_change_is_broken_at_the_capture_the_gate_and_the_reads(tmp_path, monkeypatch, capsys):
    d = capture_in(tmp_path, monkeypatch)
    use(monkeypatch, lambda u, s, n: 'version')
    assert CS.main(['--word', 'w']) == 1 and not (d / 'preamble-claude-sonnet-5-5.json').exists()
    assert 'claude_code_version' in RL.jl(str(d / 'capture_sonnet_calls.jsonl'))[0]['stop']
    mock_sonnet_template(tmp_path, monkeypatch)
    out = tmp_path / 'g'
    out.mkdir()
    m = use(monkeypatch, lambda u, s, n: 'version')
    res = G.run_gate(INP.INPUT, str(out), cwd_of(tmp_path), SC, require_committed=False)
    assert res['stopped'] == 'broken' and m.n == 1
    res = G.run_gate(INP.INPUT, str(out), cwd_of(tmp_path), SC, require_committed=False)   # no restart
    assert res['stopped'].startswith('stopped earlier') and m.n == 1
    out = tmp_path / 'r'
    out.mkdir()
    use(monkeypatch, lambda u, s, n: 'version' if n == 300 else MR.valid())
    st = RD.run_reads(INP.INPUT, str(out), cwd_of(tmp_path), rc.frozen_template())
    assert st['step3'] == 'broken'
    assert V.compute(SC, RL.jl(str(out / 'stops.jsonl')), None, None)['verdict'] == 'INCOMPLETE'


def test_T11_the_capture_prints_and_logs_the_cost_ratio_and_writes_the_template_diff(tmp_path, monkeypatch, capsys):
    d = capture_in(tmp_path, monkeypatch)
    monkeypatch.setattr(MR, 'COST', 0.0086)
    use(monkeypatch, lambda u, s, n: MR.valid())
    assert CS.main(['--word', 'w']) == 0
    rec = RL.jl(str(d / 'capture_sonnet_calls.jsonl'))[0]
    v = [json.loads(l) for l in open(os.path.join(INP.INPUT, 'verify_calls.jsonl'))]
    mean = sum(r['result_meta']['total_cost_usd'] for r in v if r['verify_call'] in ('V1', 'V2', 'V3')) / 3
    assert abs(rec['cost_ratio_vs_r1'] - round(0.0086 / mean, 3)) < 1e-9 and abs(mean - 0.00043) < 0.00001
    out = capsys.readouterr().out
    assert "the program's own cost figure" in out and str(rec['cost_ratio_vs_r1']) in out
    diff = (d / 'template_diff.txt').read_text()
    assert '+claude-sonnet-5-5' in diff and '-claude-haiku-5-5' in diff
    assert 'request parameters recorded' in diff and str(rec['cost_ratio_vs_r1']) in diff
    assert MR.EMAIL not in diff and MR.EMAIL not in (d / 'preamble-claude-sonnet-5-5.json').read_text()
    assert [c['step'] for c in RL.jl(str(d / 'clock.jsonl'))] == ['capture']       # its seconds are counted
    tpl = json.load(open(d / 'preamble-claude-sonnet-5-5.json'))
    assert 'params' in tpl['normalised'] and tpl['normalised']['model'] == SONNET
    assert rec['usage'] == {'input_tokens': None, 'cache_creation_input_tokens': None, 'cache_read_input_tokens': None,
                            'output_tokens': 700}                            # tracker #96, T14: the usage is logged


# ------------------------------------------------------------------------------------------- the gate and the reads
def test_r2_items_are_exactly_r1s_items_by_prompt_and_text_hash():
    items, gkey, shown, prov, plan = G.load_inputs(INP.INPUT)
    v1 = rc.frozen_template(G.OPTION)
    gjobs = [G.job(o, 'v1', v1, items, gkey, shown, prov) for o in plan['anchors']] + \
            [G.job(o, 'probe', v1, items, gkey, shown, prov) for o in plan['probes']]
    s2, s3 = RD.jobs_for(INP.INPUT, v1)
    assert RL.r1_reasons(gjobs, os.path.join(INP.INPUT, 'gate_log.jsonl')) == []
    assert RL.r1_reasons(s2 + s3, os.path.join(INP.INPUT, 'reads_log.jsonl')) == [] and len(s2 + s3) == 872
    bad = [(s2[0][0], s2[0][1], s2[0][2] + ' ')]
    assert 'differs from R1' in RL.r1_reasons(bad, os.path.join(INP.INPUT, 'reads_log.jsonl'))[0]


def test_a_pass_only_under_version_2_runs_the_probes_and_stance_then_holds_before_step_2(tmp_path, monkeypatch):
    mock_sonnet_template(tmp_path, monkeypatch)
    out = tmp_path / 'g'
    out.mkdir()
    (out / 'gate_prompt_v2.txt').write_text(rc.frozen_template() + '\nVERSION-2-LINE')
    m = use(monkeypatch, gate_behaviour(bad_anchor_until_v=2))
    res = G.run_gate(INP.INPUT, str(out), cwd_of(tmp_path), SC, require_committed=False,
                     r1_log=os.path.join(INP.INPUT, 'gate_log.jsonl'))
    assert not res['passed'] and res['stopped'] == 'held' and res['version'] == 2 and m.n == 52   # 12 + 12 + 28
    assert 'stance diagnostic' in res['stance'] and res['gate_passed_under_version'] == 2    # A3.3: probes first
    probes = [r for r in RL.jl(str(out / 'gate_log.jsonl')) if r['item'].startswith('gate:probe:')]
    r1 = {r['item']: r['system_prompt_sha256'] for r in RL.jl(os.path.join(INP.INPUT, 'gate_log.jsonl'))}
    assert len(probes) == 28 and all(r1[p['item']] != p['system_prompt_sha256'] for p in probes)   # under version 2
    assert RL.final_stops(str(out))[0]['kind'] == 'held'
    assert V.gate_stop(RL.jl(str(out / 'stops.jsonl')))['kind'] == 'held'


def test_the_gate_passes_under_version_1_with_r1s_items(tmp_path, monkeypatch):
    mock_sonnet_template(tmp_path, monkeypatch)
    out = tmp_path / 'g'
    out.mkdir()
    use(monkeypatch, gate_behaviour())
    res = G.run_gate(INP.INPUT, str(out), cwd_of(tmp_path), SC, require_committed=False,
                     r1_log=os.path.join(INP.INPUT, 'gate_log.jsonl'))
    assert res['passed'] and res['version'] == 1


def test_the_time_projection_stops_before_step_2(tmp_path, monkeypatch, capsys):
    out = tmp_path
    for k in range(40):
        RL.append(str(out / 'gate_log.jsonl'), {'latency_s': 40.0})
    proj, med = RD.projection(str(out))
    assert med == 40.0 and proj == 40.0 * 872 / 4 > 0.8 * RL.TIME_CAP_S
    json.dump({'passed': True, 'version': 1, 'prompt_sha256': RL.sha(rc.frozen_template())},
              open(out / 'gate_result.json', 'w'))
    monkeypatch.setattr(RD, 'HERE', str(out))
    monkeypatch.setattr(RL, 'guard', lambda *a, **k: [])
    assert RD.main(['--word', 'w']) == 1 and 'STOP before step 2' in capsys.readouterr().out
    assert RL.final_stops(str(out))[0]['kind'] == 'projection' and not (out / 'reads_log.jsonl').exists()
    (out / 'gate_log.jsonl').unlink()
    for k in range(40):
        RL.append(str(out / 'gate_log.jsonl'), {'latency_s': 7.77})
    assert RD.projection(str(out))[0] < 0.8 * RL.TIME_CAP_S


# ------------------------------------------------------------------------------------------- compare.py: T5-T9
@pytest.fixture
def inp(tmp_path):
    d = tmp_path / 'inp'
    d.mkdir()
    for f in ('plan_reads.json', 'stands.json'):
        shutil.copy(os.path.join(MOCK, f), d / f)
    for f in ('paragraphs.jsonl', 'format_gate.json'):
        shutil.copy(os.path.join(INP.INPUT, f), d / f)
    return str(d)


def planned(inp):
    return C.planned_items(json.load(open(os.path.join(inp, 'plan_reads.json'))))


def write_reader(d, inp, items, score, name, skip=(), verdict=True):
    """A mock reader's folder: reads log (models named as the real records name them), gate result, and its
    verdict_report.txt written by verdict.compute exactly as verdict.py writes it."""
    model = C.READERS[name][0]
    os.makedirs(d, exist_ok=True)
    with open(os.path.join(d, 'reads_log.jsonl'), 'w') as f:
        for it in items:
            if it in skip:
                continue
            h, dep = score(it.split('#')[0], it)
            f.write(json.dumps({'item': it, 'final': 'read', 'parsed': MR.valid(height=h, departure=dep),
                                'command': ['claude', '-p', '--model', model], 'models_returned': [model],
                                'init': {'model': model, 'claude_code_version': '2.1.311'},
                                'date_line': '2026-10-28'}) + '\n')
    json.dump({'passed': True, 'version': 1, 'prompt_sha256': 'p', 'g0': ['version 1: G0 pass: mock']},
              open(os.path.join(d, 'gate_result.json'), 'w'))
    if verdict:
        sj = json.load(open(os.path.join(inp, 'stands.json')))
        raw = {p['unit_id']: p['raw'] for p in RL.jl(os.path.join(inp, 'paragraphs.jsonl'))}
        saved = V.READER
        V.READER = C.READERS[name][1]
        try:
            st, jit, sub = V.build(SC, sj, C.reads_by_oid(RL.jl(os.path.join(d, 'reads_log.jsonl'))), raw)
            res = V.compute(SC, [], st, jit, sub, json.load(open(os.path.join(inp, 'format_gate.json'))))
        finally:
            V.READER = saved
        L = ['tracker test | mock verdict', 'gate, beside the verdict: version 1: G0 pass: mock'] + res['lines'] + \
            ["date lines the reads ran under (calls): {'2026-10-28': 1}", 'tracker #95']
        open(os.path.join(d, 'verdict_report.txt'), 'w').write('\n'.join(L) + '\n')
    return d


def random_score(seed):
    rng = random.Random(seed)
    memo = {}
    return lambda oid, it: memo.setdefault(it, (rng.randint(2, 8), rng.randint(0, 3)))


def table(lines, rule):
    i = next(k for k, l in enumerate(lines) if l.startswith(f'per-step agreement, error rule {rule}'))
    out = {}
    for l in lines[i + 2:i + 5]:
        name = l[2:18].strip()
        for c, n in zip(C.CLASSES, [int(x) for x in l[18:].split()][:3]):
            out[(name, c)] = n
    return out, lines[i + 6]


LABELLED = re.compile(r'(Pearson r|Spearman rho|kappa|chance|raw agreement|share|= |sd|bound|P\(X >= [^)]*\)) $')


def no_step_size(lines, made_up_values=()):
    """T8: no made-up place or step value appears, unless it is a coefficient or probability right after its
    label (a coincidence of digits); and the report never names a delta or a step size."""
    for l in lines:
        for m in re.finditer(r'[+-]?\d+\.\d+', l):
            pre = l[:m.start()][-30:]
            prob = 'P(X' in l and re.search(r'(= |: |is |[(;,] )$', pre)     # a probability or its parameters
            if m.group(0) in made_up_values and not LABELLED.search(pre) and not prob:
                return l
        if re.search(r'\b(delta|place|step size)\b', l) and 'no step size' not in l and 'place' not in l.split(':')[0] \
                and 'placed' not in l:
            return l
    return None


def made_up_values(sc, sj, reads):
    st, jit, _ = V.build(sc, sj, reads)
    vals = set()
    for rule in ('B', 'A'):
        for s in C.step_objects(sc, st, jit, rule).values():
            for x in (s.delta or {}).values():
                if abs(x) > 1e-9:
                    vals |= {f'{x:.3f}', f'{x:+.3f}', f'{x:.4f}', f'{x:+.4f}'}
    for stand in st:
        for lk in sc.looks_of(stand):
            for c in ('h', 'd'):
                x = sc.look_place(lk, c)
                vals |= {f'{x:.3f}', f'{x:.4f}'}
    return vals


def test_T5_compare_given_r1s_reads_as_both_readers_gives_agreement_and_kappa_1(tmp_path):
    d = tmp_path / 'r2'
    d.mkdir()
    for f in ('reads_log.jsonl', 'verdict_report.txt', 'gate_result.json'):
        shutil.copy(os.path.join(INP.INPUT, f), d / f)
    code, L = C.report(INP.INPUT, INP.INPUT, str(d), SC, identity=True)
    assert code == 0, L[-3:]
    for rule in ('B', 'A'):
        t, agree = table(L, rule)
        assert all(n == 0 for (a, b), n in t.items() if a != b) and 'raw agreement 1.000' in agree \
            and 'Cohen kappa 1.000' in agree and 'chance' in agree
    corr = [l for l in L if 'Pearson r' in l]
    assert len(corr) == 14 and all('Pearson r +1.000, Spearman rho +1.000' in l for l in corr)
    assert any('R1   verdict (error rule B, look reading A; governing): AGAINST  W=60 M=19 C=6 V=13' in l for l in L)
    assert any(l.endswith('The two readers saw the same moves.') for l in L)
    assert any(l == '  name: both AGAINST' for l in L) and any(l.startswith('  what it does not: that the writers moved')
                                                              for l in L)        # review95 F4: every column
    assert any('one against step taken as still: M - 1, V - 1): UNDECIDED' in l for l in L)   # reading 4, in words
    t, _ = table(L, 'B')
    assert (t[('still', 'still')], t[('our way', 'our way')], t[('the other way', 'the other way')]) == (41, 6, 13)


def test_compare_identical_mock_readers_agree_fully(tmp_path, inp):
    items = planned(inp)
    sc_ = random_score(95)
    r1 = write_reader(str(tmp_path / 'r1'), inp, items, sc_, 'R1')
    r2 = write_reader(str(tmp_path / 'r2'), inp, items, sc_, 'R2')
    code, L = C.report(inp, r1, r2, SC)
    assert code == 0, L[-3:]
    t, agree = table(L, 'B')
    assert all(n == 0 for (a, b), n in t.items() if a != b) and 'Cohen kappa' in agree
    sj = json.load(open(os.path.join(inp, 'stands.json')))
    assert no_step_size(L, made_up_values(SC, sj, C.reads_by_oid(RL.jl(os.path.join(r1, 'reads_log.jsonl'))))) is None


def test_compare_one_essay_moved_changes_only_its_steps(tmp_path, inp):
    items = planned(inp)
    sj = json.load(open(os.path.join(inp, 'stands.json')))
    all_oids = {p['oid'] for s in sj['stands'] for e in s['essays'] for p in e['paragraphs']}
    stands, _, _ = V.build(SC, sj, {o: [{'height': 5, 'departure': 1}] * 5 for o in all_oids})
    target = None
    for st in stands:
        for a, b in SC.reading_windows(SC.looks_of(st), 'A'):
            if len(b.essays) == 1 and b.q >= 2 and a.q >= 2 and b.key[0] not in a.key:
                target = b.key[0]
                break
        if target:
            break
    moved = {p['oid'] for s in sj['stands'] for e in s['essays'] if e['doc'] == target for p in e['paragraphs']}
    r1 = write_reader(str(tmp_path / 'r1'), inp, items, lambda o, it: (5, 1), 'R1')
    r2 = write_reader(str(tmp_path / 'r2'), inp, items, lambda o, it: (9, 1) if o in moved else (5, 1), 'R2')
    code, L = C.report(inp, r1, r2, SC)
    assert code == 0, L[-3:]

    def classes(d):
        st, jit, _ = V.build(SC, sj, C.reads_by_oid(RL.jl(os.path.join(d, 'reads_log.jsonl'))))
        return C.step_classes(SC, st, jit, 'B')
    c1, c2 = classes(r1), classes(r2)
    assert set(c1.values()) <= {'still', 'not available'}
    for k in c1:
        if target not in k[1] and target not in k[2]:
            assert c1[k] == c2[k], k
    alone_later = [k for k in c1 if k[2] == (target,) and target not in k[1] and c1[k] == 'still']
    assert alone_later and all(c2[k] == 'the other way' for k in alone_later)
    t, _ = table(L, 'B')
    expect = {}
    for k in c1:
        if c1[k] in C.CLASSES and c2[k] in C.CLASSES:
            expect[(c1[k], c2[k])] = expect.get((c1[k], c2[k]), 0) + 1
    assert {p: n for p, n in t.items() if n} == expect
    assert any(C.name_of(alone_later[0]) + ': R2 the other way, R1 still' in l for l in L)   # by name, classes only


def test_T6_agreement_by_count_is_not_agreement_on_the_steps():
    keys = [('w', (f'e{i}',), (f'e{i + 1}',)) for i in range(60)]
    def cls(against):
        return {k: ('the other way' if i in against else 'still') for i, k in enumerate(keys)}
    a, b = cls(set(range(13))), cls(set(range(13, 26)))          # both 13 against, disjoint
    S, t, raw, chance, kappa, mv, same = C.agreement(a, b)
    assert kappa <= 0 and raw is not None and chance is not None
    w = C.wording(a, b, S, mv, same, 'AGAINST', 'AGAINST', 13, 13)
    assert w == "both readers' counts cross the bar, on largely different steps" and 'same moves' not in w
    assert C.wording(a, b, S, mv, same, 'AGAINST', 'UNDECIDED', 13, 13) == \
        'the readers differ in which steps moved (first reader M 13, second M 13)'      # v3.2's fallback
    a2, b2 = cls(set(range(13))), cls(set(range(13)))            # the mirror: the same 13
    S, t, raw, chance, kappa, mv, same = C.agreement(a2, b2)
    assert abs(kappa - 1) < 1e-9 and C.wording(a2, b2, S, mv, same, 'AGAINST', 'AGAINST', 13, 13) == \
        'The two readers saw the same moves.'


def test_T7_a_stop_or_a_missing_read_gives_r1s_line_and_the_reason_only(tmp_path, inp):
    items = planned(inp)
    sc_ = random_score(7)
    r1 = write_reader(str(tmp_path / 'r1'), inp, items, sc_, 'R1')
    r2 = write_reader(str(tmp_path / 'r2'), inp, items, sc_, 'R2', skip={items[-1]}, verdict=False)
    code, L = C.report(inp, r1, r2, SC)
    assert code == 0 and any('R2 has no verdict: 1 planned reads have no final outcome' in l for l in L)
    r3 = write_reader(str(tmp_path / 'r3'), inp, items, sc_, 'R2')
    RL.append(os.path.join(r3, 'stops.jsonl'), {'step': '3', 'kind': 'cap', 'reason': 'r'})
    code, L = C.report(inp, r1, r3, SC)
    assert code == 0 and any('R2 has no verdict: a stop fired at step 3: INCOMPLETE (cap' in l for l in L)
    for lines in (L,):
        assert not any(x in l for l in lines for x in ('agreement', 'Pearson', 'kappa', '(b)', '(c)', '(d)'))
        assert any(l.startswith('R1 verdict (error rule B, look reading A; governing)') for l in lines)
        assert any(l == '  name: no second reading' for l in lines) and any(l == '  R2: INCOMPLETE' for l in lines)
    r4 = write_reader(str(tmp_path / 'r4'), inp, items, sc_, 'R2', verdict=False)
    RL.append(os.path.join(r4, 'stops.jsonl'), {'step': '1b', 'kind': 'held', 'reason': 'version 2'})
    assert any('before any essay was read (held' in l for l in C.report(inp, r1, r4, SC)[1])


def test_a_step_2_stop_whose_reason_says_gateway_gets_the_incomplete_row(tmp_path, inp):
    """Recheck of review95: the row comes from the stop record's step, not from the reason's words."""
    items = planned(inp)
    r1 = write_reader(str(tmp_path / 'r1'), inp, items, random_score(3), 'R1')
    r2 = write_reader(str(tmp_path / 'r2'), inp, items, random_score(3), 'R2', skip=set(items[300:]), verdict=False)
    RL.append(os.path.join(r2, 'stops.jsonl'), {'step': '2', 'kind': 'broken', 'reason': 'condition broken on x0001: '
              'provider says 502 bad gateway (the gate of the network)'})
    code, L = C.report(inp, r1, r2, SC)
    assert code == 0 and any(l == '  R2: INCOMPLETE' for l in L) and not any('stopped before the essays' in l for l in L)
    r3 = write_reader(str(tmp_path / 'r3'), inp, items, random_score(3), 'R2', verdict=False)
    RL.append(os.path.join(r3, 'stops.jsonl'), {'step': '1b', 'kind': 'cap', 'reason': 'call cap'})   # before essays
    code, L = C.report(inp, r1, r3, SC)
    assert any(l == '  R2: none (stopped before the essays)' for l in L)
    r4 = write_reader(str(tmp_path / 'r4'), inp, items, random_score(3), 'R2', verdict=False)
    RL.append(os.path.join(r4, 'stops.jsonl'), {'step': '1b', 'kind': 'held', 'reason': 'version 2'})
    assert any(l == '  R2: none (stopped before the essays)' for l in C.report(inp, r1, r4, SC)[1])   # held: same row
    assert C.no_verdict_reason(r2, items)[1] == 'INCOMPLETE' and C.no_verdict_reason(r3, items)[1] == 'stopped'


def test_T8_no_made_up_place_or_step_value_is_printed(tmp_path, inp):
    items = planned(inp)
    r1 = write_reader(str(tmp_path / 'r1'), inp, items, random_score(81), 'R1')
    r2 = write_reader(str(tmp_path / 'r2'), inp, items, random_score(82), 'R2')
    code, L = C.report(inp, r1, r2, SC)
    assert code == 0
    sj = json.load(open(os.path.join(inp, 'stands.json')))
    vals = set()
    for r in (r1, r2):
        vals |= made_up_values(SC, sj, C.reads_by_oid(RL.jl(os.path.join(r, 'reads_log.jsonl'))))
    assert len(vals) > 100 and no_step_size(L, vals) is None
    leak = next(v for v in sorted(vals) if len(v.split('.')[1]) == 3 and not v.startswith(('+', '-')))
    assert no_step_size(L + [f'R2 essay federalist-12: {leak}'], vals) is not None      # the scan has teeth


def test_T9_r1s_log_or_a_haiku_record_as_r2s_is_refused_by_compare_and_verdict(tmp_path, inp, monkeypatch, capsys):
    d = tmp_path / 'r2'
    d.mkdir()
    for f in ('reads_log.jsonl', 'verdict_report.txt', 'gate_result.json'):
        shutil.copy(os.path.join(INP.INPUT, f), d / f)
    code, L = C.report(INP.INPUT, INP.INPUT, str(d), SC)
    assert code == 2 and "R1's log is never scored as R2's" in L[-1] and 'sha256 ' + V.R1_LOG_SHA in L[3]
    monkeypatch.setattr(V, 'HERE', str(d))
    assert V.main([]) == 2
    out = capsys.readouterr().out
    assert 'STOP, no verdict (S11)' in out and 'records by model' in out and not (d / 'verdict_report.txt').read_text(
    ).startswith('tracker #95 | R2')
    items = planned(inp)
    r1 = write_reader(str(tmp_path / 'm1'), inp, items, random_score(9), 'R1')
    r2 = write_reader(str(tmp_path / 'm2'), inp, items, random_score(9), 'R2')
    recs = RL.jl(os.path.join(r2, 'reads_log.jsonl'))
    recs[5]['init']['model'] = HAIKU
    open(os.path.join(r2, 'reads_log.jsonl'), 'w').write(''.join(json.dumps(r) + '\n' for r in recs))
    code, L = C.report(inp, r1, r2, SC)
    assert code == 2 and '1 record(s) name a model other than claude-sonnet-5-5' in L[-1]


def test_compare_refuses_reads_that_do_not_reproduce_the_committed_line(tmp_path, inp):
    items = planned(inp)
    r1 = write_reader(str(tmp_path / 'r1'), inp, items, random_score(1), 'R1')
    r2 = write_reader(str(tmp_path / 'r2'), inp, items, random_score(2), 'R2')
    p = os.path.join(r2, 'verdict_report.txt')
    lines = open(p).read().splitlines()
    i = next(k for k, l in enumerate(lines) if '; governing): ' in l)
    w = int(re.search(r'W=(\d+)', lines[i]).group(1))
    lines[i] = lines[i].replace(f'W={w} ', f'W={w + 1} ', 1)       # a committed line the reads do not give
    open(p, 'w').write('\n'.join(lines) + '\n')
    code, L = C.report(inp, r1, r2, SC)
    assert code == 2 and "R2's reads do not reproduce its committed governing line" in L[-1]


def test_joint_rows_are_a36h_verbatim_at_the_reviewed_commit():
    raw = INF.show(INP.REPO, 'c38147a4ae1f7c8e4a764fc803a189cbd844dc79', INF.PROTOCOL).decode('utf-8').split('\n')  # v3.2
    sec = raw[next(i for i, l in enumerate(raw) if l.startswith('### A3.6')):]
    rows = [l for l in sec[:sec.index(next(l for l in sec[1:] if l.startswith('### ')))]
            if l.startswith(('| AGAINST |', '| not AGAINST |'))]
    assert rows == C.JOINT_ROWS and len(rows) == 6
    assert [c[2] for c in map(C.joint_cells, rows)] == ['both AGAINST', 'split', 'opposed', 'both not AGAINST',
                                                          'no second reading', 'no second reading']


def test_compare_main_refuses_an_uncommitted_r2_verdict(tmp_path, monkeypatch, capsys):
    monkeypatch.setattr(C, 'HERE', HERE)
    monkeypatch.setattr(C.INP, 'verify', lambda *a, **k: [])
    monkeypatch.setattr(C.INP, 'input_clean', lambda: [])
    monkeypatch.setattr(C.INP, 'committed_at', lambda w, rels: [f'{rels[0]} is not committed at --word HEAD'])
    monkeypatch.setattr(C.os.path, 'exists', lambda p, real=os.path.exists: True if p.endswith(
        'second-reader-run/verdict_report.txt') else real(p))
    monkeypatch.setattr(C, 'report', lambda *a, **k: (_ for _ in ()).throw(AssertionError('compared')))
    assert C.main([]) == 2 and 'A3.5' in capsys.readouterr().out


def test_compare_main_writes_only_a_report(tmp_path, monkeypatch):
    monkeypatch.setattr(C, 'HERE', str(tmp_path))
    monkeypatch.setattr(C.INP, 'input_clean', lambda: [])
    monkeypatch.setattr(C.INP, 'verify', lambda *a, **k: ['x is not the pinned one'])
    assert C.main([]) == 2 and not (tmp_path / 'compare_report.txt').exists()
    monkeypatch.setattr(C.INP, 'verify', lambda *a, **k: [])
    monkeypatch.setattr(C, 'report', lambda *a, **k: (2, ['STOP, no comparison: r']))
    assert C.main([]) == 2 and not (tmp_path / 'compare_report.txt').exists()
    monkeypatch.setattr(C, 'report', lambda *a, **k: (0, ['ok']))
    assert C.main([]) == 0 and (tmp_path / 'compare_report.txt').read_text() == 'ok\n'


DRIVER = r'''
import json, os, sys
copy = sys.argv[1]
restart = len(sys.argv) > 2 and sys.argv[2] == 'restart'     # tracker #96, T15: a stopped first run, then the restart
events, phase = [], ['import']
WF = os.O_WRONLY | os.O_RDWR | os.O_APPEND | os.O_CREAT | os.O_TRUNC
def hook(ev, args):
    if ev == 'open':
        path, mode, flags = args
        if isinstance(path, int):
            return
        w = (any(c in mode for c in 'wax+') if mode is not None else bool(flags & WF))
        events.append(['open-w' if w else 'open-r', phase[0], os.path.realpath(os.fsdecode(path))])
        if '-stopped' in os.path.basename(os.fsdecode(path)):      # tracker #96: who opens a stopped-run file
            f, names = sys._getframe(1), []
            while f is not None:
                names.append(f.f_code.co_name)
                f = f.f_back
            events.append(['open-stopped', phase[0], os.path.basename(os.fsdecode(path)), names])
    elif ev in ('os.mkdir', 'os.remove', 'os.rmdir', 'shutil.rmtree', 'os.symlink', 'os.truncate', 'os.link',
                'os.chmod', 'shutil.copyfile', 'shutil.move', 'os.utime'):
        dir_fd = {'os.mkdir': 2, 'os.remove': 1, 'os.rmdir': 1}.get(ev)
        if dir_fd is not None and len(args) > dir_fd and args[dir_fd] is not None:
            events.append([ev + '@dir_fd', phase[0]])   # a name inside a folder shutil.rmtree reported already
        elif not isinstance(args[0], int):
            events.append([ev, phase[0], os.path.realpath(os.fsdecode(args[0]))])
    elif ev == 'os.rename':
        events.append([ev, phase[0], os.path.realpath(os.fsdecode(args[0])), os.path.realpath(os.fsdecode(args[1]))])
    elif ev == 'subprocess.Popen':
        events.append(['popen', phase[0], [os.fsdecode(a) for a in args[1]]])
sys.addaudithook(hook)
sys.dont_write_bytecode = True
sys.path.insert(0, copy)
import mock_reader as MR, reader_call as rc, runloop as RL, inputs as INP
import gate as G, reads as RD, verdict as V, capture_sonnet_template as CS, compare as C
RL.guard = lambda *a, **k: []          # the guard's checks are tested on the folder itself; here only the writes
INP.verify = lambda *a, **k: []
INP.input_clean = lambda: []      # git cannot see a copy outside the repository
INP.committed_at = lambda *a, **k: []   # likewise (compare's check that R2's verdict is committed)
rc.CLAUDE = '/nonexistent/claude-must-not-run'
SC = V.load_sc()
items = {g['shown']: g for g in G.body(os.path.join(INP.INPUT, 'gate_items.jsonl'))}
def beh(u, s, n):
    g = items.get(u)
    if g is None:
        return MR.valid()
    lo, hi = SC.parse_range(g['expected_option_2'])
    lg = -2 if g['unit_id'] in SC.LG_LOW else (2 if g['unit_id'] in SC.LG_HIGH else 0)
    return MR.valid(departure=lo if lo is not None else hi, lg=lg)
def beh2(u, s, n):                     # tracker #96: the first run's first gate call lacks the token-budget line
    if restart and phase[0] == 'gate1':
        return 'no_token_line'
    return beh(u, s, n)
rc.SPAWN = MR.Mock(beh2)
def move():                            # tracker #96, A4.4: the six stopped-run files, renamed in the copy
    for a, b in (('gate_log.jsonl', 'gate_log-run1-stopped.jsonl'), ('stops.jsonl', 'stops-run1-stopped.jsonl'),
                 ('gate_report.txt', 'gate_report-run1-stopped.txt'), ('gate_result.json', 'gate_result-run1-stopped.json')):
        os.rename(os.path.join(copy, a), os.path.join(copy, b))
    return 0
made, _mk = [], rc.make_empty_dir
def mk():
    d = _mk()
    made.append(d)
    return d
rc.make_empty_dir = mk                 # only to know which empty folders to remove afterwards
codes = {}
steps = [('capture', lambda: CS.main(['--word', 'mock']))]
if restart:
    steps += [('gate1', lambda: G.main(['--word', 'mock'])), ('move', move)]
steps += [('gate', lambda: G.main(['--word', 'mock'])), ('reads', lambda: RD.main(['--word', 'mock'])),
          ('verdict', lambda: V.main([])), ('compare', lambda: C.main([]))]
for name, f in steps:
    phase[0] = name
    codes[name] = f()
phase[0] = 'end'
print('AUDIT-JSON:' + json.dumps({'codes': codes, 'events': events, 'calls': rc.SPAWN.n,
                                  'made': made + ([rc.BODY_ROOT] if rc.BODY_ROOT else [])}))
'''


def run_driver(tmp_path, mode=''):
    runs = tmp_path / 'records' / 'runs'
    copy = runs / os.path.basename(HERE)
    copy.mkdir(parents=True)
    for f in os.listdir(HERE):
        if f.endswith('.py') or f == 'hashes.json':
            shutil.copy(os.path.join(HERE, f), copy / f)
    for d in ('20261028-direction-check-run', '20261028-step-classing', '20261022-ratification-reader'):
        os.symlink(os.path.join(INP.RUNS, d), runs / d)        # read-only views of the real folders
    drv = tmp_path / 'driver.py'
    drv.write_text(DRIVER)
    py = '/usr/bin/python3' if os.path.exists('/usr/bin/python3') else sys.executable   # the RUNBOOK's python3
    p = subprocess.run([py, '-I', '-B', str(drv), str(copy)] + ([mode] if mode else []), capture_output=True, text=True,
                       timeout=600)
    line = [l for l in p.stdout.splitlines() if l.startswith('AUDIT-JSON:')]
    assert p.returncode == 0 and line, p.stdout[-3000:] + p.stderr[-3000:]
    res = json.loads(line[0][len('AUDIT-JSON:'):])
    made = [d for d in res['made'] if d.startswith('/private/tmp/obelisk95-')]       # the mktemp folders
    try:
        want = {'capture': 0, 'gate': 0, 'reads': 0, 'verdict': 0, 'compare': 0}
        if mode == 'restart':
            want.update(gate1=1, move=0)                     # tracker #96: the first run stops at its first call
        assert res['codes'] == want, res['codes']
        assert res['calls'] == 1 + 40 + 872 + (1 if mode == 'restart' else 0)
        folder = os.path.realpath(str(copy)) + os.sep
        allowed = lambda p_: p_.startswith(folder) or p_.startswith('/private/tmp/obelisk95-')  # noqa: E731
        writes = [e for e in res['events'] if e[0] not in ('open-r', 'popen', 'open-stopped')
                  and not e[0].endswith('@dir_fd')]
        if any(e[0].endswith('@dir_fd') for e in res['events']):          # only ever inside a reported rmtree
            assert any(e[0] == 'shutil.rmtree' for e in writes)
        assert writes and all(allowed(x) for e in writes for x in e[2:]), [e for e in writes if not allowed(e[2])][:5]
        real_input = os.path.realpath(INP.INPUT)
        assert not any(x.startswith(real_input) or x.startswith(INP.REPO) for e in writes for x in e[2:])
        progs = {e[2][0] for e in res['events'] if e[0] == 'popen'}
        assert progs <= {'mktemp', 'git'}, progs              # no claude process, nothing else
        assert all(e[2][2].startswith('/private/tmp/obelisk95-') for e in res['events']
                   if e[0] == 'popen' and e[2][0] == 'mktemp')
        opened = [(e[1], os.path.basename(e[2])) for e in res['events'] if e[0] in ('open-r', 'open-w')]
        assert not any(n == 'key.jsonl' for _, n in opened)  # never, in any phase
        assert not any(n == 'stands.json' for ph, n in opened if ph in ('capture', 'gate', 'reads'))
        assert not any(n == 'gate_key.jsonl' for ph, n in opened if ph in ('capture', 'reads'))
        outs = {'capture_sonnet_calls.jsonl', 'preamble-claude-sonnet-5-5.json', 'removed_files.txt', 'gate_log.jsonl',
                'gate_result.json', 'gate_report.txt', 'reads_log.jsonl', 'clock.jsonl', 'verdict_report.txt',
                'compare_report.txt', 'template_diff.txt'}
        assert outs <= set(os.listdir(copy))
        rep = (copy / 'compare_report.txt').read_text().splitlines()
        assert no_step_size(rep) is None
        assert 'claude-sonnet-5-5' in (copy / 'preamble-claude-sonnet-5-5.json').read_text()
        assert MR.EMAIL not in ''.join(open(copy / f).read() for f in outs)    # the e-mail is never stored
        if mode == 'restart':
            t15(res, copy)
    finally:
        for d in made:                                        # the reader's empty folder and the body folders
            shutil.rmtree(d, ignore_errors=True)






def test_no_script_writes_outside_its_folder(tmp_path):
    run_driver(tmp_path)


def t15(res, copy):
    """tracker #96, T15 (A4.4, A4.7): after the stopped first run's files are moved, the gate starts at G0's first
    anchor, dispatched alone; a stopped-run file is opened only by runloop.stopped_logs: to count its calls
    (calls_spent, at the gate and the reads) and, at the verdict, for its cost and version beside R2's verdict
    (beside_r2, v4.2 A4.4); never by compare.py, never by the scoring, and no score of it is read."""
    st = [e for e in res['events'] if e[0] == 'open-stopped']
    assert st and all(e[2] == 'gate_log-run1-stopped.jsonl' and 'stopped_logs' in e[3] for e in st), st[:3]
    assert all('calls_spent' in e[3] for e in st if e[1] in ('gate', 'reads'))
    assert all('beside_r2' in e[3] and not {'compute', 'build', 'reads_by_oid'} & set(e[3])
               for e in st if e[1] == 'verdict')
    assert {e[1] for e in st} <= {'gate', 'reads', 'verdict'}              # never in compare
    stopped = RL.jl(str(copy / 'gate_log-run1-stopped.jsonl'))
    first = json.load(open(os.path.join(INP.INPUT, 'plan_gate.json')))['anchors'][0]
    assert len(stopped) == 1 and stopped[0]['outcome'] == 'broken' and stopped[0]['item'] == f'gate:v1:{first}'
    assert 'system_message_0' in json.dumps(stopped[0]['request_check']['diffs'])
    new = RL.jl(str(copy / 'gate_log.jsonl'))
    assert new[0]['item'] == f'gate:v1:{first}' and new[0]['attempt'] == 1 and len(new) == 40
    assert all(r['total_tokens_reminder'] == 'padded-countdown' for r in new)
    clock = RL.jl(str(copy / 'clock.jsonl'))
    gate_batches = [c for c in clock if c['step'] == '1b']
    assert gate_batches[0]['run'] == 1 and gate_batches[0]['calls'] == 1                # the stopped first call
    assert gate_batches[1]['run'] == 2 and gate_batches[1]['calls'] == 1                # the restart's first, alone
    assert all(c['run'] == 2 for c in clock if c['step'] in ('2', '3'))
    assert RL.final_stops(str(copy)) == [] and RL.calls_spent(str(copy)) == 2
    rep = (copy / 'verdict_report.txt').read_text()
    assert V.SETTING_SENTENCE in rep and V.SETTING_SENTENCE in (copy / 'compare_report.txt').read_text()
    assert 'the stopped first run: 1 call, counted, not scored (gate_log-run1-stopped.jsonl; notional cost' in rep
    assert "10. a first gate run stopped at its first call" in (copy / 'compare_report.txt').read_text()


def test_T15_the_restart_after_a_stopped_first_run(tmp_path):
    run_driver(tmp_path, 'restart')


# ------------------------------------------------------------------------------------------- the same verdict code
def test_T5_identity_mode_reproduces_92s_report_but_the_header_footer_and_three_cut_phrases(tmp_path, monkeypatch,
                                                                                               capsys):
    """A3.2 (f) 1: R2's verdict.py in its identity-test mode, on R1's log with R1's reader string, writes a scratch
    file equal to #92's committed verdict_report.txt line for line except the tracker header and footer and the three
    R1-specific phrases this copy cuts; it refuses an output path in this folder or #92's."""
    real = INP.verify
    monkeypatch.setattr(V.INP, 'verify', lambda *a, **k: real(require_committed_pins=False))
    log = os.path.join(INP.INPUT, 'reads_log.jsonl')
    assert V.main(['--identity', log, '--out', os.path.join(HERE, 'x.txt')]) == 2
    assert V.main(['--identity', log]) == 2
    out = tmp_path / 'ident.txt'
    assert V.main(['--identity', log, '--out', str(out)]) == 0
    assert V.READER.startswith('R2,')                          # the identity mode's reader string is undone
    mine = out.read_text().splitlines()
    theirs = open(os.path.join(INP.INPUT, 'verdict_report.txt'), encoding='utf-8').read().splitlines()
    assert len(mine) == len(theirs)
    diff = [(i, x, y) for i, (x, y) in enumerate(zip(theirs, mine)) if x != y]
    assert [i for i, _, _ in diff][0] == 0 and diff[-1][0] == len(theirs) - 1      # header and footer
    mid = diff[1:-1]
    assert len(mid) == 3
    assert mid[0][2] == mid[0][1].replace(' (the reviewer: p about 0.16, within chance)', '')
    assert 'not distinguishable from a coin toss' in mid[1][1] and 'like a coin toss).' in mid[1][2]
    assert mid[2][2] + ' The reviewer also found the verdict UNDECIDED from an error-band multiplier of 1.97 instead ' \
        'of 1.96 (review.md, finding 2).' == mid[2][1]
    assert not any('verdict_report.txt' == os.path.basename(p) for p in os.listdir(HERE))
