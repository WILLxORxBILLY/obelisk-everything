"""Repeat the discovery, alternate searches, native checks and execution comparison."""
import os,sys,subprocess,shutil,time,resource,tempfile,json,hashlib
from pathlib import Path
if not __debug__:raise RuntimeError('assertions required')
start=time.perf_counter()
here=Path(__file__).resolve().parent;os.chdir(here)
tmp=Path(tempfile.mkdtemp());print('Scratch',tmp,flush=True)
base=Path(sys.argv[1]).resolve();src=tmp/'src';count=0;steps={}
bank=here.parent/'discovery-marker/machine/raw.bin'
assert hashlib.sha256(bank.read_bytes()).hexdigest()==json.loads(Path('derive/proof.json').read_text())['source']
os.environ.update(OBL=str(base/'engine/w/fundamental/rust/target/release/obelisk-lang'),CORE=str(base/'finite'),PYTHONPATH=str(here.parent/'discovery-compact'))
def call(label,args,cwd=here,**kw):
    t=time.perf_counter()
    r=subprocess.check_output(args,cwd=cwd,env={**os.environ,**kw})
    steps[label]=time.perf_counter()-t
    print(label,round(steps[label],4),flush=True)
    return r
def compare(a,b):
    global count
    assert a.read_bytes()==b.read_bytes(),(a,b)
    count+=1
def run(name,script,*args,isolated=True,hardware=False):
    path=tmp/name
    flags=dict(PATH='',OBL='',CORE='',PYTHONPATH=str(src/'discovery-compact')) if isolated else {}
    call(name,[sys.executable,'-S','-B',script+'.py',*args],src/'discovery-speed' if isolated else here,OUT=str(path),**flags)
    if hardware:
        compare(path/'logic.h',here/name/'logic.h')
        key='results.json' if name=='benchmark' else 'cpu.json'
        before=json.loads((here/name/key).read_text());now=json.loads((path/key).read_text())
        assert before['checks']==now['checks']
        if name=='benchmark':
            assert [r['source'] for r in before['compiles']]==[r['source'] for r in now['compiles']]
            print({k:now[k] for k in ['returns','mixed']},flush=True)
    else:
        names={f.name for f in path.iterdir()}
        assert names and names=={f.name for f in (here/name).iterdir()},name
        for f in names:compare(path/f,here/name/f)
# Neither the previous circuits nor their archives are copied into the synthesis directory.
for folder,files in [('discovery-speed','search packed trial early sparse boundary prune derive accelerate audit spend direct'),
                     ('discovery-compact','anonymous compact simplify fusion pairs rebase reuse_search'),
                     ('discovery-marker','history invariant route tensor machine'),
                     ('force-discovery','discover')]:
    (src/folder).mkdir(parents=True)
    for f in files.split():shutil.copyfile(here.parent/folder/(f+'.py'),src/folder/(f+'.py'))
shutil.copyfile(bank,src/'F')
steps['source']=time.perf_counter()-start
if '--archive' in sys.argv:
    run('derive','derive',src/'F')
    run('fast','accelerate',src/'F',tmp/'derive/min.json')
else:
    run('fast','direct',src/'F')
# Generate the selected C routine by itself and recheck the compiled function.
run('deploy','deploy',tmp/'fast/net.json',bank,isolated=False,hardware=True)
assert call('Lean',['lean','Check.lean'])==Path('Check.log').read_bytes()
count+=1
run('check','check',bank,tmp/'fast',isolated=False)
run('benchmark','benchmark',tmp/'fast',isolated=False,hardware=True)
if '--archive' in sys.argv:
    run('initial','search',src/'F')
    run('sparse','sparse',bank,isolated=False)
    run('boundary','boundary',bank,tmp/'sparse',isolated=False)
    run('spend','spend',src/'F',tmp/'derive/min.json')
    run('audit','audit',src/'F',tmp/'derive/min.json')
    for k in ['packed','early','narrow']:
        run(k,'trial' if k=='packed' else k,*([tmp/'audit'] if k=='narrow' else []),isolated=False,hardware=True)
fast=json.loads((tmp/'fast/choices.json').read_text())
for row in fast['costs']:del row['retained']
assert fast==json.loads(Path('audit/choices.json').read_text())
compare(tmp/'fast/net.json',Path('audit/net.json'))
c=resource.getrusage(resource.RUSAGE_CHILDREN);s=resource.getrusage(resource.RUSAGE_SELF)
totals=dict(steps=steps,wall=time.perf_counter()-start,cpu=c.ru_utime+c.ru_stime+s.ru_utime+s.ru_stime,peakChildKiB=c.ru_maxrss,identical=count)
(tmp/'timing.json').write_text(json.dumps(totals,indent=2)+'\n')
print(totals)
