"""Use one identical binary for all runs. Retain the full sample distribution."""
import os,hashlib,statistics,json,time,sys,subprocess,tempfile
from pathlib import Path
names=['split','small','wide','raw','packed']
start=time.perf_counter()
with tempfile.TemporaryDirectory() as t:
    f=Path(t)/'bench'
    subprocess.run(['gcc','-O3','-std=gnu11','-I','machine','measure.c','-o',f],check=True)
    compile_time=time.perf_counter()-start
    sha=hashlib.sha256(f.read_bytes()).hexdigest()
    data=[]
    for h in range(3):
        for cpu in sorted(os.sched_getaffinity(0),reverse=h==1):
            output=subprocess.check_output(['taskset','-c',str(cpu),f],cwd='machine',text=True)
            row=dict(cpu=cpu,run=h)
            for j,s in enumerate(['returns','mixed']):
                d={n:[] for n in names}
                for line in output.splitlines():
                    i,k,v,z=line.split()
                    if int(i)==j:d[names[int(k)]].append(float(v))
                assert all(len(a)==11 for a in d.values())
                med={k:statistics.median(v) for k,v in d.items()}
                row[s]=dict(median=med,ns=d)
            print(cpu,h,*(round(row['returns']['median'][n],2) for n in names),flush=True)
            data.append(row)
    report=dict(sha256=sha,compile=compile_time,wall=time.perf_counter()-start,measurements=data)
    Path(sys.argv[1]).write_text(json.dumps(report,indent=2)+'\n')
