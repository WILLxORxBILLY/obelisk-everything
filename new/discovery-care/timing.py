"""Fresh timing trials using the inherited full-response harness."""
from parallel import *
import random
def run(path,dest):
    start=time.perf_counter()
    rng=random.Random(734109)
    nets={k:readnet(path/f/'net.json') for k,f in [('ref','comp3'),('new','ext3')]}
    functions={};plans={}
    for n,g in nets.items():
        for tag,cls in [('base',Direct),('split',Split)]:
            label=tag+'_'+n
            functions[label],plans[label]=narrow(cls,label,g)
    g=readnet('../discovery-compact/shared/net.json')
    functions['prior'],plans['prior']=Direct().compile('prior',g)
    trials=[];checks={};compiles=[]
    with tempfile.TemporaryDirectory() as tmp:
        tmp=Path(tmp)
        # Five cyclic source orders. Independently permute the timing order.
        names=list(functions)
        for rnd in range(5):
            order=names[rnd:]+names[:rnd]
            timing=names.copy();rng.shuffle(timing)
            s='\n'.join(['#include <immintrin.h>','typedef __m512i V;']+[functions[k] for k in order]+['typedef uint64_t (*fn)(unsigned,unsigned,unsigned*);','#define COUNT 5','static fn fs[COUNT]={'+','.join(timing)+'};'])+'\n'
            (tmp/'logic.h').write_text(s)
            if rnd==0:(dest/'logic.h').write_text(s)
            binary=tmp/'bench';t=time.perf_counter()
            cmd=['gcc','-O3','-march=native','-falign-functions=64','-std=gnu11']
            subprocess.run(cmd+['-I',tmp,'../discovery-compact/measure.c','-o',binary],check=True)
            cpus=sorted(os.sched_getaffinity(0));rng.shuffle(cpus)
            compiles.append(dict(order=order,timing=timing,wall=time.perf_counter()-t,source=hashlib.sha256(s.encode()).hexdigest(),binary=hashlib.sha256(binary.read_bytes()).hexdigest()))
            for cpu in cpus:
                output=subprocess.check_output(['taskset','-c',str(cpu),binary],cwd='../discovery-marker/machine',text=True)
                trial=dict(cpu=cpu,build=rnd)
                for i,kind in enumerate(['returns','mixed']):
                    samples={n:[] for n in names}
                    for line in output.splitlines():
                        j,k,v,h=line.split()
                        if int(j)==i:
                            samples[timing[int(k)]].append(float(v))
                            assert checks.setdefault(kind,h)==h
                    assert all(len(x)==10 for x in samples.values())
                    med={n:statistics.median(x) for n,x in samples.items()}
                    trial[kind]=dict(ns=samples,median=med)
                trials.append(trial)
            print('Build',rnd,flush=True)
    result=dict(wall=time.perf_counter()-start,checks=checks,compiler=cmd,plans=plans,compiles=compiles,trials=trials)
    for k in ['returns','mixed']:
        summary={}
        for name in names:
            medians=[r[k]['median'][name] for r in trials]
            diff=[r[k]['median'][name]-r[k]['median']['split_new'] for r in trials]
            summary[name]=dict(median=statistics.median(medians),paired_ns=statistics.median(diff),wins_for_new=sum(x>0 for x in diff))
        result[k]=summary
        print(k,summary,flush=True)
    (dest/'results.json').write_text(json.dumps(result,indent=1)+'\n')
if __name__=='__main__':run(Path(sys.argv[1]),Path(os.environ['OUT']))
