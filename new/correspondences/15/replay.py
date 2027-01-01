from pathlib import Path
import sys,os,tempfile,subprocess,hashlib,json
import xml.etree.ElementTree as ET
root=Path(__file__).resolve().parent
os.chdir(root)
if not __debug__:raise RuntimeError('assertions required')
def digest(b):return hashlib.sha256(b).hexdigest()
def run(*args):return subprocess.check_output(args)
env=os.environ
py=[sys.executable,'-IB']
def check(log,*args):
    assert run(*args)==Path(log).read_bytes(),log
    print('PASS',log,flush=True)
if Path('SHA256SUMS').exists():
    for l in Path('SHA256SUMS').read_text().splitlines():
        d,p=l.split('  ',1);assert digest(Path(p).read_bytes())==d,p
for p in ['receipt.svg','map.svg','triangle.svg']:assert ET.parse(p).getroot().get('aria-label')
assert run(*py,'plates.py').strip()==b'PASS plates and embedded data'
for key in ['physical','rank','rivals','split','native']:check(key+'.txt',*py,key+'.py')
check('swift.txt',*py,'checkcore.py')
if env.get('CORE'):check('smoke.log',*py,'smoke.py',env['CORE'])
if env.get('OBELISK'):check('native.txt',*py,'native.py',env['OBELISK'])
if env.get('LEAN'):
    check('kernel.txt',env['LEAN'],'--trust=0','-DwarningAsError=true','Contact.lean')
    check('negative.txt',*py,'negative.py',env['LEAN'])
if env.get('CXX'):
    with tempfile.TemporaryDirectory() as d:
        dest=d+'/search'
        run(env['CXX'],'-std=c++17','-O3','search.cpp','-o',dest)
        out=subprocess.check_output([dest,'600'],input=Path('requests.txt').read_bytes())
        assert out==Path('charts.txt').read_bytes()
        print('PASS witness generation')
if env.get('BROWSER'):check('browser.txt',*py,'browser.py')
rows=[r.split('\t') for r in Path('inputs.tsv').read_text().splitlines()]
assert len(rows)==80
for k,store,h,p,b,d in rows:
    if k in ('s1','s2','s3','s8','s9','s10','14/core.py'):
        assert digest(Path(Path(p).name).read_bytes())==d,p
    if env.get('REPO'):
        repo=['git','-C',env['REPO']]
        cmd=['git','--git-dir='+env['BLOBS']] if store=='peer' and env.get('BLOBS') else repo
        assert run(*repo,'rev-parse',h+':'+p).decode().strip()==b,p
        assert digest(run(*cmd,'cat-file','blob',b))==d,p
if env.get('REPO'):print('PASS 80 source pins')
for k in ['CORE','OBELISK','LEAN','REPO','CXX','BROWSER']:
    if not env.get(k):print('SKIP optional',k)
