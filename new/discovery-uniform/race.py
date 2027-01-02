from packet import *
import subprocess,statistics,time,hashlib,random,tempfile,sys,re
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def race(dest,rounds):
    dest.mkdir(exist_ok=True)
    rng=random.Random(297212)
    t=time.perf_counter()
    Y=read(os.environ['F'])
    progs,plans=compile_all(Y,load(Y)[0])
    names=list(progs);builds=[];samples=[];checks={}
    groups=['returns','mixed','independent']
    emit=time.perf_counter()-t
    print('emit',emit,flush=True)
    for name in ('one','symbol','split'):
        (dest/(name+'.h')).write_text('#include <stdint.h>\n#include <immintrin.h>\ntypedef __m512i V;\ntypedef struct {uint64_t y,p;} P;\n'+progs[name].replace('static P '+name,'P obelisk_packet')+'\n')
    flags=['gcc','-O3','-march=native','-falign-functions=64','-std=gnu11']
    for r in range(rounds):
        order=names[r:]+names[:r];timing=names.copy();rng.shuffle(timing)
        body='\n'.join(progs[n] for n in order)+'\n#define COUNT 8\nstatic fn fs[COUNT]={'+','.join(timing)+'};\n'
        with tempfile.TemporaryDirectory() as td:
            d=Path(td);exe=d/'race';h=d/'logic.h';h.write_text(body)
            t0=time.perf_counter()
            subprocess.run(flags+['-I',d,'measure.c','-o',exe],check=True)
            t1=time.perf_counter()
            syms=subprocess.check_output(['nm','-S',exe],text=True)
            size={s.split()[3]:int(s.split()[1],16) for s in syms.splitlines() if len(s.split())==4 and s.split()[3] in names}
            assert set(size)==set(names)
            if not r:
                for n in ('tree','one','symbol','split','raw64','raw128'):
                    asm=subprocess.check_output(['objdump','-d','-M','intel','--no-show-raw-insn','--disassemble='+n,exe],text=True).split('<'+n+'>:\n')[1]
                    if n in ('tree','one'):
                        for line in asm.splitlines():
                            if '[' in line and 'lea ' not in line:assert '[rip' in line or '[rsp' in line or '[rbp' in line,line
                    (dest/(n+'.asm')).write_text(asm)
                (dest/'sizes.txt').write_text(subprocess.check_output(['size','-A',exe],text=True).replace(str(exe),'race'))
            builds.append(dict(code=order,timing=timing,compile=t1-t0,sha=sha(h),binary=sha(exe),sizes=size))
            cpus=sorted(os.sched_getaffinity(0));rng.shuffle(cpus)
            for cpu in cpus:
                log=subprocess.check_output(['taskset','-c',str(cpu),exe],cwd='../discovery-marker/machine',text=True)
                cells={g:{k:[] for k in names} for g in groups}
                for line in log.splitlines():
                    i,j,v,ch=line.split();g=groups[int(i)]
                    assert checks.setdefault(g,ch)==ch
                    cells[g][timing[int(j)]].append(float(v))
                assert all(len(z)==8 for g in cells.values() for z in g.values())
                samples.append(dict(r=r,cpu=cpu,cells=cells))
        print(r,flush=True)
    summary={}
    for g in groups:
        ns={k:[statistics.median(a['cells'][g][k]) for a in samples] for k in names}
        summary[g]={k:statistics.median(v) for k,v in ns.items()}
        print(g,summary[g])
    info=dict(flags=flags,emit=emit,builds=builds,checks=checks,plans=plans,samples=samples,summary=summary)
    (dest/'results.json').write_text(json.dumps(info,indent=1)+'\n')
if __name__=='__main__':race(Path(os.environ['OUT']),int(sys.argv[1]))
