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
root='1aa2273bc7935746ea3e607b9fda0ea186966dda'
for r,f in [(root,'FULL-RESEARCH-ROUTING-20270102-0204'),('50eaba19154defe7ba0881858de4385bd964c2b1','OLDER-FOUNDATIONS-RECOVERY-20270102'),('0104408411bc282e5035de4904e2f3e1b2397687','FORGOTTEN-FRONTIERS-20270102'),('698b9e129806a8346010fb2fbdc15400f938306c','MASTER-HISTORICAL-COMPOSITION-20270101')]:
    pin(r,'new/joint-acquisition-frontier/'+f+'.md')
for line in Path('checks/upstream.tsv').read_text().splitlines():
    sha,p=line.split()
    dst={'bm7-local-certificate.json':'source/bm7.json','exact_intervals.py':'source/exact_intervals.py'}.get(Path(p).name)
    assert sha==pin(root,'2-core-and-proofs/20261222-repo-obelisk-v6/'+p,dst),p
for n,rev,fs in [(29,'00ca83bf60','01-panel 02-prices 03-writer 04-frontier 05-rigidity'),(30,'5d036dad8a','01-hidden 02-algebra 03-price 04-calibration')]:
    for f in fs.split():pin(rev,f'new/integration/report-{n}/{f}.md')
for f in ['ALGORITHM.md','joint-closure/LEDGER.md','checks/obl_eval2.py']:
    key='algorithm-20261223/'+f
    s=pin('ec84422281',key)
    if f=='ALGORITHM.md':
        def sec(r):return git('show',r+':'+key).split(b'## 4.1 The protocol')[1].split(b'## 4.2')[0]
        assert sec('ec84422281')==sec('4e55549d9')
    if f.endswith('.py'):assert s==pin('4e55549d9',key)
for f in ['27/REPORT-27.md','27/CONTACT.md','27/PEAK.md','27/COMPILER.md','27/AUDIT.md','27/atlas/index.html','23/source/Fork.md','23/source/Protocol.md','23/checks/pins.tsv']:
    pin('2c3ba5b5fc53','new/hidden-return/'+f,'../'+f)
p=Path('checks/pins.tsv')
if '--emit' in sys.argv:p.write_text(''.join(rows))
assert ''.join(rows)==p.read_text()
print(len(rows),'repository blobs including 13 direct v6 matches')
