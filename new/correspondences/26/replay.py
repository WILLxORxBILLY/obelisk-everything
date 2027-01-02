from pathlib import Path
import hashlib,sys,os,subprocess,xml.etree.ElementTree as ET
if not __debug__:raise SystemExit("Use assertions")
os.chdir(Path(__file__).resolve().parent)
sys.path.insert(0,os.getcwd())
from display import html
def run(*args):return subprocess.check_output(args)
def read(p):return Path(p).read_bytes()
def sha(b):return hashlib.sha256(b).hexdigest()
for r in Path('SHA256SUMS').read_text().splitlines():
    h,p=r.split('  ')
    assert sha(read(p))==h,p
assert Path('atlas.html').read_text()==html()
for p in ['choice','axes','mask','closure']:
    assert ET.parse(p+'.svg').getroot().tag.endswith('svg')
assert read('Plates.pdf').startswith(b'%PDF')
pins=[r.split('\t')for r in Path('inputs.tsv').read_text().splitlines()[1:]]
assert len(pins)==299
if os.environ.get('REPO'):
    git=['git','-C',os.environ['REPO']]
    for i,c,p,b,h in pins:
        assert run(*git,'rev-parse',c+':'+p).decode().strip()==b,i
        assert sha(run(*git,'cat-file','blob',b))==h,i
    print('PASS 299 repository sources',flush=True)
else: print('SKIP repository pins')
for script in ['triad','contract','physical','boundary','deadline','native','mask','nine','split']:
    args=[sys.executable,'-IB',script+'.py']
    if script in ('native',)and os.getenv('OBELISK'):args+=['--run']
    output=run(*args)
    baseline=read(script+'.txt')
    if script in ('native',)and '--run'not in args:
        baseline=b''.join(r for r in baseline.splitlines(True)if b'Rust' not in r)
        print('SKIP native execution')
    assert output==baseline,script
    print('PASS',script,flush=True)
if os.getenv('LEAN'):
    assert run(os.environ['LEAN'],'--trust=0','-DwarningAsError=true','Fixed.lean')==read('lean.txt')
    print('PASS Lean five audited declarations',flush=True)
else:print('SKIP Lean')
if os.getenv('V6'):
    for name,digest in [('THEORY.md','adcf9ff595bfb018a6445786962c87174eeb632c52d273849f8d38a373c16e85'),('OPEN.md','8be6aec1ad94e392bf4a9fc36a2a5388463b51f746872bda8fb11c2505c8d5d4')]:
        assert sha(read(Path(os.environ['V6'])/name))==digest
    print('PASS both v6 pins')
else:print('SKIP external v6 sources')
if os.getenv('PAPERS'):
    for row in Path('prior.tsv').read_text().splitlines():
        a,h=row.split('\t')
        assert sha(read(Path(os.environ['PAPERS'])/(a.split('v')[0]+'.pdf')))==h,a
    print('PASS Bravyi and Navascues PDF byte digests')
else:print('SKIP external arXiv files')
