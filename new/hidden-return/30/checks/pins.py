"""Optional remote object readback in a checkout with the named commits."""
from pathlib import Path
import subprocess,sys,hashlib
def git(*args):return subprocess.check_output(['git',*args],cwd='../../..')
rows=[]
def pin(r,path,copy=None):
    rev=git('rev-parse',r+'^{commit}').decode().strip()
    sha=git('rev-parse',rev+':'+path).decode().strip()
    b=git('show',sha)
    rows.append(f'{rev} {sha} {hashlib.sha256(b).hexdigest()} {path}\n')
    if copy:assert b==Path(copy).read_bytes()
    return sha
base='3ebc28de5c24f4581dfcb16e92ba5a586319f682'
for f in ['28/rigidity.py','23/source/Protocol.md','23/source/obl_eval2.py']+['29/'+p for p in ['REPORT-29.md','RELEASE.md','CELLS.md','TRANSFER.md','AUDIT.md','ACTIONS.md','SPLIT.md','HANDOFF.md','native/Port.obl','timebank.py','source.py','cells.py','data/deadline.json','checks/pins.tsv','atlas/index.html']]:
    pin(base,'new/hidden-return/'+f,'../'+f)
for r,f in [('1fc2e4918','integration/report-31/README'),('1fc2e4918','integration/report-32/README'),
 ('1fc2e4918','integration/report-32/06-ledger'),('b70491742','entropy-geometric-frontier-20261228/contact51/Handoff'),
 ('b28cc1fd5','observer-composition/encounter/taps/README'),('3a7368773','master-unification/reference/DYNAMISM'),
 ('03e2c2557','protected-realization/device/pilot/README'),('749973e64','joint-acquisition-frontier/core-concordance-v1/MOVING-ATLAS-THEOREM')]:
    pin(r,'new/'+f+'.md')
pin('e5cac119df','algorithm-20261223/ALGORITHM.md')
p=Path('checks/pins.tsv')
if '--emit' in sys.argv:p.write_text(''.join(rows))
assert ''.join(rows)==p.read_text()
print(len(rows),'source objects match')
