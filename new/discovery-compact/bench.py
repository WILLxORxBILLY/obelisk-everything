from compact import *
from machine import netcode
import statistics,time,tempfile,subprocess,os,hashlib
def source(base):
    bank=dict(original=here.parent/'discovery-marker/route/rank0.json')
    for key in ('prior','compact','split','paired','fusion','rebase'):
        bank[key]=base/'simplify'/(key+'.json')
    f=[]
    for n,p in bank.items():
        f.append(netcode('step_'+n,json.loads(p.read_text()),False).replace('static inline','__attribute__((noinline,noclone)) static'))
    f.append('typedef uint64_t (*fn)(unsigned, unsigned, unsigned*);')
    f.append('#define COUNT '+str(len(bank)))
    f.append('static fn fs[COUNT]={'+','.join('step_'+k for k in bank)+'};')
    return list(bank),'\n'.join(f)+'\n'
def main():
    start=time.perf_counter()
    names,s=source(Path(sys.argv[1]))
    with tempfile.TemporaryDirectory() as d:
        dest=Path(d);f=dest/'bench'
        (dest/'logic.h').write_text(s)
        t=time.perf_counter()
        subprocess.run(['gcc','-O3','-std=gnu11','-I',d,'measure.c','-o',f],check=True)
        c=time.perf_counter()
        records=[];checks={}
        for cpu in sorted(os.sched_getaffinity(0)):
            output=subprocess.check_output(['taskset','-c',str(cpu),f],cwd=here.parent/'discovery-marker/machine',text=True)
            row={'cpu':cpu}
            for i,kind in enumerate(['returns','mixed']):
                samples={n:[] for n in names}
                for line in output.splitlines():
                    j,k,v,h=line.split()
                    if int(j)==i:
                        samples[names[int(k)]].append(float(v))
                        assert checks.setdefault(kind,h)==h
                assert all(len(x)==len(names)*2 for x in samples.values())
                med={n:statistics.median(x) for n,x in samples.items()}
                row[kind]=dict(ns=samples,median=med)
            print(cpu,{n:round(v,1) for n,v in row['returns']['median'].items()},flush=True)
            records.append(row)
        report=dict(source=hashlib.sha256(s.encode()).hexdigest(),executable=hashlib.sha256(f.read_bytes()).hexdigest(),
            compile=c-t,elapsed=time.perf_counter()-start,checks=checks,runs=records,
            totals={k:{n:statistics.median(r[k]['median'][n] for r in records) for n in names} for k in ['returns','mixed']})
        print(report['totals'])
        Path(sys.argv[2]).write_text(json.dumps(report,indent=2)+'\n')
if __name__=='__main__':main()
