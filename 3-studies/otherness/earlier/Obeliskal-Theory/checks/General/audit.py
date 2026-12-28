"""Require axiom reports on every local theorem, including every helper."""
from pathlib import Path
import re
import subprocess
import sys
out = Path(sys.argv[1])
src = '\n'.join(f.read_text() for f in Path.cwd().glob('*.lean'))
names = ['OthernessThreshold.'+n for n in re.findall(r'^theorem (\w+)',src,re.M)]
if not names or len(names)!=len(set(names)):
    raise RuntimeError('Empty or duplicate theorem list')
a = out / 'Audit.lean'
a.write_text('import Supports\n'+''.join('#print axioms '+n+'\n' for n in sorted(names)))
s = subprocess.run(['lean','-j1','-DwarningAsError=true',str(a)],text=True,stdout=subprocess.PIPE,check=True).stdout
allowed = {'propext','Classical.choice','Quot.sound'}
reports = set()
for line in s.splitlines():
    m=re.fullmatch(r"'([^']+)' (?:depends on axioms: \[([^\]]*)\]|does not depend on any axioms)",line)
    if not m:
        raise RuntimeError('Unexpected Lean output: '+line)
    if m[2] and not set(m[2].split(', '))<=allowed:
        raise RuntimeError('Unexpected dependency: '+line)
    reports.add(m[1])
if reports!=set(names):
    raise RuntimeError('Unexpected theorem coverage')
print(s,end='')
print('Verified axiom reports for',len(reports),'local theorems.')
