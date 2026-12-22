"""tracker #94 recheck probe (starscream): is A3.9 (a)'s guard satisfiable by an ordinary in-force commit?
Text only, no call. Takes PROTOCOL.md at a given commit (default 6f8eb17), makes the head's one-line edit in a
scratch copy, and checks guard conditions 1-2 and the in-force line test on the result."""
import subprocess, sys, difflib
C = sys.argv[1] if len(sys.argv) > 1 else '6f8eb17'
P = 'records/runs/20261028-first-real-check/PROTOCOL.md'
LINE = 'AMENDMENT v3.0 STATUS: IN FORCE (tracker #94)'
txt = subprocess.run(['git', 'show', f'{C}:{P}'], capture_output=True, text=True, check=True).stdout
def section(t):
    L = t.split('\n'); i = next(k for k, x in enumerate(L) if x.startswith('## Amendment v3.0'))
    return L[i:]
def first_block_line(sec):
    j = next(k for k, x in enumerate(sec) if x.strip() == '```text'); return j + 1, sec[j + 1]
par = section(txt); j, old = first_block_line(par)
new = list(par); new[j] = LINE
print('parent first block line starts NOT IN FORCE:', old.startswith('AMENDMENT v3.0 STATUS: NOT IN FORCE'))
print('in-force test on parent (exact first line):', old == LINE, '| "IN FORCE" substring in parent line:', 'IN FORCE' in old)
print('in-force test on edited:', first_block_line(new)[1] == LINE)
d = [x for x in difflib.unified_diff(par, new, lineterm='', n=0) if x.startswith(('+', '-')) and not x.startswith(('+++', '---'))]
print('lines differing parent -> edited:', len(d), '(expect 2: one removed, one added)')
print('exact line on a line of its own elsewhere in the edited file:',
      sum(1 for x in txt.split('\n') if x == LINE), '(parent; expect 0)')
print('line after the replaced one reads:', repr(new[j + 1][:60]))
