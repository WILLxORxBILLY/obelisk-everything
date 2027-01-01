"""Run from a clean extraction. No implicit downloads."""
from pathlib import Path
import os,sys,hashlib,subprocess,json,xml.etree.ElementTree as ET
if not __debug__:raise SystemExit('Use assertions')
os.chdir(Path(__file__).resolve().parent)
def run(*args):
    return subprocess.check_output(args)
def digest(b):return hashlib.sha256(b).hexdigest()
def read(n):return Path(n).read_bytes()
if '--pins' not in sys.argv:
    for r in Path('SHA256SUMS').read_text().splitlines():
        h,p=r.split('  ')
        assert digest(read(p))==h,p
    for n in ['fixed','record','extension','returns']:
        assert ET.parse(n+'.svg').getroot().tag.endswith('svg')
    assert read('index.in').replace(b'DATAHERE',read('atlas.json').strip())==read('atlas.html')
    print('PASS payload and atlas',flush=True)
pins=[r.split('\t')for r in Path('inputs.tsv').read_text().splitlines()[1:]]
assert len(pins)==95
for name,id in [('words.json','P98'),('orbit.py','S72'),('native-build.sh','S70'),('Register.md','S66')]:
    assert digest(read(name))==next(r[-1]for r in pins if r[0]==id)
if os.getenv('REPO'):
    git=['git','-C',os.environ['REPO']]
    for i,c,p,b,h in pins:
        assert run(*git,'rev-parse',c+':'+p).decode().strip()==b,i
        assert digest(run(*git,'cat-file','blob',b))==h,i
    print('PASS',len(pins),'repository sources',flush=True)
else:print('SKIP expanded repository audit')
if '--pins' in sys.argv:sys.exit(0)
for script,log in [('audit','tests'),('decode','decoder'),('receiver','receiver'),('echo','echo'),('four','four'),('native','native')]:
    cmd=[sys.executable,'-IB',script+'.py']
    if script not in ('audit','decode') and os.getenv('OBELISK'):cmd+=['--run']
    out=run(*cmd)
    assert out==read(log+'.txt') if script in ('audit','decode') or '--run' in cmd else read(log+'.txt').startswith(out)
    print('PASS',script,'native receipts'if '--run'in cmd else 'regeneration',flush=True)
if not os.getenv('OBELISK'):print('SKIP native interpreter')
if os.getenv('LEAN'):
    assert run(os.environ['LEAN'],'--trust=0','-DwarningAsError=true','Lift.lean')==read('kernel.txt')
    print('PASS 9 Lean checks')
else:print('SKIP Lean kernel')
