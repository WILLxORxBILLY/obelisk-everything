"""tracker #95: the second-reader replicate's frozen inputs, in one place.

Where they are: tracker #92's run folder (INPUT, read only; nothing here ever writes there), plus the reader
protocol, the probes and stepclass88.py in their own folders. What they must be: hashes.json, one entry per file,
keyed by its path from the repository root, with its sha256 and its git blob id (`git hash-object`), written by
pin_inputs.py at the commit named in hashes.json ('pinned_at_commit').

verify() is the check every R2 script runs before any reader call (through runloop.guard) and before verdict.py or
compare.py read anything frozen. It returns the reasons to refuse (empty = pass). A file pinned with 'key': true
(stands.json, key.jsonl) is never opened by a call-making script: with open_key=False (the guard's call) it is
checked through git alone (its blob at HEAD equals the pin, and `git diff` finds the working tree unchanged);
verdict.py and compare.py, which join the key, check it in full:
  - hashes.json is tracked in git and unchanged from HEAD (the pins are the head's committed pins);
  - every pinned file exists, its sha256 equals the pin, its blob in HEAD equals the pinned blob id (tracked and
    committed with that content) and its working-tree blob id equals the pin too (unchanged since);
  - every file named under 'absent' does not exist (#92 never wrote a stops.jsonl or an outage.json; if one
    appeared later, R1's record would have changed after the pin).
verify() also checks the R2 scripts' own pins ('r2_scripts': every .py of this folder, full sha256; review94
finding 9). input_clean() is the A3.2 (f) 4 / S12 check that #92's folder is git-clean (nothing modified, nothing
added); committed_at() checks files are committed at a given commit and unchanged since (the guard's word checks).
load_module() imports a pinned #92 module (blind.py, which verdict.py uses for its tokeniser) by path, after
checking its sha256 against the pin, so no unpinned #92 code can be picked up through sys.path.
Standard library only. Run with python3 -I.
tracker #95
"""
import hashlib
import importlib.util
import json
import os
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
RUNS = os.path.dirname(HERE)
REPO = os.path.abspath(os.path.join(HERE, '..', '..', '..'))
INPUT = os.path.join(RUNS, '20261028-direction-check-run')          # tracker #92's run folder: READ ONLY
PINS = os.path.join(HERE, 'hashes.json')


def sha256_file(path):
    return hashlib.sha256(open(path, 'rb').read()).hexdigest()


def blob_id(path):
    """The git blob id of a file's bytes, as `git hash-object` gives it (computed here, no git call)."""
    raw = open(path, 'rb').read()
    return hashlib.sha1(b'blob %d\0' % len(raw) + raw).hexdigest()


def git(*a):
    return subprocess.run(['git', '-C', REPO, *a], capture_output=True, text=True)


def load_pins(pins=PINS):
    return json.load(open(pins, encoding='utf-8'))


def check_file(path, pin, rel=None, use_git=True, open_key=True):
    """Reasons one pinned file fails (empty = pass)."""
    rel = rel or os.path.relpath(path, REPO)
    if not os.path.isfile(path):
        return [f'{rel}: missing']
    why = []
    if pin.get('key') and not open_key:                   # the key: through git only, the file is not opened here
        r = git('rev-parse', f'HEAD:{rel}')
        if r.returncode != 0 or r.stdout.strip() != pin['git_blob']:
            why.append(f'{rel}: its blob at HEAD differs from hashes.json (or it is not tracked)')
        elif git('diff', '--quiet', 'HEAD', '--', rel).returncode != 0:
            why.append(f'{rel}: differs from its commit')
        return why
    if sha256_file(path) != pin['sha256']:
        why.append(f'{rel}: sha256 differs from hashes.json')
    if blob_id(path) != pin['git_blob']:
        why.append(f'{rel}: blob id differs from hashes.json (the file changed since it was pinned)')
    if use_git:
        r = git('rev-parse', f'HEAD:{rel}')
        if r.returncode != 0:
            why.append(f'{rel}: not tracked at HEAD')
        elif r.stdout.strip() != pin['git_blob']:
            why.append(f'{rel}: its blob at HEAD differs from hashes.json')
    return why


