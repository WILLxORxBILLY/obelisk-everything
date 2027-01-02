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
a='new/joint-acquisition-frontier/'
pin(root,a+'FULL-RESEARCH-ROUTING-20270102-0204.md')
sup='749973e6447c9ebb7b4337511f29acb87ca19909'
for k in ['CORE-CONCORDANCE-PRIORITY-20270102','core-concordance-v1/PROOF','core-concordance-v1/MOVING-ATLAS-THEOREM']:
    pin(sup,a+k+'.md')
for f in ['05-reference','06-handoff','03-price']:
    pin('e37c88049','new/integration/report-30/'+f+'.md')
for f in ['01-panel','02-prices','03-writer','04-frontier','05-rigidity']:
    pin('00ca83bf60','new/integration/report-29/'+f+'.md')
for r,f in [
 ('5c6077d23','new/observer-composition/REPORT-49.md'),
 ('48219c6e9','new/relational-origin/HANDOFF-88.md'),
 ('455724bf9','new/future-descent/Proof.md'),
 ('b9d8b1a94','new/master-unification/quaternion/README.md'),
 ('7d75c6f61','new/blueprint-demand33/README.md'),
 ('eca20e7e9','framework-20261223/closure/PRIMITIVE-CLOSURE-AUDIT.md'),
 ('c7b57f1e0','framework-20261223/closure/minus/README.md'),
 ('8ab481bad','deep-pass-20261222/candidates-20270101/HANDOFF-TO-LANES.md'),
 ('d92abba426','recovery-20261228/reports/Codex-midnight-to-morning-breakthrough-chain.md'),
 ('e751ea6e1','1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md')
]:
    pin(r,f)
for f in ['ALGORITHM.md','checks/obl_eval2.py']:
    key='algorithm-20261223/'+f
    s=pin('ec84422281',key)
    if f=='ALGORITHM.md':
        pin('e5cac119df',key)
        def sec(r):return git('show',r+':'+key).split(b'## 4.1 The protocol')[1].split(b'## 4.2')[0]
        assert sec('ec84422281')==sec('e5cac119df')
    else:assert s==pin('e5cac119df',key,'../23/source/obl_eval2.py')
for f in ['28/REPORT-28.md','28/PORTS.md','28/rigidity.py','28/atlas/index.html','28/checks/pins.tsv','23/source/Fork.md','23/source/Protocol.md']:
    pin('62d19985204e','new/hidden-return/'+f,'../'+f)
p=Path('checks/pins.tsv')
if '--emit' in sys.argv:p.write_text(''.join(rows))
assert ''.join(rows)==p.read_text()
print(len(rows),'pinned sources match')
