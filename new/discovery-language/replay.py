"""Recompute in fresh scratch, verify deterministic evidence and time the entire replication."""
from pathlib import Path
import sys,time,subprocess,tempfile,os,resource,statistics as st,json,math
if not __debug__:raise RuntimeError("enable assertions")
os.chdir(Path(__file__).resolve().parent)
t=time.perf_counter()
build=Path(sys.argv[1]).resolve()
temp=Path(tempfile.mkdtemp())
os.environ.update(LEAN_PATH=str(temp)+':'+str(build),CORE=str(build/'finite'),OBL=str(build/'engine/w/fundamental/rust/target/release/obelisk-lang'))
os.environ.pop('PYTHONPATH',None)
print('Scratch',temp,flush=True)
wall={}
def run(key,*cmd):
    start=time.perf_counter()
    result=subprocess.check_output(cmd,text=True)
    wall.setdefault(key,[]).append(time.perf_counter()-start)
    return result
def py(folder,script,*args):
    os.environ['OUT']=str(temp/folder)
    return run(script,sys.executable,'-B',script+'.py',*args)
def check(folder):
    ignore={'cpu.json','times.json'}
    def data(d):return {p.name:p.read_bytes() for p in Path(d).iterdir() if p.name not in ignore}
    assert data(folder)==data(temp/folder),folder
for name,base in [('Exchange','../force-discovery'),('Locality','.'),('Residual','.'),('Futures','.')]:
    lines=run('lean','lean','--root='+base,'-o',temp/(name+'.olean'),base+'/'+name+'.lean')
    assert 'sorry' not in lines
    if base=='.':assert lines==Path(name+'.log').read_text()
print('All four Lean modules passed',flush=True)
for folder,script in [('boundary','boundary'),('response','response'),('futures','futures'),('controller','search'),('audit','audit')]:
    args=[temp/'controller'] if folder=='audit' else []
    py(folder,script,*args);check(folder)
    print('Matched',folder,flush=True)
cpu=[];stages=[]
for j in range(7):
    stages.append(json.loads(py('program','enact')))
    py('program','check')
    check('program')
    if j<5:
        py('program','check',temp/'bench')
        cpu.append(json.loads((temp/'program/cpu.json').read_text()))
checks=wall['check']
wall['check']=checks[:10:2]+checks[10:]
wall['full_benchmark']=checks[1:10:2]
m={k:st.median(v) for k,v in wall.items()}
ns=[st.median(q['median'][j] for q in cpu) for j in range(2)]
cc=st.median(q['compiler'] for q in cpu)
cold=json.loads(Path('../discovery-cost/cold.json').read_text())['wall']
setup=m['enact']+m['check']+cc
used=resource.getrusage(resource.RUSAGE_CHILDREN)
proc=resource.getrusage(resource.RUSAGE_SELF)
alltime=time.perf_counter()-t
charges={'deployment':setup,'deploymentWithBuild':setup+cold,'replication':alltime,'replicationWithBuild':alltime+cold}
summary=dict(ns=ns,cc=cc,charges=charges,
    calls={k:math.ceil(s*1e9/(ns[0]-ns[1])) if ns[0]>ns[1] else None for k,s in charges.items()},
    cpu_s=sum(q.ru_utime+q.ru_stime for q in [used,proc]),peakChildKiB=used.ru_maxrss)
bill=dict(wall=wall,stages=stages,cpu=cpu,median=m,summary=summary)
(temp/'bill.json').write_text(json.dumps(bill,indent=2)+'\n')
print('Seven program runs matched',summary)
