from lower import *
from standalone.build import Direct47,Direct53
import json,ctypes,tempfile,hashlib,os,random,time,statistics,subprocess,re
def run(dest):
    start=time.perf_counter()
    rng=random.Random(480735)
    functions={};plans={}
    Y=read('../discovery-marker/machine/raw.bin')
    for k,cls in [('direct47',Direct47),('direct53',Direct53),('merge',Merge),('tree',Tree),('early',Early),('symbol',Memory),('dense',Dense),('raw',Raw)]:
        functions[k],plans[k]=cls().compile(k,Y)
    trials=[];checks={};compiles=[]
    native=[]
    table=struct.unpack('<8192Q',Path('../discovery-marker/machine/raw.bin').read_bytes())
    for k in ('direct53','direct47','tree','early'):
        h=dest/(k+'.h')
        h.write_text('#include <stdint.h>\n#include <immintrin.h>\ntypedef __m512i V;\n'+functions[k].replace('static uint64_t '+k,'uint64_t obelisk_step')+'\n')
        with tempfile.TemporaryDirectory() as tmp:
            if k.startswith('direct'):assert h.read_bytes()==(Path('../discovery-free')/k/'direct.h').read_bytes()
            lib=Path(tmp)/'step.so'
            t=time.perf_counter()
            subprocess.run(['gcc','-O3','-march=native','-std=gnu11','-x','c','-shared','-fPIC',h,'-o',lib],check=True)
            elapsed=time.perf_counter()-t
            if k=='tree':
                assembly=subprocess.check_output(['objdump','-d','-M','intel','--no-show-raw-insn','--disassemble=obelisk_step',lib],text=True)
                lines=assembly.split('<obelisk_step>:\n')[1].strip().splitlines()
                body='\n'.join(l.strip() for l in lines)+'\n'
                (dest/'assembly.txt').write_text(body)
                for line in lines:
                    if '[' in line and 'lea ' not in line:assert '[rip' in line or '[rsp' in line or '[rbp' in line,line
                    assert not re.search(r'\s(j\w+|call)\s',line)
            step=ctypes.CDLL(str(lib)).obelisk_step
            step.restype=ctypes.c_uint64
            step.argtypes=[ctypes.c_uint,ctypes.c_uint,ctypes.c_void_p]
            assert all(step(i>>3,i&7,None)==y for i,y in enumerate(table))
            native.append(dict(name=k,compile=elapsed,sha=hashlib.sha256(h.read_bytes()).hexdigest()))
    development=time.perf_counter()-start
    with tempfile.TemporaryDirectory() as tmp:
        tmp=Path(tmp)
        # Eight cyclic source orders. Independently permute the timing order.
        names=list(functions)
        for rnd in range(8):
            order=names[rnd:]+names[:rnd]
            timing=names.copy();rng.shuffle(timing)
            s='\n'.join(['#include <immintrin.h>','typedef __m512i V;']+[functions[k] for k in order]+['typedef uint64_t (*fn)(unsigned,unsigned,unsigned*);','#define COUNT 8','static fn fs[COUNT]={'+','.join(timing)+'};'])+'\n'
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
                    assert all(len(x)==16 for x in samples.values())
                    med={n:statistics.median(x) for n,x in samples.items()}
                    trial[kind]=dict(ns=samples,median=med)
                trials.append(trial)
            print('Build',rnd,flush=True)
    result=dict(wall=time.perf_counter()-start,checks=checks,native=native,development=development,compiler=cmd,plans=plans,compiles=compiles,trials=trials)
    for k in ['returns','mixed']:
        summary={}
        for name in names:
            medians=[r[k]['median'][name] for r in trials]
            diff=[r[k]['median'][name]-r[k]['median']['direct47'] for r in trials]
            summary[name]=dict(median=statistics.median(medians),paired_ns=statistics.median(diff),wins_over_47=sum(x<0 for x in diff))
        comparisons={}
        for j in ['direct53','direct47','tree']:
            comparisons[j]={}
            for n in names:
                diff=[r[k]['median'][n]-r[k]['median'][j] for r in trials]
                comparisons[j][n]=dict(median=statistics.median(diff),wins=sum(x>0 for x in diff),cells=len(diff))
        result[k+'_pairs']=comparisons
        result[k]=summary
        print(k,summary,flush=True)
    (dest/'results.json').write_text(json.dumps(result,indent=1)+'\n')
if __name__=='__main__':run(Path(os.environ['OUT']))
