from pathlib import Path
import os,sys,json,subprocess,hashlib,tempfile
import xml.etree.ElementTree as ET
os.chdir(Path(__file__).resolve().parent)
sys.path.insert(0,str(Path.cwd()))
env=os.environ
def sha(b):return hashlib.sha256(b).hexdigest()
def run(*cmd):return subprocess.check_output(cmd)
def log(name,*cmd):
    if run(*cmd)!=Path(name+'.txt').read_bytes():raise ValueError(name)
    print('PASS',name,flush=True)
def tsv(name):return [s.split('\t') for s in Path(name+'.tsv').read_text().splitlines()]
if not __debug__:raise RuntimeError('assertions required')
if Path('SHA256SUMS').exists():
    for l in Path('SHA256SUMS').read_text().splitlines():
        h,p=l.split('  ',1);assert sha(Path(p).read_bytes())==h,p
    print('PASS manifest')
for name in ['loop','reference','ports','contacts']:
    assert ET.parse(name+'.svg').getroot().get('aria-label')
assert [len(tsv(k)) for k in ['heads','other-heads','repositories','inputs']]==[39,184,19,367]
py=[sys.executable,'-IB']
for name,logfile in [('hexagon','hexagon'),('pilot','pilot'),('blind','blind'),('native','generated'),('panel','panel-source'),('charts','contact-source')]:
    log(logfile,*py,name+'.py')
if env.get('OBELISK'):
    for name,logfile in [('native','native'),('panel','panel'),('charts','contact')]:
        log(logfile,*py,name+'.py',env['OBELISK'])
if env.get('LEAN'):
    log('kernel',env['LEAN'],'--trust=0','-DwarningAsError=true','Return.lean')
if env.get('REPO'):
    repo=['git','-C',env['REPO']]
    pins={}
    for key,store,h,p,b,d in tsv('inputs'):
        cmd=['git','--git-dir='+env['BLOBS']] if store=='peer' and env.get('BLOBS') else repo
        assert run(*repo,'rev-parse',h+':'+p).decode().strip()==b,p
        raw=run(*cmd,'cat-file','blob',b)
        assert sha(raw)==d,p
        if key.startswith(('geom','ent','orig','j')):pins[key]=raw
    print('PASS 367 path and content pins')
    from charts import chart,B
    D=json.loads(pins['ent1'])
    assert Path('trace.txt').read_text().strip()==json.loads(pins['geom1'])['trace']==''.join(map(str,D['t']))
    for n in (6,8):
        mat=json.loads(pins['orig'+str(int(n==8))].decode().splitlines()[2].split('=')[1])
        assert [sum(x<<j for j,x in enumerate(row[3:3+n])) for row in mat[3:3+n]]==B[n]==D['B' if n==6 else 'H']
        _,_,X,h=chart(n)
        assert X==D['X' if n==6 else 'X8']
        assert h==D['h']==json.loads(pins['geom0'])['sign']
    print('PASS Origin submatrices and 512 upstream phases, two charts')
    if env.get('NODE'):
        with tempfile.TemporaryDirectory() as tmp:
            for j in (3,5):
                p=Path(tmp)/'peer.js';p.write_bytes(pins['j'+str(j)])
                assert json.loads(run(env['NODE'],str(p)))==json.loads(pins['j'+str(j+1)])
            print('PASS both reviewed joint replays')
for key in ('LEAN','OBELISK','REPO'):
    if not env.get(key):print('SKIP optional',key)
if not (env.get('NODE') and env.get('REPO')):print('SKIP optional joint JS checks')
