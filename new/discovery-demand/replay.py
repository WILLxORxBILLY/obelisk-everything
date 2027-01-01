"""Replay into scratch without reading recorded results as experimental inputs."""
from pathlib import Path
import time,sys,tempfile,subprocess,os,json,resource
if not __debug__:raise RuntimeError("assertions required")
start=time.perf_counter()
here=Path(__file__).resolve().parent
build=Path(sys.argv[1]).resolve();os.chdir(here)
tmp=Path(tempfile.mkdtemp())
print('Scratch',tmp,flush=True)
os.environ.pop('PYTHONPATH',None)
os.environ.update(LEAN_PATH=str(tmp)+':'+str(build),CORE=str(build/'finite'),
    OBL=str(build/'engine/w/fundamental/rust/target/release/obelisk-lang'))
cost={}
def run(k,*cmd):
    t=time.perf_counter()
    result=subprocess.check_output(cmd,text=True)
    cost[k]=time.perf_counter()-t
    return result
for mod in ['Demand','Legal','Value','Pullback']:
    r=run(mod,'lean','-o',tmp/(mod+'.olean'),mod+'.lean')
    assert 'sorry' not in r and r==Path(mod+'.log').read_text()
    print('Lean matched',mod,flush=True)
run('g++','g++','-std=c++17','-Wall','-Wextra','-O3','graph.cpp','-o',tmp/'graph')
for name,folder,args in [('test','evidence',[tmp/'graph']),('partial','legal',[]),
                         ('value','values',[]),('pullback','linear',[tmp/'evidence'])]:
    os.environ['OUT']=str(tmp/folder)
    run(name,sys.executable,'-B',name+'.py',*args)
    def files(f):return {p.name:p.read_bytes() for p in Path(f).iterdir()}
    assert files(tmp/folder)==files(folder),folder
    print('Byte match',folder,flush=True)
ru=resource.getrusage(resource.RUSAGE_CHILDREN)
self=resource.getrusage(resource.RUSAGE_SELF)
bill=dict(wall=time.perf_counter()-start,steps=cost,childPeakKiB=ru.ru_maxrss,
          cpu=sum(s.ru_utime+s.ru_stime for s in [self,ru]))
(tmp/'timing.json').write_text(json.dumps(bill,indent=2)+'\n')
print(bill)
