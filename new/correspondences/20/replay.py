from pathlib import Path
import json,hashlib,sys,os,subprocess,struct,xml.etree.ElementTree as ET
from collections import Counter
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
for p in ['transfer','twins','scanner','signal']:
    assert ET.parse(p+'.svg').getroot().tag.endswith('svg')
assert read('Plates.pdf').startswith(b'%PDF')
pins=[r.split('\t')for r in Path('inputs.tsv').read_text().splitlines()[1:]]
assert len(pins)==180
for i in ('R39','R40','R41','R42','R47'):
    _,c,p,b,h=next(r for r in pins if r[0]==i)
    assert sha(read(Path(p).name))==h
print('PASS local pins, archive and figures',flush=True)
if os.environ.get('REPO'):
    git=['git','-C',os.environ['REPO']]
    for i,c,p,b,h in pins:
        assert run(*git,'rev-parse',c+':'+p).decode().strip()==b,i
        assert sha(run(*git,'cat-file','blob',b))==h,i
    print('PASS 180 repository sources',flush=True)
else:print('SKIP expanded Git audit')
def mesh():
    a=read('Scan.stl');n=struct.unpack_from('<I',a,80)[0]
    assert len(a)==84+50*n
    edges=Counter();points=set()
    for j in range(n):
        v=[struct.unpack_from('<fff',a,96+50*j+12*k)for k in range(3)]
        assert len(set(v))==3
        points.update(v)
        for x,y in zip(v,v[1:]+v[:1]):edges[x,y]+=1
    assert all(k==1 and edges[y,x]==1 for (x,y),k in edges.items())
    assert len(points)-len(edges)//2+n==2-2*17
    print('PASS closed oriented mesh, Euler characteristic -32, triangles',n,flush=True)
mesh()
for script in ['engine','pages','native','contour','bill','necklace','scanner','ingress','service']:
    args=[sys.executable,'-IB',script+'.py']
    if script in ('native',)and os.getenv('OBELISK'):args+=['--run']
    output=run(*args)
    baseline=read(script+'.txt')
    if script in ('native',)and '--run'not in args:
        baseline=b''.join(r for r in baseline.splitlines(True)if not r.startswith(b'Rust'))
        print('SKIP native execution')
    assert output==baseline,script
    print('PASS',script,flush=True)
if os.getenv('LEAN'):
    assert run(os.environ['LEAN'],'--trust=0','-DwarningAsError=true','Transfer.lean')==read('lean.txt')
    print('PASS Lean 6 declarations',flush=True)
else:print('SKIP Lean')
if os.getenv('CAD'):
    assert run(sys.executable,'-IB','card.py')==read('card.txt')
    print('PASS STEP reimport')
else:print('SKIP CAD kernel')
if os.getenv('V6'):
    for name,digest in [('THEORY.md','adcf9ff595bfb018a6445786962c87174eeb632c52d273849f8d38a373c16e85'),('OPEN.md','8be6aec1ad94e392bf4a9fc36a2a5388463b51f746872bda8fb11c2505c8d5d4')]:
        assert sha(read(Path(os.environ['V6'])/name))==digest
    print('PASS both v6 pins')
else:print('SKIP external v6 sources')
