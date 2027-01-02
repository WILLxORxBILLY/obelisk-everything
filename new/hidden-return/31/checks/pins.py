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
base='62c8b35e15848c4edee39acc6d347e455d643f04'
for f in ['28/rigidity.py','23/source/Protocol.md','23/source/obl_eval2.py','29/native/Port.obl','29/CELLS.md','29/TRANSFER.md','29/RELEASE.md']+['30/'+s for s in ('data/lift.json','data/carrier.json','atlas/index.html','viewer.html','plates.py','REPORT-30.md','SHORT.md','ONE.md','WEYL.md','AUDIT.md','HANDOFF.md','LEDGER.md','checks/pins.tsv','checks/fixture.py','checks/cert.sh','checks/native.py','checks/core.sh')]:
    pin(base,'new/hidden-return/'+f,'../'+f)
pin('e5cac119df','algorithm-20261223/ALGORITHM.md')
p=Path('checks/pins.tsv')
if '--emit' in sys.argv:p.write_text(''.join(rows))
assert ''.join(rows)==p.read_text()
print(len(rows),'source objects match')
