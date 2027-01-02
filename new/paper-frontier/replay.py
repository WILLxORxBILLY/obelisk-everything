"""Run here with python3 -I replay.py. See README for toolchain paths."""
import json, os, re, subprocess as sp, tempfile
from pathlib import Path
here=Path(__file__).resolve().parent
os.chdir(here)
root=here.parent.parent
pins={b:h for h,b in (x.split() for x in Path('heads.txt').read_text().splitlines())}
base=pins['codex/consolidated-20261228']
lang=pins['claude/obl-language-walkthrough']
fund='1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052'
stand='obl-20261223/obl/obelisk-core-stand-in'
def git(*args):
    return sp.check_output(['git',*args],cwd=root)
def files(rev,folder=''):
    return git('ls-tree','-r','--name-only',rev,'--',folder or '.').decode().splitlines()
def blob(rev,f):
    return git('show',rev+':'+f)
def put(file,data):
    file.parent.mkdir(parents=True,exist_ok=True)
    file.write_bytes(data)
def build(work):
    for rev,folder,dest in [(base,fund+'/rust','a/b/rust'),(lang,stand,'obelisk-v8/rust/crates/obelisk-core')]:
        for f in files(rev,folder):
            put(work/dest/Path(f).relative_to(folder),blob(rev,f))
    rust=work/'a/b/rust'
    sp.run(['cargo','build','--locked','--target-dir',str(work/'target')],cwd=rust,check=True)
    return work/'target/debug/obelisk-lang'
def sources(work):
    idx={}
    for f in files(base):
        m=re.search(r'core/((?:Obelisk|ObeliskV6)/.*)\.lean$',f)
        if m: idx.setdefault(m[1].replace('/','.'),[]).append(f)
    order={}
    def visit(m):
        if m in order: return
        f=min(idx[m],key=lambda p:('obelisk-v7' not in p,len(p),p)) if '.' in m else f'{fund}/lean/{m}.lean'
        data=blob(base,f)
        for name in re.findall(r'^import (\S+)',data.decode(),re.M): visit(name)
        put(work/(m.replace('.','/')+'.lean'),data)
        order[m]=f
    visit('ForceDictionary')
    return order
def run(work, trial="Path", count=9):
    tool=build(work)
    if trial=='Sign': os.chdir(here/'01')
    if trial=='Orbit': os.chdir(here/'02')
    if trial=='Parity': os.chdir(here/'03')
    if trial=="Mirror": os.chdir(here/"05")
    if trial=="Fibre": os.chdir(here/"04")
    if trial=="Delay": os.chdir(here/"06")
    if trial=="Taps": os.chdir(here/"07-walk")
    if trial=="Cycles": os.chdir(here/"08")
    if trial=="Trade": os.chdir(here/"09")
    if trial=="Borrow": os.chdir(here/"10")
    if trial=="Route": os.chdir(here/"10"/"route")
    if trial in ("Paid6","Paid8"): os.chdir(here/"11"/trial[-1])
    if trial=='Full': os.chdir(here/'17')
    if trial=='Spin': os.chdir(here/'18')
    if trial=='Joint': os.chdir(here/'12')
    if trial=='Twin': os.chdir(here/'12'/'eight')
    if trial in ('Track6','Track8'): os.chdir(here/'16'/trial[-1])
    if trial in ('Return6','Return8'): os.chdir(here/'15'/trial[-1])
    if trial in ('Atlas6','Atlas8'): os.chdir(here/'14'/trial[-1])
    if trial in ('Bridge6','Bridge8'): os.chdir(here/'13'/trial[-1])
    assert sp.check_output([tool,'run',trial+'.obl'])==Path('native.json').read_bytes()
    src=Path(trial+'.obl').read_text()
    changed=0
    for m in re.finditer(r'^(prove|refute) ',src,re.M):
        f=work/'negative.obl'
        f.write_text(src[:m.start()]+('prove ' if m[1]=='refute' else 'refute ')+src[m.end():])
        r=sp.run([tool,'run',f],capture_output=True)
        assert r.returncode and sum(not j['satisfied'] for j in json.loads(r.stdout)['payload']['result']['judgments'])==1
        changed+=1
    assert changed==count
    print('Native replay and all inverted judgments passed.',flush=True)
    lean=os.environ['LEAN36']
    env=dict(os.environ,LEAN_PATH=str(work),PATH=str(Path(lean).parent)+os.pathsep+os.environ['PATH'])
    assert b'4.36.0' in sp.check_output([lean,'--version'])
    modules=sources(work)
    assert list(modules.values())==(here/"imports.txt").read_text().splitlines()
    for m in modules:
        name=m.replace('.','/')
        sp.run([lean,'-o',name+'.olean',name+'.lean'],cwd=work,env=env,check=True)
    # Same unused-import restriction as obl-20261223/obl/check.py lines 110–114.
    raw=work/'Raw.lean'
    r=sp.run([tool,'certify',trial+'.obl',raw],env=env,capture_output=True)
    if r.returncode:
        assert b'StandardComplexity' in r.stderr+r.stdout, (r.stderr+r.stdout)[:600]
    source=raw.read_text()
    assert source.count('StandardComplexity')==1
    checked=source.replace('import StandardComplexity\n','')
    assert checked==Path(trial+'.cert.lean').read_text()
    log=sp.check_output([lean,'-DwarningAsError=true','-DmaxRecDepth=100000','-DmaxHeartbeats=4000000',trial+'.cert.lean'],env=env)
    assert b'sorryAx' not in log and b'error:' not in log
    assert log==Path('cert.log').read_bytes()
    print(len(modules),'imports and',checked.count('theorem '),'certificate statements checked.')
if __name__=='__main__':
    import sys
    assert __debug__ and sys.argv[1:] in ([], ["Sign"], ["Orbit"], ["Parity"], ["Fibre"], ["Mirror"], ["Delay"], ["Taps"], ["Cycles"], ["Trade"], ["Borrow"], ["Route"], ["Paid6"], ["Paid8"], ["Joint"], ["Twin"], ["Bridge6"], ["Bridge8"], ["Atlas6"], ["Atlas8"], ["Return6"], ["Return8"], ["Track6"], ["Track8"], ["Full"], ["Spin"])
    with tempfile.TemporaryDirectory(dir=os.getenv('TMPDIR',here)) as t:
        run(Path(t).resolve(),*((sys.argv[1],9 if sys.argv[1] in ("Full","Spin") else 8 if sys.argv[1].startswith("Track") else 17 if sys.argv[1].startswith("Return") else 8 if sys.argv[1].startswith("Atlas") else 6 if sys.argv[1]=="Borrow" or sys.argv[1].startswith("Bridge") else 5) if sys.argv[1:] else ()))
