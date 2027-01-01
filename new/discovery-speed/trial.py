"""Pinned, interleaved trials using the previous exact C verifier and both dependent streams."""
from packed import *
def measure(nets,refs,dest,make=header,flags=['-march=native']):
    start=time.perf_counter()
    names,s,stats=make(nets,refs)
    (dest/'logic.h').write_text(s)
    harness=Path('../discovery-compact/measure.c').resolve()
    binary=(dest/'bench').resolve()
    t=time.perf_counter()
    cmd=['gcc','-O3',*flags,'-std=gnu11']
    subprocess.run(cmd+['-I',dest.resolve(),harness,'-o',binary],check=True)
    c=time.perf_counter()
    records=[];checks={}
    for cpu in sorted(os.sched_getaffinity(0)):
        output=subprocess.check_output(['taskset','-c',str(cpu),binary],cwd='../discovery-marker/machine',text=True)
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
        records.append(row);print(cpu,{n:round(v,2) for n,v in row['mixed']['median'].items()},flush=True)
    report=dict(source=hashlib.sha256(s.encode()).hexdigest(),executable=hashlib.sha256(binary.read_bytes()).hexdigest(),
        compile=c-t,elapsed=time.perf_counter()-start,checks=checks,runs=records,cmd=cmd,plan=stats,
        totals={k:{n:statistics.median(r[k]['median'][n] for r in records) for n in names} for k in ['returns','mixed']})
    print(report['totals'])
    binary.unlink()
    (dest/'cpu.json').write_text(json.dumps(report,indent=2)+'\n')
    return report
if __name__=='__main__':measure(bank(),['ref','equal'],Path(os.environ['OUT']))