def verify(require_committed_pins=True, pins=PINS, open_key=True):
    """The reasons to refuse (empty = every frozen input is the pinned one)."""
    if not os.path.exists(pins):
        return [f'{os.path.basename(pins)} is missing: nothing is pinned']
    why = []
    if require_committed_pins:
        rel = os.path.relpath(pins, REPO)
        if git('ls-files', '--error-unmatch', rel).returncode != 0:
            why.append(f'{rel} is not committed (the pins must be the head\'s committed pins)')
        elif git('diff', '--quiet', 'HEAD', '--', rel).returncode != 0:
            why.append(f'{rel} differs from its commit')
    doc = load_pins(pins)
    for rel, pin in sorted(doc['files'].items()):
        why += check_file(os.path.join(REPO, rel), pin, rel, open_key=open_key)
    for rel, pin in sorted(doc.get('r2_scripts', {}).items()):        # tracker #95 second pass: F9
        p = os.path.join(REPO, rel)
        if not os.path.isfile(p) or sha256_file(p) != pin['sha256']:
            why.append(f'{rel}: differs from its pin in hashes.json (re-pin with pin_inputs.py after a reviewed change)')
    for rel in sorted(set(r2_scripts()) - set(doc.get('r2_scripts', {}))):
        why.append(f'{rel}: an R2 script without a pin in hashes.json')
    for rel in doc.get('absent', []):
        if os.path.exists(os.path.join(REPO, rel)):
            why.append(f'{rel} exists, but it was absent when the inputs were pinned')
    return why


def r2_scripts():
    """Every script of this folder, by its path from the repository root; a reviewer's probe (review-probe-*.py) is
    not an R2 script and is neither pinned nor checked (review95 finding 2, the head's decision 2)."""
    return sorted(os.path.relpath(os.path.join(HERE, f), REPO) for f in os.listdir(HERE)
                  if f.endswith('.py') and not f.startswith('review-probe-'))


def input_clean():
    """A3.2 (f) 4, S12: reasons if #92's folder is not git-clean (modified, staged or untracked files)."""
    rel = os.path.relpath(INPUT, REPO)
    r = git('status', '--porcelain', '--untracked-files=all', '--', rel)
    if r.returncode != 0:
        return [f'git status failed on {rel}']
    dirty = [ln for ln in r.stdout.splitlines() if ln.strip()]
    return [f'{rel} is not clean: {dirty[:3]}'] if dirty else []


def committed_at(word, rels):
    """Reasons unless each file is committed at `word` as it stands in the worktree and unchanged from word to HEAD."""
    why = []
    for rel in rels:
        p = os.path.join(REPO, rel)
        a, b = git('rev-parse', f'{word}:{rel}'), git('rev-parse', f'HEAD:{rel}')
        if a.returncode != 0:
            why.append(f'{rel} is not committed at --word {word}')
        elif not os.path.isfile(p) or blob_id(p) != a.stdout.strip() or b.stdout.strip() != a.stdout.strip():
            why.append(f'{rel} differs from its blob at --word {word}')
    return why


def load_module(name, filename):
    """Import a pinned module of #92's folder by path (sha256 checked first), registered as `name`."""
    p = os.path.join(INPUT, filename)
    rel = os.path.relpath(p, REPO)
    pin = load_pins()['files'].get(rel)
    if pin is None:
        raise SystemExit(f'STOP: {rel} is not pinned in hashes.json')
    got = sha256_file(p)
    if got != pin['sha256']:
        raise SystemExit(f'STOP: {rel} sha256 {got} != pinned {pin["sha256"]}')
    if name in sys.modules and getattr(sys.modules[name], '__file__', None) == p:
        return sys.modules[name]
    spec = importlib.util.spec_from_file_location(name, p)
    m = importlib.util.module_from_spec(spec)
    sys.modules[name] = m
    spec.loader.exec_module(m)
    return m
