"""tracker #95: write DIFF.md, every change the second-reader replicate makes to tracker #92's scripts.

For each copied script: #92's sha256 and git blob id, the copy's, and the unified diff (#92's file -> the copy). For
each file new here: its sha256 and a one-line role (the reviewer reads the file itself). Reads #92's folder, writes
only DIFF.md in this folder. No reader call.
Run: python3 -I make_diff.py
tracker #95

tracker #96 (Amendment v4.0): DIFF.md now shows the reviewer the change from the scripts as they went in force at
8cef71a (BASE; the same blobs as 6ac8706): for every R2 script, its blob there and here, and the unified diff of every
one that changed. The diff against #92's scripts is DIFF.md at 8cef71a (git show 8cef71a:<this folder>/DIFF.md).
"""
import difflib
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
sys.dont_write_bytecode = True
import inputs as INP  # noqa: E402

COPIED = ('reader_call.py', 'request_check.py', 'runloop.py', 'gate.py', 'reads.py', 'verdict.py',
          'capture_sonnet_template.py', 'mock_reader.py', 'test_runner.py')
NEW = {'inputs.py': 'where the frozen inputs are (#92\'s folder) and the pin check every script runs (verify, load_module)',
       'inforce.py': 'the guard\'s in-force test of Amendment v3.0 (A3.9 (a) [v3.1] 1-4; the reviewed section pinned, N1)',
       'pin_inputs.py': 'writes hashes.json from the files at HEAD (stops if any is not committed as it stands)',
       'hashes.json': 'the pins: sha256 and git blob id of every frozen input, at the commit it names',
       'compare.py': 'the side-by-side report (compare_report.txt)',
       'test_r2.py': 'the tests this replicate adds (pins, constants, template, capture guard, compare, write scope)',
       'dry_checks.py': 'the desk checks: claude --version, PATH, the folder helpers, the command line, the time',
       'make_diff.py': 'this file'}
INTRO = """# DIFF: what the second-reader replicate changes in tracker #92's scripts (tracker #95)

Form chosen: **copies with the smallest diffs**, not wrappers. Why: #92's scripts take one folder (`HERE`) as both
input and output in their `main()` functions, and each imports its siblings by name from `sys.path`; a wrapper would
have to re-implement every `main()` and patch module globals across five modules (with the risk that a sibling is
picked up from #92's folder, Haiku model and all). A copy keeps every changed line visible below, in one diff per
file, and nothing of #92's is importable from here except `blind.py`, loaded by path after its sha256 pin
(`inputs.load_module`), and `stepclass88.py`, loaded by path at its sha256 as #92 does. #92's call-making
`verify.py` is not imported (the capture's synthetic paragraph is copied verbatim; `test_r2.py` checks it).

Every change is tagged `tracker #95` in the line or in the header paragraph each copy gains at its top.
The verdict lines (stepclass88's calls in `verdict.compute`) are unchanged; the only text removed is two R1-specific
interpretive sentences of [F2]/[F8] (see verdict.py below).

The ceiling, Amendment v3.0 A3.8 (reviewed text v3.2, c38147a), is in `runloop.py`: `CEILING = 1078`, and
CALLS_SPENT is `runloop.calls_spent()`, the records of `capture_sonnet_calls.jsonl` (1 after one capture).

Second pass (built to v3.2): the changes listed in each copy's header paragraph, under A3.2 (e)'s allowed list.

"""


def sha(path):
    return INP.sha256_file(path)


BASE = '8cef71a35a6249ad886cc46432a392aa212c6cd1'                         # tracker #96
INTRO96 = """# DIFF: the script change of Amendment v4.0 (tracker #96), against the scripts in force at 8cef71a

Every R2 script of this folder against its blob at 8cef71a (Amendment v3.0 in force; the scripts there are the blobs of
6ac8706). The closed list of A4.6 (a), with review96 finding 3: reader_call.py (the settings string, with the budget
key of review96 note 7), request_check.py (the masked diffs), capture_sonnet_template.py (usage), runloop.py
(calls_spent and the stopped-run checks), inforce.py (the v4.0 guard, no key-move exception), verdict.py and
compare.py (the A4.1 (d) sentence, items 9-10), dry_checks.py (the command check), mock_reader.py (two faults), the
tests, pin_inputs.py (the new pins) and hashes.json. The six stopped-run files are renamed, not changed (A4.4).
The diff against #92's scripts is DIFF.md at 8cef71a.

"""


