"""Verify pinned definitions, origin tables and archive members before evaluation."""
import sys,hashlib,json,subprocess,io,zipfile
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from search import save
repo=sys.argv[1]
refs={'A':'0915b42525b9813d12ab2dc58effe1f08fc95a93','A2':'6ada58e91a7b0c9b9e83351e1808f03d4d7f56a4',
      'parent':'b2f02922558bfaf4bf1c8ac11f0aa12c6337d578','B':'c1f933a5861ad81c6aa9864153a18506f087e9bc',
      'E':'bc825ccfdf9ec7c90484b1b83bf0a92663ba313a','B2':'5a8f616930531aa8a045c90148ec1ff682c5fbce',
      'E2':'2f3426e253fb7faebafe845ef939bb708744d5f1','E3':'a371bc595e468585fbe35d7f7910b2ba26c703b6'}
out={}
def record(k,b):
    out[k]=dict(bytes=len(b),sha256=hashlib.sha256(b).hexdigest())
    return b
def load(pin,path):
    k=refs[pin]+':'+path
    return record(k,subprocess.check_output(['git','-C',repo,'show',k]))
s='algorithm-20261223/'
a,b=(load(p,s+'ALGORITHM.md') for p in ('A','A2'))
for i in ['2.1','2.2','2.3','2.4','4.1']:
    def sec(p):
        return p.split(('## '+i+' ').encode(),1)[1].split(b'\n## ',1)[0]
    assert sec(a)==sec(b)
load('A',s+'joint-closure/LEDGER.md')
f=load('parent','5-conversations/20261223-drive-recovery-syntheses/Codex-Obelisk-all-recoverable-breakthrough-passages-20261222.zip')
with zipfile.ZipFile(io.BytesIO(f))as z:
    for id in ['1d550a35ee745fa0','5223b259ffaf4073']:
        path,=[k for k in z.namelist() if id in k]
        record(path,z.read(path))
        assert out[path]['sha256'].startswith(id)
for path in ['REPORT.md','origin.json']:
    assert load('parent','new/fork-beal/after/joint/'+path)==(Path('../joint')/path).read_bytes()
load('parent','1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md')
load('B','new/blueprint-transfer/REPORT-24.md')
prefix='new/blueprint-derive/'
for path in ['core/README.md','evidence/build.log','contract.json']:
    v=load('B2',prefix+path)
assert sorted(json.loads(v)['cases'])==[x['word']for x in json.loads(Path('transfer/data.json').read_text())['rows']]
for name in ['Finite','Wire','Sign']:
    assert load('B2',prefix+'core/upstream/'+name+'.swift')==load('parent','3-studies/apps-and-tools/earlier/obelisk-core/Sources/'+name+'.swift')
root='new/entropy-geometric-frontier-20261228/'
for path in ['README','Charge','Labels','Equilibrium','growth/Growth']:
    load('E',root+'rollback/'+path+'.md')
for path in ['e6/E6','hinge/Hinge','lean/Lean']:load('E2',root+'centre/'+path+'.md')
for path in ['Law','Pulse','Waits','lean/Lean']:load('E3',root+'centre/'+path+'.md')
assert load('E2',root+'centre/e6/front.json')==Path('front.json').read_bytes()
refs.update(B3='89b0c458b87620048ef282efb66c466da6ee318d',E4='347f9d2ee272213deb9ced37c97aefb6d76c49f2')
load('B3',prefix+'REPORT-25.md')
assert load('B3',prefix+'contract.json')==v
load('E4',root+'centre/README.md')
assert load('E4',root+'centre/e6/front.json')==Path('front.json').read_bytes()
save('sources.json',out)
print(len(out),'pinned sources including 2 archive members')
print('Matched §§2.1–2.4 and §4.1, original Core, Report 19, Blueprint 25 word support and Entropy 42a public record')
