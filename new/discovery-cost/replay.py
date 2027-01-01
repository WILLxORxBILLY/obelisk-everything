"""Fresh-directory replay from the existing, pinned native build."""
import os,sys,json,subprocess,time,tempfile,resource,statistics,math
from pathlib import Path
if not __debug__:raise RuntimeError('checks enabled only')
build=Path(sys.argv[1]).resolve()
root=Path(__file__).resolve().parent;os.chdir(root)
tmp=Path(tempfile.mkdtemp());out=tmp/'evidence';out.mkdir()
print('Replay',tmp,flush=True)
os.environ.update(OUT=str(out),CORE=str(build/'finite'),OBL=str(build/'engine/w/fundamental/rust/target/release/obelisk-lang'),LEAN_PATH=str(tmp)+':'+str(build))
book={}
def stage(name,*cmd):
    before=resource.getrusage(resource.RUSAGE_CHILDREN)
    t=time.perf_counter_ns()
    v=subprocess.check_output(cmd,text=True)
    elapsed=(time.perf_counter_ns()-t)/1e9
    after=resource.getrusage(resource.RUSAGE_CHILDREN)
    book.setdefault(name,[]).append([elapsed,after.ru_utime+after.ru_stime-before.ru_utime-before.ru_stime])
    return v
def py(name,*args):return stage(name,sys.executable,'-B',*args)
def read(x):return json.loads((out/(x+'.json')).read_text())
def save(n,x):(out/(n+'.json')).write_text(json.dumps(x,indent=2)+'\n')
inside=[]
for i in range(9):
    inside.append(json.loads(py('pipeline','recover.py')))
    if i==0:known=(out/'result.json').read_bytes()
    assert (out/'result.json').read_bytes()==known
    py('check','check.py')
py('meta_and_stress','meta.py')
for mod,dir in [('Exchange','../force-discovery'),('Barrier','../forced-continuation'),('Repair','.')]:
    s=stage(mod,'lean','--root='+dir,'-o',str(tmp/(mod+'.olean')),dir+'/'+mod+'.lean')
    assert 'sorryAx' not in s
    (out/(mod+'.log')).write_text(s)
cpu=[]
for i in range(5):
    py('evaluation','check.py',str(tmp/'flags'))
    cpu.append(read('cpu'))
m={n:statistics.median(x[0] for x in v) for n,v in book.items()}
med=[statistics.median(x['median'][i] for x in cpu) for i in range(2)]
pipeline=m['pipeline']+m['check']+statistics.median(x['compiler'] for x in cpu)
study=pipeline+sum(m[x] for x in ['Exchange','Barrier','Repair','meta_and_stress'])
saving=med[0]-med[1]
def repay(t):return math.ceil(1e9*t/saving) if saving>0 else None
result=dict(wall=m,ns=med,inside={k:statistics.median(v[k] for v in inside) for k in inside[0]},
  pipeline=pipeline,study=study,pipeline_calls=repay(pipeline),study_calls=repay(study),
  allMeasuredRuns=sum(x[0] for v in book.values() for x in v),childRSSKiB=resource.getrusage(resource.RUSAGE_CHILDREN).ru_maxrss)
print(json.dumps(result,indent=2))
save('costs',dict(result=result,wallCPU=book,stages=inside,benchmark=cpu))
if '--record' not in sys.argv:
    for p in (root/'evidence').iterdir():
        if p.name not in ('cpu.json','costs.json'):
            assert (out/p.name).read_bytes()==p.read_bytes(),p.name
    print('All deterministic results agree')