def main():
    return main96()


def main96():
    """tracker #96: DIFF.md against BASE."""
    L = [INTRO96, '| script | 8cef71a blob | blob now | lines changed (+/-) |', '|---|---|---|---|']
    diffs = []
    for rel in INP.r2_scripts():
        f = os.path.basename(rel)
        old = INP.git('show', f'{BASE}:{rel}')
        a = old.stdout.splitlines(keepends=True) if old.returncode == 0 else []
        b = open(os.path.join(HERE, f), encoding='utf-8').read().splitlines(keepends=True)
        d = list(difflib.unified_diff(a, b, f'8cef71a:{f}', f'now:{f}', n=1))
        plus = sum(1 for x in d if x.startswith('+') and not x.startswith('+++'))
        minus = sum(1 for x in d if x.startswith('-') and not x.startswith('---'))
        ob = INP.git('rev-parse', f'{BASE}:{rel}').stdout.strip() or '(absent)'
        L.append(f'| {f} | `{ob}` | `{INP.blob_id(os.path.join(HERE, f))}` | +{plus} / -{minus} |')
        if d:
            diffs.append((f, d))
    L.append('')
    for f, d in diffs:
        L += [f'## {f}', '', '```diff'] + [x.rstrip('\n') for x in d] + ['```', '']
    L.append('tracker #96')
    open(os.path.join(HERE, 'DIFF.md'), 'w', encoding='utf-8').write('\n'.join(L) + '\n')
    print('DIFF.md written against 8cef71a:', len(diffs), 'changed scripts of', len(INP.r2_scripts()))
    return 0


def main92():
    L = [INTRO, '## Copied scripts', '']
    L.append('| script | #92 sha256 | #92 blob | R2 sha256 | lines changed (+/-) |')
    L.append('|---|---|---|---|---|')
    diffs = []
    for f in COPIED:
        a, b = os.path.join(INP.INPUT, f), os.path.join(HERE, f)
        A = open(a, encoding='utf-8').read().splitlines(keepends=True)
        B = open(b, encoding='utf-8').read().splitlines(keepends=True)
        d = list(difflib.unified_diff(A, B, f'20261028-direction-check-run/{f}', f'20261028-second-reader-run/{f}', n=1))
        plus = sum(1 for x in d if x.startswith('+') and not x.startswith('+++'))
        minus = sum(1 for x in d if x.startswith('-') and not x.startswith('---'))
        L.append(f'| {f} | `{sha(a)}` | `{INP.blob_id(a)}` | `{sha(b)}` | +{plus} / -{minus} |')
        diffs.append((f, d))
    L += ['', 'Not copied: `blind.py` (imported from #92\'s folder by path, pinned), `verify.py` (never imported).', '']
    L += ['## New files', '', '| file | sha256 | role |', '|---|---|---|']
    for f, what in NEW.items():
        p = os.path.join(HERE, f)
        L.append(f'| {f} | `{sha(p) if f not in ("make_diff.py",) else "(this file)"}` | {what} |')
    L.append('')
    for f, d in diffs:
        L += [f'## {f}', '', '```diff'] + [x.rstrip('\n') for x in d] + ['```', '']
    L.append('tracker #95')
    open(os.path.join(HERE, 'DIFF.md'), 'w', encoding='utf-8').write('\n'.join(L) + '\n')
    print('DIFF.md written:', len(COPIED), 'copied scripts,', len(NEW), 'new files')
    return 0


if __name__ == '__main__':
    sys.exit(main())
