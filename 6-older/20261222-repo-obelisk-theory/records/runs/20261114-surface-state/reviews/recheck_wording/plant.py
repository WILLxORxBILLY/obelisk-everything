"""Plant errors in copies of VERIFICATION and run the copied check_whole_board.py / run_all.py. tracker #226 recheck."""
import shutil, subprocess, sys, os
SRC = os.path.abspath(os.path.join(os.path.dirname(__file__), '..', '..', 'VERIFICATION'))
PY = '/Users/will/Developer/obelisk/package/.venv/bin/python'
HERE = os.path.dirname(os.path.abspath(__file__))
plants = {
 # P1: S14 family fixes the surface cell's share (share generators dropped)
 'P1_s14_share_fixed': ('check_whole_board.py', "    if error != 'no_share':\n        for k in range(n - 1):",
                        "    if False:\n        for k in range(n - 1):"),
 # P2: S13 family lets the up rate of the row index depend on the side of the diagonal
 'P2_s13_side': ('check_whole_board.py',
     "        gens.append([F(1) if (lab == 'i-' and x[0] == i) else F(0) for (x, lab, y) in V])\n    for j in range(n - 1):",
     "        gens.append([F(1) if (lab == 'i-' and x[0] == i) else F(0) for (x, lab, y) in V])\n"
     "    for i in range(n - 1):\n        gens.append([F(1) if (lab == 'i+' and x[0] == i and x[0] < x[1]) else F(0) for (x, lab, y) in V])\n"
     "    for j in range(n - 1):"),
 # P3: S14 one contact number shared by both sides (instead of one on each side)
 'P3_s14_one_contact': ('check_whole_board.py',
     "    for t in range(n - 1):\n        gens.append(vec(lambda x, lab, t=t: 1 if (x == (t, t + 1) and lab in ('j-', 'i+')) else 0))\n",
     ""),
 # P4: the lumped count with an uneven split in the solver's reading
 'P4_uneven_T': ('probe_two_sides.py', "    two = [[(a + b) / 2 for a, b in zip(rows[k], cols[k])] for k in range(n)]",
                 "    two = [[(a + 2 * b) / 3 for a, b in zip(rows[k], cols[k])] for k in range(n)]"),
}
for name, (fn, old, new) in plants.items():
    d = os.path.join(HERE, 'plants', name)
    shutil.copytree(SRC, d)
    p = os.path.join(d, fn)
    s = open(p).read()
    assert s.count(old) == 1, (name, s.count(old))
    open(p, 'w').write(s.replace(old, new))
    r = subprocess.run([PY, '-B', 'check_whole_board.py', '6'], cwd=d, capture_output=True, text=True)
    fails = [l for l in r.stdout.splitlines() if 'FAIL' in l or 'NOT CAUGHT' in l.upper() or 'not caught' in l]
    last = [l for l in r.stdout.splitlines() if l.strip()][-1] if r.stdout.strip() else r.stderr[-300:]
    print(f"{name}: exit {r.returncode}; {last}")
    for l in fails[:4]: print("    ", l[:200])
    r2 = subprocess.run([PY, '-B', 'run_all.py', '6'], cwd=d, capture_output=True, text=True)
    print(f"    run_all.py 6 in the copy: exit {r2.returncode}; {r2.stdout.strip().splitlines()[-1]}")
