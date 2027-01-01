"""Run from this folder with a directory from ../force-discovery/build.sh."""
import json,os,resource,sys,subprocess,tempfile,time,math
from pathlib import Path
if not __debug__:raise RuntimeError('enable assertions')
home=Path(__file__).resolve().parent
os.chdir(home)
build=Path(sys.argv[1]).resolve()
tmp=Path(tempfile.mkdtemp())
out=tmp/'evidence'
out.mkdir()
print('Replay directory',tmp,flush=True)
os.environ.update(OBL=str(build/'engine/w/fundamental/rust/target/release/obelisk-lang'),CORE=str(build/'finite'),OUT=str(out),LEAN_PATH=str(tmp)+':'+str(build))
bill={}
def stage(name,*args,log=None):
    before=resource.getrusage(resource.RUSAGE_CHILDREN)
    t=time.perf_counter()
    p=subprocess.run(list(args),stdout=subprocess.PIPE if log else None,check=True)
    wall=time.perf_counter()-t
    after=resource.getrusage(resource.RUSAGE_CHILDREN)
    bill[name]=dict(wall=wall,cpu=after.ru_utime+after.ru_stime-before.ru_utime-before.ru_stime)
    if log:
        (out/log).write_bytes(p.stdout)
        print(p.stdout.decode(),end='')
for name in ['planes','lifts','fourth']:
    stage(name,'g++','-std=c++17','-O3','-march=native',name+'.cpp','-o',tmp/name)
stage('discovery',sys.executable,'-B','solve.py',tmp)
stage('audit',sys.executable,'-B','audit.py',out,tmp)
stage('benchmark',sys.executable,'-B','bench.py',tmp)
stage('exchange','lean','--root=../force-discovery','-o',tmp/'Exchange.olean','../force-discovery/Exchange.lean',log='Exchange.log')
stage('barrier','lean','-o',tmp/'Barrier.olean','Barrier.lean',log='Barrier.log')
bench=json.loads((out/'bench.json').read_text())
a,b=bench['median_ns']
total=sum(v['wall'] for k,v in bill.items() if k!='benchmark')+bench['compile_s']
bill.update(excludingBenchmarkLoop=total,childMaxRSSKiB=resource.getrusage(resource.RUSAGE_CHILDREN).ru_maxrss,
    callsToRepay=math.ceil(1e9*total/(a-b)) if a>b else None,temporaryBytes=sum(p.stat().st_size for p in tmp.iterdir() if p.is_file()))
print(json.dumps(bill,indent=2))
(out/'bill.json').write_text(json.dumps(bill,indent=2)+'\n')
if '--record' not in sys.argv:
    for f in (home/'evidence').iterdir():
        if f.name not in {'times.json','bench.json','bill.json'}:assert f.read_bytes()==(out/f.name).read_bytes(),f.name
    print('All deterministic results reproduced')
