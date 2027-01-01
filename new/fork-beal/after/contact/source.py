"""Check assignments, commit objects and upstream replay bytes. Execute only the two pinned, reviewed JS programs."""
import hashlib,json,re,subprocess,sys,tempfile
from pathlib import Path
H='20f037ea12ac5a8a34aeb5f2e763295319472c98'
C='32e210f90bccaf2cfb0d2fa3cc487a9ff799f61c'
A='4c81047f170bcc0ee74dfa3381156a393cdfd3c2'
J='new/joint-acquisition-frontier/'
def git(*args):return subprocess.check_output(['git','-C',sys.argv[1],*args])
def grab(pin,path):
    k=pin+':'+path
    v=git('show',k)
    manifest[k]=[len(v),hashlib.sha256(v).hexdigest()]
    return v
manifest={}
s=grab(H,J+'NEXT-JOINT-PRIMITIVE-CLOSURE-20261231.md').decode()
assert '### obl research\nLatest completed: '+A in s
p=set(re.findall('[a-f0-9]{40}',s))
heads=Path('pins.tsv').read_text().splitlines()
assert all(len(t.split())==2 for t in heads)
h=set(t.split()[0]for t in heads)
for t in p|h:
    assert git('rev-parse',t+'^{commit}').decode().strip()==t
print('handoff',H,'obl research',A,'distinct handoff IDs',len(p),'snapshot IDs',len(h))
for f in ['Seam.obl','REPORT.md']:
    assert grab(A,'new/fork-beal/after/joint/'+f)==(Path('../joint')/f).read_bytes()
for k in ['COHERENT-CONTACT-COVER','MIXED-CONTACT-CONCURRENCY']:
    s=k+'-20261231.md'
    assert grab(H,J+s)==grab(C,J+s)
    stem=k.lower()+'-replay.'
    js=grab(C,J+stem+'js')
    data=json.loads(grab(C,J+stem+'json'))
    with tempfile.TemporaryDirectory() as f:
        path=Path(f)/'upstream.js'
        path.write_bytes(js)
        assert json.loads(subprocess.check_output(['node',path],cwd=f))==data
    print(k,{x:y for x,y in data.items() if type(y)==int})
for k in ['PARENT-CONDITIONED-F18','COHERENT-PHASE-READOUT','FOUNDATIONAL-SYNTHESIS','UNPUBLISHED-THEOREM-REGISTER','ORIGINAL-CHARGE-ARC','PHASE-QUOTIENT-GAME','ROOTED-RECEIPT-COMPLETENESS']:
    grab(H,J+k+'-20261231.md')
for k in ['3c7ccfe:obl-20261223/WORDS.md','3c7ccfe:obl-20261223/DERIVATION.md','ff000d23:framework-20261223/SHARED.md',
          'a0887be:algorithm-20261223/ALGORITHM.md','2bc94076:new/relational-origin/REPORT-62.md',
          '2bc94076:new/relational-origin/REPORT-63.md','a110dfc:new/correspondences/10/Loop.md',
          '072acc81:new/hidden-return/20/checks/core.log','2dea1b93:new/hidden-return/19/LEDGER.md',
          '5bcfdd53:new/blueprint-lease/ledger.py','270b432:new/observer-composition/REPORT-42.md',
          '501948c:new/entropy-geometric-frontier-20261228/participation/README.md']:
    u,path=k.split(':')
    t,=[x for x in p|h if x.startswith(u)]
    grab(t,path)
r=json.dumps(manifest,sort_keys=True,indent=1)+'\n'
if '--write' in sys.argv:Path('objects.json').write_text(r)
assert Path('objects.json').read_text()==r
print('PASS',len(manifest),'source hashes including the pinned handoff')
