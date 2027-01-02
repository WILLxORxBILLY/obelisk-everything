"""tracker #92: step 0c of #91 PROTOCOL.md v1.7 §6: rerun #88's test_stepclass88.py (45 tests) and repro88.py
(45 of 45 recorded results) in this checkout against the pinned module hash; every output goes to this run's
folder (step0c/), none to #88's (the head's instruction). #88's files are read, not edited: repro88.py is
executed as a module and only its output folder (its global HERE, read by main() when it writes
repro88-results.json) is pointed here before main() runs; bytecode writing is off so no __pycache__ lands in #88's
folder. No reader call.
Run: python3 -I step0c.py   (about three minutes)
tracker #92
"""
import contextlib
import datetime
import hashlib
import importlib.util
import io
import json
import os
import subprocess
import sys
import time

sys.dont_write_bytecode = True
HERE = os.path.dirname(os.path.abspath(__file__))
OUT = os.path.join(HERE, 'step0c')
S88 = os.path.join(os.path.dirname(HERE), '20261028-step-classing')
PIN = {'stepclass88.py': '96b93c650566d1f519449ca7928a498c7d8eb994d9d40740229ee82ddfcbb9d6'}
TEST_SHA_PREFIX = '4368a9f45aef'
VENV_PY = os.path.expanduser('~/.venvs/obelisk/bin/python')


def sha(p):
    return hashlib.sha256(open(p, 'rb').read()).hexdigest()


def stamp():
    return datetime.datetime.now(datetime.timezone.utc).strftime('%Y-%m-%dT%H:%M:%SZ')


def main():
    os.makedirs(OUT, exist_ok=True)
    rep = {'tracker': '#92', 'started': stamp(), 'hashes': {}}
    for f in ('stepclass88.py', 'test_stepclass88.py', 'repro88.py', 'dryrun88.py'):
        rep['hashes'][f] = sha(os.path.join(S88, f))
    ok_hash = rep['hashes']['stepclass88.py'] == PIN['stepclass88.py'] and \
        rep['hashes']['test_stepclass88.py'].startswith(TEST_SHA_PREFIX)
    rep['module_hash_ok'] = ok_hash
    if not ok_hash:
        rep['stop'] = 'pinned hash mismatch'
        json.dump(rep, open(os.path.join(OUT, 'step0c.json'), 'w'), indent=1)
        print('STOP: pinned hash mismatch', rep['hashes'])
        return 1
    # 1. #88's tests
    env = dict(os.environ, PYTHONDONTWRITEBYTECODE='1')
    t0 = time.time()
    p = subprocess.run([VENV_PY, '-m', 'pytest', S88, '-q', '-p', 'no:cacheprovider'], cwd=OUT, env=env,
                       capture_output=True, text=True)
    open(os.path.join(OUT, 'pytest88-rerun-output.txt'), 'w').write(
        p.stdout + p.stderr + f'\nexit {p.returncode}; {time.time() - t0:.1f} s; end {stamp()}\n')
    rep['pytest_exit'] = p.returncode
    rep['pytest_summary'] = (p.stdout.strip().splitlines() or [''])[-1]
    # 2. repro88, outputs redirected to OUT
    sys.path.insert(0, S88)
    spec = importlib.util.spec_from_file_location('repro88', os.path.join(S88, 'repro88.py'))
    m = importlib.util.module_from_spec(spec)
    sys.modules['repro88'] = m
    spec.loader.exec_module(m)
    if sha(m.sc.__file__) != PIN['stepclass88.py']:
        print('STOP: repro88 loaded another stepclass88')
        return 1
    m.HERE = OUT
    buf = io.StringIO()
    t0 = time.time()
    with contextlib.redirect_stdout(buf):
        res = m.main()
    open(os.path.join(OUT, 'repro88-rerun-output.txt'), 'w').write(
        buf.getvalue() + f'\n{time.time() - t0:.1f} s; end {stamp()}\n')
    bad = [k for k, v in res.items() if not v]
    rep['repro'] = {'n': len(res), 'reproduced': len(res) - len(bad), 'failed': bad}
    rep['reproduction'] = res
    rep['pass'] = p.returncode == 0 and '45 passed' in rep['pytest_summary'] and not bad and len(res) == 45
    rep['ended'] = stamp()
    json.dump(rep, open(os.path.join(OUT, 'step0c.json'), 'w'), indent=1)
    print(f"step 0c: pytest {rep['pytest_summary']!r} (exit {p.returncode}); repro88 {len(res) - len(bad)} of "
          f"{len(res)}; {'PASS' if rep['pass'] else 'STOP'}")
    return 0 if rep['pass'] else 1


if __name__ == '__main__':
    sys.exit(main())
