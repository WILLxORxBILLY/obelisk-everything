"""Run from the extracted directory. Optional pins are described in Replay.md."""
import collections, hashlib, json, os, pathlib, subprocess, sys, xml.etree.ElementTree as ET
P=pathlib.Path
os.chdir(P(__file__).resolve().parent)
def sha(data):return hashlib.sha256(data).hexdigest()
def rows(name):return [s.split('\t') for s in P(name+'.tsv').read_text().splitlines()]
def run(*cmd):return subprocess.check_output(cmd)
def check(ok,detail):
    if not ok:raise ValueError(detail)
def log(name,*cmd):
    check(run(*cmd)==P(name+'.txt').read_bytes(),name)
    print('PASS',name,flush=True)
if P('SHA256SUMS').exists():
    for line in P('SHA256SUMS').read_text().splitlines():
        digest,name=line.split('  ',1)
        check(sha(P(name).read_bytes())==digest,name)
    print('PASS manifest')
cat=rows('catalog')[1:]
check(len(cat)==70 and cat==json.loads(P('atlas.html').read_text().split('const papers=')[1].split(';\nfunction library')[0]),'atlas')
pages=rows('pages')[1:]
check(len(pages)==3596 and [(a,b) for a,b,*_ in pages]==[(x[0],str(j+1)) for x in cat for j in range(int(x[4]))],'page index')
for n in ['intervals','centre','readout']:
    svg=ET.parse(n+'.svg').getroot()
    check(svg.tag.endswith('}svg') and svg.get('aria-label'),n)
heads={b:a for a,b,*_ in rows('branches')}
for _,b,a,*_ in rows('updates'):heads[b]=a
check(len(heads)==39 and heads=={b.removeprefix('refs/heads/'):a for a,b in rows('checkpoint-heads')},'heads')
print('PASS atlas, page index, branch update and SVGs')
py=[sys.executable,'-IB']
for name,program in [('tests','check'),('route-log','routes'),('centre','centre'),('grade','carrier'),('sign-log','compile_sign'),('lattice-log','lattice')]:
    log(name,*py,program+'.py')
env=os.environ
if env.get('LEAN'):log('kernel',env['LEAN'],'--trust=0','-DwarningAsError=true','Wall.lean')
if env.get('OBELISK'):
    for name,program in [('native','check'),('k4','carrier')]:
        log(name,*py,program+'.py',env['OBELISK'])
if env.get('PRIMARY'):
    root=P(env['PRIMARY'])
    for a,_,_,_,count,d,*_ in cat:
        if count=='0':continue
        src=dict(zip(['67','68','69','70'],['2004.04689','0503266','2507.05185','1006.3501'])).get(a,a)
        check(sha((root/(src+'.pdf')).read_bytes())==d,a)
    print('PASS 68 PDF byte digests')
if env.get('REPO'):
    repo=['git','-C',env['REPO']]
    n=0
    for tab in ['peers','updates','archive-inputs','core']:
        blobs=['git','--git-dir='+env['BLOBS']] if env.get('BLOBS') and tab!='core' else repo
        for r in rows(tab):
            h,p,b,d=r[-4:]
            check(run(*repo,'rev-parse',h+':'+p).decode().strip()==b,p)
            check(sha(run(*blobs,'cat-file','blob',b))==d,p)
            n+=1
    check(n==210,n)
    print('PASS',n,'Git path and byte pins')
for key in ['LEAN','OBELISK','PRIMARY','REPO']:
    if not env.get(key):print('SKIP optional',key)
