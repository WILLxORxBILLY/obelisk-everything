"""Locked native comparison and restricted proof replay."""
from pathlib import Path
import os,sys,tempfile
here=Path(__file__).resolve().parent
sys.path.insert(0,str(here.parent))
sys.path.insert(0,str(here))
import replay,kernel
import subprocess as sp, re,json
os.chdir(here)
assert __debug__
def trial_run(work,tool,env,lean,trial,count):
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
    # Same unused-import restriction as obl-20261223/obl/check.py lines 110–114.
    raw=work/'Raw.lean'
    r=sp.run([tool,'certify',trial+'.obl',raw],env=env,capture_output=True)
    if r.returncode:
        assert b'StandardComplexity' in r.stderr+r.stdout, (r.stderr+r.stdout)[:600]
    source=raw.read_text()
    assert source.count('StandardComplexity')==1
    checked=source.replace('import StandardComplexity\n','')
    assert checked==Path(trial+'.cert.lean').read_text()
    proof=kernel.proofs(checked)
    path=trial+'.checked.lean'
    assert Path(path).read_text()==proof
    assert re.findall(r'^theorem .*? :=',proof,re.M)==re.findall(r'^theorem .*? :=',checked,re.M)
    return (trial,sp.Popen([lean,'-DwarningAsError=true','-DmaxRecDepth=100000','-DmaxHeartbeats=32000000',path],env=env,stdout=sp.PIPE),Path('cert.log').read_bytes())
with tempfile.TemporaryDirectory(dir=os.getenv('TMPDIR',here)) as d:
    work=Path(d).resolve()
    tool=replay.build(work)
    lean=os.environ['LEAN36']
    env=dict(os.environ,LEAN_PATH=str(work),PATH=str(Path(lean).parent)+os.pathsep+os.environ['PATH'])
    assert b'4.36.0' in sp.check_output([lean,'--version'])
    modules=replay.sources(work)
    assert list(modules.values())==(here.parent/"imports.txt").read_text().splitlines()
    for m in modules:
        name=m.replace('.','/')
        sp.run([lean,'-o',name+'.olean',name+'.lean'],cwd=work,env=env,check=True)
    jobs=[trial_run(work,tool,env,lean,'Joint',29)]
    os.chdir(here/'tape')
    jobs.append(trial_run(work,tool,env,lean,'Tape',26))
    for trial,proc,want in jobs:
        log=proc.communicate()[0]
        assert proc.returncode==0 and log==want and b'sorryAx' not in log and b'error:' not in log,log[:500]
        print(trial,len(modules),'imports and',len(log.splitlines()),'statements verified.')
