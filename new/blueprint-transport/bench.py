"""Optional isolated process timing. Not a regression test."""
import subprocess,json,tempfile,time,platform,random,sys,statistics
from machine import *
from extras import pack
from pipeline import invoke
from pathlib import Path
def main(exe,samples):
    programs={}
    for n,vv in [(6,('old','paper','best7','five')),(8,('old','eight'))]:
        for v in vv:
            q=(21,4,8)
            raw=Rack(n,1,q).source('data')[0] if v=='old' else Lift(n,1,q,v,'stagger',direct=True).run('data')[0]
            programs[str(n)+v]=raw
            if v not in ('paper','best7'):
                programs[str(n)+v+'.packed']=pack(raw,n,v)[0]
    d={k:dict(sha256=sha(p),ns=[]) for k,p in programs.items()}
    rng=random.Random(19)
    with tempfile.TemporaryDirectory() as w:
        for k,raw in programs.items():
            assert invoke(exe,Path(w)/k,raw)['packet']==[1,1]
        for _ in range(samples):
            for k in rng.sample(sorted(programs),len(d)):
                start=time.perf_counter_ns()
                result=subprocess.check_output([exe,'run',Path(w)/k])
                delta=time.perf_counter_ns()-start
                assert json.loads(result)['payload']['result']['values']['packet']==[1,1]
                d[k]['ns'].append(delta)
                d[k]['stdoutBytes']=len(result)
    for k,p in d.items():p['medianNs']=statistics.median(p['ns'])
    print(dump(dict(runs=d,system=platform.system(),machine=platform.machine(),compiler=sha(Path(exe).read_bytes()),samples=samples)),end='')
if __name__=='__main__':main(sys.argv[1],int(sys.argv[2]) if len(sys.argv)>2 else 25)
