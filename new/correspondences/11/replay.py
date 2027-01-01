from pathlib import Path
import os,sys,json,subprocess,hashlib,tempfile
import xml.etree.ElementTree as ET
os.chdir(Path(__file__).resolve().parent)
sys.path.insert(0,str(Path.cwd()))
env=os.environ
def sha(b):return hashlib.sha256(b).hexdigest()
def run(*cmd):return subprocess.check_output(cmd)
def log(name,*cmd):
    b=run(*cmd)
    if '--record' in sys.argv:Path(name+'.txt').write_bytes(b)
    assert b==Path(name+'.txt').read_bytes(),name
    print('PASS',name,flush=True)
if not __debug__:raise RuntimeError('assertions required')
if Path('SHA256SUMS').exists():
    for l in Path('SHA256SUMS').read_text().splitlines():
        h,p=l.split('  ',1);assert sha(Path(p).read_bytes())==h,p
    print('PASS manifest')
for name in ['square','carrier','price','graph']:
    assert ET.parse(name+'.svg').getroot().get('aria-label')
assert Path('trace.txt').read_text().strip() in Path('atlas.html').read_text()
assert all(len(Path(p+'.tsv').read_text().splitlines())==39 for p in ['heads','updates','final-heads'])
py=[sys.executable,'-IB']
for name in ('six','sections','fibres','square','decide','census','axes','native','lift','transport'):
    log(name,*py,name+'.py')
if env.get('OBELISK'):
    for name in ('axes','native','lift','transport'):
        log(name+'-run',*py,name+'.py',env['OBELISK'])
if env.get('LEAN'):
    log('kernel',env['LEAN'],'--trust=0','-DwarningAsError=true','Carrier.lean')
if env.get('REPO'):
    repo=['git','-C',env['REPO']]
    pins={}
    rows=Path('inputs.tsv').read_text().splitlines()
    for l in rows:
        key,store,h,p,b,d=l.split('\t')
        cmd=['git','--git-dir='+env['BLOBS']] if store=='peer' and env.get('BLOBS') else repo
        assert run(*repo,'rev-parse',h+':'+p).decode().strip()==b,p
        raw=run(*cmd,'cat-file','blob',b)
        assert sha(raw)==d,p
        if key.startswith(('geom','ent','orig','j','c')):pins[key]=raw
    assert len(rows)==418
    print('PASS 418 path and content pins')
    from fibres import trace,forms
    D=json.loads(pins['ent1'])
    assert Path('trace.txt').read_text().strip()==json.loads(pins['geom1'])['trace']==''.join(map(str,D['t']))
    assert pins['c47']==Path('inherited.py').read_bytes()
    for n in (6,8):
        lines=pins['orig'+str(int(n==8))].decode().splitlines()
        assert lines[:4]==Path(f'Header{n}.txt').read_text().splitlines()
        mat=json.loads(lines[2].split('=')[1])
        assert [sum(x<<j for j,x in enumerate(row[3:3+n])) for row in mat[3:3+n]]==forms[n]==D['B' if n==6 else 'H']
        X,h=trace(n)
        assert X==D['X' if n==6 else 'X8']
        assert h==D['h']==json.loads(pins['geom0'])['sign']
    print('PASS original headers and upstream phases')
    if env.get('NODE'):
        with tempfile.TemporaryDirectory() as tmp:
            for j,k in [('j3','j4'),('j5','j6'),('c29','c30'),('c31','c32')]:
                p=Path(tmp)/'peer.js';p.write_bytes(pins[j])
                assert json.loads(run(env['NODE'],str(p)))==json.loads(pins[k])
            print('PASS all four joint replays')
for key in ('LEAN','OBELISK','REPO'):
    if not env.get(key):print('SKIP optional',key)
if not (env.get('NODE') and env.get('REPO')):print('SKIP optional joint JS checks')
