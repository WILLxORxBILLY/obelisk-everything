import hashlib,statistics,sys,os,time,subprocess,tempfile,shutil,json
from pathlib import Path
def run(source,out):
    t=time.perf_counter()
    with tempfile.TemporaryDirectory() as tmp:
        d=Path(tmp)
        data=list(source.glob('*.bin'))+[Path('../discovery-marker/machine')/n for n in ['returns.bin','raw.bin']]
        for p in data:shutil.copy(p,d/p.name)
        cmd=['gcc','-O3','-march=native','-std=gnu11','-falign-functions=64','queue.c']
        subprocess.run(cmd+['-o',d/'bench'],check=True)
        compiled=time.perf_counter()
        names=['raw','single','unroll','pair']
        result=dict(cmd=cmd,compile=compiled-t,sha=hashlib.sha256((d/'bench').read_bytes()).hexdigest(),trials=[],checks={})
        cpu=sorted(os.sched_getaffinity(0))
        for i in range(3):
            for c in cpu[i:]+cpu[:i]:
                r=subprocess.check_output(['taskset','-c',str(c),'./bench'],text=True,cwd=d)
                rec=dict(cpu=c,trial=i)
                for j,k in enumerate(['returns','mixed']):
                    dat={n:[] for n in names}
                    for line in r.splitlines():
                        s,m,v,h=line.split()
                        if int(s)==j:
                            assert result['checks'].setdefault(k,h)==h
                            dat[names[int(m)]].append(float(v))
                    assert all(len(v)==16 for v in dat.values())
                    rec[k]=dict(ns=dat,median={n:statistics.median(v) for n,v in dat.items()})
                result['trials'].append(rec)
        result['wall']=time.perf_counter()-t
        for k in ['returns','mixed']:
            result[k]={}
            for n in names:
                a=[r[k]['median'][n] for r in result['trials']]
                diff=[v-r[k]['median']['pair'] for v,r in zip(a,result['trials'])]
                result[k][n]=dict(ns=statistics.median(a),paired=statistics.median(diff),wins=sum(v>0 for v in diff))
            print(k,result[k])
        out.write_text(json.dumps(result,indent=1)+'\n')
if __name__=='__main__':run(Path(sys.argv[1]),Path(sys.argv[2]))
