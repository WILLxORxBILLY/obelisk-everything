"""Second look, tracker #226: the reviewer's first-round planted errors against the new suite (commit 8b1659b4),
in a scratch copy under reviews/adversary/second/plant_copy/ (deleted afterwards).  Counts failed checks and
missed planted errors per checker."""
import os, re, shutil, subprocess
HERE = os.path.dirname(os.path.abspath(__file__))
SRC = os.path.join(HERE, '..', '..', '..', 'VERIFICATION')
PY = '/Users/will/Developer/obelisk/package/.venv/bin/python'
plants = {
    'tally weight on j: 1/2 -> 1/3': ('board.py', 'F(1, 2) * (x[1] == k)', 'F(1, 3) * (x[1] == k)'),
    'is_closed always True': ('board.py', "def is_closed(Lam, Q):\n", "def is_closed(Lam, Q):\n    return True\n"),
    'irreducible always True': ('board.py', '    return all_from(0, True) and all_from(0, False)', '    return True'),
}
for name, (fn, old, new) in plants.items():
    dst = os.path.join(HERE, 'plant_copy')
    if os.path.exists(dst): shutil.rmtree(dst)
    shutil.copytree(SRC, dst, ignore=shutil.ignore_patterns('*.lean', '__pycache__'))
    p = os.path.join(dst, fn); s = open(p).read()
    if old not in s:
        print(f'PLANT {name}: target text not found'); continue
    open(p, 'w').write(s.replace(old, new, 1))
    r = subprocess.run([PY, '-B', 'run_all.py', '7'], cwd=dst, capture_output=True, text=True, timeout=1800)
    fails = sum(1 for l in r.stdout.splitlines() if '[FAIL]' in l)
    missed = sum(1 for l in r.stdout.splitlines() if '[MISSED]' in l)
    summ = [l for l in r.stdout.splitlines() if l.startswith(('PASS', 'FAIL', 'ALL'))]
    crash = 'Traceback' in r.stdout + r.stderr
    print(f'PLANT {name}: exit {r.returncode}; failed checks {fails}; missed planted errors {missed}; crash {crash}')
    for l in summ: print('    ' + l)
shutil.rmtree(os.path.join(HERE, 'plant_copy'))
