"""Fresh generation. Inputs to subsequent stages come only from scratch or pinned predecessors."""
from pathlib import Path
import time,os,sys,json,shutil,tempfile,subprocess,resource
if not __debug__:raise RuntimeError('Assertions required')
start=time.perf_counter()
build=Path(sys.argv[1]).resolve()
base=Path(__file__).resolve().parent
os.chdir(base)
tmp=Path(tempfile.mkdtemp());print('Scratch',tmp,flush=True)
os.environ.pop('OUT',None);os.environ.pop('PYTHONPATH',None)
os.environ.update(LEAN_PATH=str(build),CORE=str(build/'finite'),
 OBL=str(build/'engine/w/fundamental/rust/target/release/obelisk-lang'))
cost={};count=0
def run(name,*cmd,cwd=base,**env):
    t=time.perf_counter()
    r=subprocess.check_output(cmd,cwd=cwd,env={**os.environ,**env})
    cost[name]=time.perf_counter()-t
    return r
def files(p):return {str(f.relative_to(p)):f.read_bytes() for f in p.rglob('*') if f.is_file()}
def audit(k,*args):
    global count
    r=run(k,sys.executable,'-B',k+'.py',*args,OUT=str(tmp/k))
    a=files(tmp/k)
    assert a and a==files(Path(k)),k
    count+=len(a)
    print('Identical',k,len(a),flush=True)
log=run('Lean','lean','Flow.lean')
assert log==Path('Flow.log').read_bytes() and b'sorry' not in log
print('Lean matched')
src=tmp/'generator';src.mkdir()
for file in ['symmetric.py','../discovery-self/returns.py','../discovery-self/transport.py']:
    shutil.copyfile(file,src/Path(file).name)
generated=run('symmetric',sys.executable,'-S','-B','symmetric.py',cwd=src)
assert generated==Path('symmetric.json').read_bytes()
(tmp/'symmetric.json').write_bytes(generated)
print('Transport and symmetric predicate matched')
audit('history')
audit('tensor')
audit('route',tmp/'tensor')
audit('invariant',tmp/'symmetric.json',tmp/'route')
audit("strip",tmp/"route",tmp/"invariant")
audit('flow')
audit('machine',tmp/'route',tmp/'flow')
audit('presentations')
r=run('benchmark',sys.executable,'-B','bench.py',tmp/'machine',tmp/'bench.json')
print(r.decode(),end='')
b=json.loads((tmp/'bench.json').read_text())
old=json.loads(Path('bench.json').read_text())
for k in ['returns','mixed']:assert b[k]['checksums']==old[k]['checksums']
ru=resource.getrusage(resource.RUSAGE_CHILDREN)
s=resource.getrusage(resource.RUSAGE_SELF)
bill=dict(wall=time.perf_counter()-start,steps=cost,cpu=ru.ru_utime+ru.ru_stime+s.ru_utime+s.ru_stime,
          childPeakKiB=ru.ru_maxrss,identical=count+2)
(tmp/'timing.json').write_text(json.dumps(bill,indent=2)+'\n')
print(bill)
