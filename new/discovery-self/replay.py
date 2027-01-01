"""Generate from isolated sources, then compare to pinned data and tracked evidence."""
from pathlib import Path
import time,sys,tempfile,subprocess,os,json,resource,shutil
if not __debug__:raise RuntimeError("assertions required")
start=time.perf_counter()
here=Path(__file__).resolve().parent
build=Path(sys.argv[1]).resolve()
os.chdir(here)
tmp=Path(tempfile.mkdtemp())
print('Scratch',tmp,flush=True)
os.environ.pop('PYTHONPATH',None)
os.environ.pop('OUT',None)
os.environ.update(LEAN_PATH=str(build),CORE=str(build/'finite'),
    OBL=str(build/'engine/w/fundamental/rust/target/release/obelisk-lang'))
cost={}
def run(k,*cmd,cwd=here,**env):
    t=time.perf_counter()
    result=subprocess.check_output(cmd,cwd=cwd,env={**os.environ,**env})
    cost[k]=time.perf_counter()-t
    return result
def files(f):
    return {str(p.relative_to(f)):p.read_bytes() for p in Path(f).rglob('*') if p.is_file()}
def check(folder):
    ref=files(folder)
    assert ref and files(tmp/folder)==ref,folder
    print('Byte match',folder,len(ref),flush=True)
for mod in ['Reuse','Decoder','Extension']:
    r=run(mod,'lean','-o',tmp/(mod+'.olean'),mod+'.lean')
    assert b'sorry' not in r and r==Path(mod+'.log').read_bytes()
    print('Lean matched',mod,flush=True)
def audit(name,folder,*args):
    run(name,sys.executable,'-B',name+'.py',*args,OUT=str(tmp/folder))
    check(folder)
for k in ['reuse','finite','completion']:audit(k,k)
src=tmp/'generators'
out=tmp/'generated'
src.mkdir()
out.mkdir()
for k,target in [('returns','model'),('transport','transport')]:
    shutil.copyfile(k+'.py',src/(k+'.py'))
    (out/(target+'.json')).write_bytes(run(k,sys.executable,'-B','-S',k+'.py',cwd=src))
check('generated')
audit('compare','matched',out/'model.json')
audit('verify_transport','orient',out/'transport.json')
audit('update','update',tmp/'orient')
audit('direct','direct',tmp/'update'/'move.json')
ru=resource.getrusage(resource.RUSAGE_CHILDREN)
self=resource.getrusage(resource.RUSAGE_SELF)
bill=dict(wall=time.perf_counter()-start,steps=cost,childPeakKiB=ru.ru_maxrss,
          cpu=sum(s.ru_utime+s.ru_stime for s in [self,ru]))
(tmp/'timing.json').write_text(json.dumps(bill,indent=2)+'\n')
print(bill)
