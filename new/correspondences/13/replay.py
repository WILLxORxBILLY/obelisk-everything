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
for name in ['interval','diagnosis','carrier']:
    assert ET.parse(name+'.svg').getroot().get('aria-label')
py=[sys.executable,'-IB']
assert run(*py,"atlas.py").strip()==b"PASS atlas data"
for name in ('carrier','compose','interval','repair','native','borrow','decoder'):
    log(name,*py,name+'.py')
if env.get('OBELISK'):
    for name in ('native','borrow','decoder'):
        log(name+'-run',*py,name+'.py',env['OBELISK'])
if env.get('LEAN'):
    log('kernel',env['LEAN'],'--trust=0','-DwarningAsError=true','Return.lean')
rows=[l.split('\t') for l in Path('inputs.tsv').read_text().splitlines()]
assert len(rows)==77
for key,store,h,p,b,d in rows:
    if key in ('g4','g5','g26'):assert sha(Path(Path(p).name).read_bytes())==d
    if key=='g25':gate=d
    if env.get('REPO'):
        repo=['git','-C',env['REPO']]
        cmd=['git','--git-dir='+env['BLOBS']] if store=='peer' and env.get('BLOBS') else repo
        assert run(*repo,'rev-parse',h+':'+p).decode().strip()==b,p
        assert sha(run(*cmd,'cat-file','blob',b))==d,p
        if key=='g27':assert Path('peer-fault.js').read_bytes()==b''.join(run(*cmd,'cat-file','blob',b).splitlines(True)[33:55])
if env.get('REPO'):print('PASS 77 source pins')
if env.get('NODE'):
    for p,d in [('eight-to-gate',gate),('original-eight-terminal-witness','fcea368c11b758998b061b66924de9360720f09e9d31e5e2d4d5b809894a8620')]:
        assert sha(run(env['NODE'],p+'-replay-20270101.js'))==d,p
        print('PASS upstream',p)
    log('peer-fault',env['NODE'],'peer-fault.js')
for key in ('OBELISK','LEAN','REPO','NODE'):
    if not env.get(key):print('SKIP optional',key)
