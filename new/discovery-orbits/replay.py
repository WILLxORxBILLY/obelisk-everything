"""Fresh scratch run of both lanes. No network is needed once pinned objects are local."""
from pathlib import Path
import os,sys,tempfile,subprocess,json,statistics,time,resource,math
if not __debug__:raise RuntimeError("run with assertions")
os.chdir(Path(__file__).resolve().parent)
build=Path(sys.argv[1]).resolve()
tmp=Path(tempfile.mkdtemp())
print('Scratch',tmp,flush=True)
os.environ.update(CORE=str(build/'finite'),OBL=str(build/'engine/w/fundamental/rust/target/release/obelisk-lang'),LEAN_PATH=str(tmp)+':'+str(build))
times={};start=time.perf_counter()
def run(k,*cmd):
    t=time.perf_counter()
    out=subprocess.check_output(cmd,text=True)
    times.setdefault(k,[]).append(time.perf_counter()-t)
    return out
def py(k,folder,script,*args):
    os.environ['OUT']=str(tmp/folder)
    return run(k,sys.executable,'-B',script,*args)
def cmp(folder):
    for f in Path(folder).iterdir():
        if f.name in ['timing.json','cpu.json'] or f.suffix in ['.svg','.png']:continue
        assert (tmp/f).read_bytes()==f.read_bytes(),f
    print('Deterministic files matched:',folder,flush=True)
for mod,base in [('Exchange','../force-discovery'),('Barrier','../forced-continuation'),('Restriction','.'),('Repair','../discovery-cost')]:
    log=run('Lean','lean','--root='+base,'-o',tmp/(mod+'.olean'),base+'/'+mod+'.lean')
    assert 'sorryAx' not in log
    if mod=='Restriction':assert log==Path('Restriction.log').read_text()
py('quadratic','quadratic','quadratic.py')
cmp('quadratic')
py('presentations','controller','controller.py')
cmp('controller')
series=[];cpu=[];check='../discovery-cost/check.py'
for i in range(7):
    order=['prior','enact'] if i%2==0 else ['enact','prior']
    for k in order:
        v=py(k,k if k=='prior' else 'program','../discovery-cost/recover.py' if k=='prior' else 'enact.py')
        if k=='enact':series.append(json.loads(v))
    py('independent','program',check)
    cmp('program')
for i in range(5):
    py('benchmark','program',check,str(tmp/'bench'))
    cpu.append(json.loads((tmp/'program/cpu.json').read_text()))
ns=[statistics.median(a['median'][j] for a in cpu) for j in range(2)]
cost=sum(statistics.median(times[k]) for k in ['enact','independent'])+statistics.median(a['compiler'] for a in cpu)
elapsed=time.perf_counter()-start
bill=dict(wall=times,median_s={k:statistics.median(v) for k,v in times.items()},steps=series,cpu=cpu,ns=ns,setup_s=cost,
          calls=math.ceil(cost*1e9/(ns[0]-ns[1])) if ns[0]>ns[1] else None,all_s=elapsed,
          peakChildKiB=resource.getrusage(resource.RUSAGE_CHILDREN).ru_maxrss)
(tmp/'bill.json').write_text(json.dumps(bill,indent=2)+'\n')
print({k:v for k,v in bill.items() if k not in ('steps','wall','cpu')})
