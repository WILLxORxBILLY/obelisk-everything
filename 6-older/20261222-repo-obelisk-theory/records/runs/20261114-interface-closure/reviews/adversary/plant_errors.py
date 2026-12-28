"""Plant reviewer-chosen errors in a scratch copy of the owner's VERIFICATION/ helpers and see whether
run_all.py notices.  Writes only under reviews/adversary/plant_copy/.  tracker #226 adversary."""
import os, shutil, subprocess, sys
HERE = os.path.dirname(os.path.abspath(__file__))
SRC = os.path.join(HERE, '..', '..', 'VERIFICATION')
PY = '/Users/will/Developer/obelisk/package/.venv/bin/python'
plants = {
    'is_closed always True': ('board.py', "def is_closed(Lam, Q):\n    P = len(Q)\n", "def is_closed(Lam, Q):\n    return True\n    P = len(Q)\n"),
    'irreducible always True': ('board.py', '    return all_from(0, True) and all_from(0, False)', '    return True'),
    'radius one too small': ('board.py', '    return max(dist.values()) if len(dist) == len(members) and members else None',
                             '    return (max(dist.values()) - 1) if len(dist) == len(members) and members else None'),
    'tally weight 1/2 -> 1/3 on j': ('board.py', 'F(1, 2) * (x[1] == k)', 'F(1, 3) * (x[1] == k)'),
}
for name, (fn, old, new) in plants.items():
    dst = os.path.join(HERE, 'plant_copy')
    if os.path.exists(dst): shutil.rmtree(dst)
    shutil.copytree(SRC, dst, ignore=shutil.ignore_patterns('*.lean', '__pycache__'))
    p = os.path.join(dst, fn)
    s = open(p).read()
    assert old in s, name
    open(p, 'w').write(s.replace(old, new, 1))
    r = subprocess.run([PY, '-B', 'run_all.py', '5'], cwd=dst, capture_output=True, text=True, timeout=900)
    summary = [l for l in r.stdout.splitlines() if l.startswith(('PASS', 'FAIL', 'ALL'))]
    print(f'PLANT {name}: exit {r.returncode}; ' + ' | '.join(summary))
shutil.rmtree(os.path.join(HERE, 'plant_copy'))
