"""The controls observe the full audit. The old adaptive client receives one noisy bit only."""
from bank import *
import sys,tempfile,subprocess as sp,csv,random
from contextlib import contextmanager
from concurrent.futures import ThreadPoolExecutor
OLD=HERE.parent/'blueprint-transport'
DECODER=HERE.parent/'blueprint-quadratic/controller.py'
def dump(x):return json.dumps(x,separators=(',',':'),sort_keys=True)+'\n'
def archive(name,data):
    p=HERE/'evidence'/name
    if '--record' in sys.argv:p.write_text(data)
    assert p.read_text()==data,name
def workloads():
    return [x for x in map(json.loads,(OLD/'evidence/pipeline.jsonl').read_text().splitlines()) if x['variant'] in ('paper','eight')]
@contextmanager
def session(exe,sources,quota,opening='OPEN 1'):
    with tempfile.TemporaryDirectory() as tmp:
        paths=[]
        for i,s in enumerate(sources):
            f=Path(tmp)/('bank'+str(i)+'.obl')
            f.write_bytes(s);paths.append(f)
        with sp.Popen([exe,str(quota),*paths],stdin=sp.PIPE,stdout=sp.PIPE,text=True) as p:
            def ask(*args):
                print(*args,file=p.stdin,flush=True)
                line=p.stdout.readline().strip()
                if not line:raise RuntimeError('missing response')
                return line
            try:
                assert p.stdout.readline().strip()==opening
                yield ask
                assert ask('END')=='CLOSED'
                assert ask(0,1,0,0,0)=='REFUSED'
                p.stdin.close();assert p.wait()==0
            except BaseException:
                p.kill();raise
def protocol(name):
    return next(k for k in ['clean','coded','stochastic','walk','paired'] if name.startswith(k if k!='paired' else 'pair'))
from contextlib import nullcontext
def matched(exe,t,mode,sched,shared=None):
    n=t['n'];f=t['frame'];name=t['session'];p=protocol(name)
    source,meta=Bank(n,f).emit(mode,sched)
    trace=[];rng=random.Random(257)
    with (session(exe,[source],len(t['records'])) if shared is None else nullcontext(shared)) as issue:
        with sp.Popen([sys.executable,'-B',DECODER,str(n),p],stdin=sp.PIPE,stdout=sp.PIPE,text=True) as child:
            try:
                for line in child.stdout:
                    if line.startswith('done '):
                        answer=json.loads(line[5:])['answer'];break
                    x,y,z=map(int,line.split())
                    v=issue(0,1,x,y,z)
                    assert v in ('10','11'),(name,v)
                    b=int(v[1]);i=len(trace)
                    flip=(rng.randrange(50)==0 if p=='stochastic' else
                          i in (1,134,404,588) if p=='walk' else
                          i in ({6:[0,10,20],8:[0,22,44,45,50,54,55,60,64]}[n]) if p=='coded' else False)
                    print(b^int(flip),file=child.stdin,flush=True)
                    trace.append([x,y,z,b,b^int(flip)])
                else:raise RuntimeError('decoder halted')
                assert child.wait()==0
            except BaseException:
                child.kill();raise
        if shared is None:assert issue(0,1,0,0,0)==issue(0,1,1,1,1)=='REFUSED'
    assert trace==[r[1:6] for r in t['records']] and answer==sorted(f)
    assert all(ref(f,x,y,z)==b for x,y,z,b,c in trace)
    return dict(session=name,n=n,answer=answer,mode=mode,schedule=sched,source=meta['source'],trace=trace,flips=sum(b!=c for *_,b,c in trace))

def workload(exe):
    plans=[('Sealed',s) for s in ('dual','serial','stagger','parallel')]+[('Fresh','dual')]+[('Live',s) for s in ('stagger','serial','parallel')]
    plans.append(('Strict','stagger'))
    allrows=[]
    with ThreadPoolExecutor(3) as pool:
        for mode,s in plans:
            rows=list(pool.map(lambda t:matched(exe,t,mode,s),workloads()))
            assert len(rows)==14
            q=sum(len(a['trace']) for a in rows);errors=sum(a['flips'] for a in rows)
            assert (q,errors)==(1761,36)
            print(mode,s,len(rows),q,errors,'passed, including terminal repeat refusal',flush=True)
            allrows+=rows
    archive('sessions.jsonl',''.join(map(dump,allrows)))
def phases():return [dict((k,int(v)) for k,v in row.items()) for row in csv.DictReader((HERE/'entropy/phases.csv').read_text().splitlines())]

def sweep(exe,n,u):
    F=frame(n,u);unit=(1<<n)-1
    specs=[('Sealed','dual','data'),('Sealed','stagger','reuse'),('Live','stagger','reuse'),('Live','serial','reuse'),('Fresh','dual','data')]
    src=[Bank(n,F).emit(m,s,k,diagnostic=k=='reuse')[0] for m,s,k in specs]
    rows=[]
    with session(exe,src,512*6) as issue:
        for t in phases():
            x=t['x'+str(n)]
            outputs=[]
            for index,z in [(0,51),(0,1),(1,0),(2,51),(3,1),(4,51)]:
                rep=issue(index,1,x,unit,z).split()
                assert rep[0]=='1'+str(dot(x,z)),(n,u,x,index,z,rep)
                if index in [1,2,3]:
                    c=dot(x,(15 if index==3 else 60) if n==6 else 255)
                    assert rep[1]==''.join(str(dot(v,x)^c) for v in F),(index,n,x,rep)
                outputs.append(rep)
            assert all((int(a)^int(b))==(t['h'] if n==6 else 0) for a,b in zip(outputs[3][1],outputs[4][1]))
            assert outputs[0][0][1]==str(t['h']) and outputs[1][0][1]==str(t['s'])
            rows.append(outputs)
        assert issue(0,1,0,0,0)=='REFUSED'
    return dict(n=n,u=u,sources=list(map(sha,src)),responses=rows)
def history(exe):
    with ThreadPoolExecutor(2) as pool:result=list(pool.map(lambda x:sweep(exe,*x),[(n,u) for n in [6,8] for u in [0,1]]))
    archive('sweeps.jsonl',''.join(map(dump,result)))
    print('4 persistent entropy sessions, each with one capture and 3072 calls, all signal and middle checks passed')
if __name__=='__main__':
    if not __debug__:raise RuntimeError('enable assertions')
    workload(sys.argv[1]);history(sys.argv[1])
