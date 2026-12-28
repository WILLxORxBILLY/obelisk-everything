"""Comment-only check for a Lean change (agent-written, 2026-11-10, TC-036 Lean notes).

Usage: comment_only_check.py OLD_DIR NEW_DIR [names...]
For every .lean file that differs between OLD_DIR and NEW_DIR:
  (1) hunk check: every line removed from OLD and every line added in NEW, in every changed hunk of
      a line diff, lies wholly inside a comment or docstring (or is blank) in its own file;
  (2) code check: the code with all comments and docstrings removed is the same token sequence.
Exit 0 iff both hold for every file."""
import sys, os, difflib, glob
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from strip import strip

def comment_mask(src):
    code = strip(src).split('\n')
    return [c.strip() == '' for c in code]

old_dir, new_dir = sys.argv[1], sys.argv[2]
names = sys.argv[3:] or sorted(os.path.basename(f) for f in glob.glob(new_dir + '/*.lean'))
bad = 0; changed = 0; hunks_total = 0
for n in names:
    a = open(os.path.join(old_dir, n)).read() if os.path.exists(os.path.join(old_dir, n)) else ''
    b = open(os.path.join(new_dir, n)).read()
    if a == b:
        continue
    changed += 1
    A, B = a.split('\n'), b.split('\n')
    ma, mb = comment_mask(a), comment_mask(b)
    sm = difflib.SequenceMatcher(None, A, B, autojunk=False)
    hk = 0; hbad = []
    for tag, i1, i2, j1, j2 in sm.get_opcodes():
        if tag == 'equal':
            continue
        hk += 1
        ok = all(ma[i] for i in range(i1, i2)) and all(mb[j] for j in range(j1, j2))
        if not ok:
            hbad.append((tag, i1 + 1, i2, j1 + 1, j2))
    toks_ok = strip(a).split() == strip(b).split()
    hunks_total += hk
    status = 'OK' if (not hbad and toks_ok) else 'FAIL'
    if status == 'FAIL':
        bad += 1
    print(f"{n:28s} hunks {hk:3d}  hunk-check {'pass' if not hbad else 'FAIL '+str(hbad[:3])}  "
          f"code-tokens {'identical' if toks_ok else 'DIFFER'}  {status}")
print(f"files changed: {changed}; hunks: {hunks_total}; failing files: {bad}")
sys.exit(1 if bad else 0)
