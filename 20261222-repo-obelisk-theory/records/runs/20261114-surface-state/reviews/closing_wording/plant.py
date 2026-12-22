"""Plant errors in copies of VERIFICATION (closing wording review, tracker #226). Never edits originals."""
import shutil, subprocess, sys, os
HERE = os.path.dirname(os.path.abspath(__file__))
SRC = os.path.join(HERE, '..', '..', 'VERIFICATION')
PY = sys.executable
plants = [
  ('P1_sides_drop_hypothesis', 'check_sides_apart.py',
   "        if not without_hypothesis and rank(W + [lam[x]], m) != rW:",
   "        if False and rank(W + [lam[x]], m) != rW:"),
  ('P2_sides_F_names_moves_onto_surface', 'check_sides_apart.py',
   "    return {(x, y) for (x, lab, y) in V if {side(x), side(y)} == {'S', 'I'}}",
   "    return {(x, y) for (x, lab, y) in V if side(y) == 'S'}"),
  ('P3_trade_surface_pace_Qj', 'check_trade_and_answer.py',
   "            return k0 + P[j] + Q[j + 1]\n",
   "            return k0 + P[j] + (Q[j] if j >= 1 else 0)\n"),
  ('P4_trade_axis_accepts_n3', 'check_trade_and_answer.py',
   "    for n in range(4, NMAX + 1):\n        for name, rho, t in ring_counts:",
   "    for n in range(3, NMAX + 1):\n        for name, rho, t in ring_counts:"),
  ('P5_trade_offsurface_pace_shift', 'check_trade_and_answer.py',
   "        if i == j + 1:\n            return k0 - th[j]",
   "        if i == j + 1:\n            return k0 + th[j]"),
]
for name, f, old, new in plants:
    d = os.path.join(HERE, 'plants', name)
    if os.path.exists(d): shutil.rmtree(d)
    shutil.copytree(SRC, d)
    p = os.path.join(d, f)
    s = open(p).read()
    assert s.count(old) == 1, (name, s.count(old))
    open(p, 'w').write(s.replace(old, new))
    r = subprocess.run([PY, '-B', f, '6'], cwd=d, capture_output=True, text=True)
    fails = [l for l in r.stdout.splitlines() if 'FAIL' in l or 'NOT CAUGHT' in l.upper()]
    last = [l for l in r.stdout.splitlines() if l.strip()][-1] if r.stdout.strip() else r.stderr[-300:]
    print(f"{name}: exit {r.returncode}; {last}")
    for l in fails[:4]: print('    ', l[:200])
