import time,tempfile,sys,json,statistics,subprocess
from pathlib import Path
wd=Path(sys.argv[1]).resolve()
with tempfile.TemporaryDirectory() as d:
    exe=Path(d)/'bench'
    t=time.perf_counter()
    subprocess.run(['gcc','-O3','-std=gnu11','-I',wd,'measure.c','-o',exe],check=True)
    c=time.perf_counter()
    raw=subprocess.check_output([exe],cwd=wd,text=True)
    end=time.perf_counter()
    names=['split','small','wide','raw','packed']
    data=dict(compile=c-t,run=end-c,compiler=subprocess.check_output(['gcc','--version'],text=True).splitlines()[0],binaryBytes=exe.stat().st_size)
    for s,k in enumerate(['returns','mixed']):
        samples={n:[] for n in names};checksums={}
        for line in raw.splitlines():
            i,m,f,h=line.split()
            if int(i)==s:
                n=names[int(m)]
                samples[n].append(float(f))
                assert checksums.setdefault(n,h)==h
        assert all(len(v)==11 for v in samples.values())
        assert len(set(checksums[n] for n in names[:3]))==len(set(checksums[n] for n in names[3:]))==1
        med={k:statistics.median(v) for k,v in samples.items()}
        print(k,med)
        data[k]=dict(median=med,ns=samples,checksums=checksums)
    print('compile',c-t,'run',end-c)
    Path(sys.argv[2]).write_text(json.dumps(data,indent=2)+'\n')
