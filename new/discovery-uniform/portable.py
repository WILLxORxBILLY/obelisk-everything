from pathlib import Path
import sys
def src(p):return Path(p+'.py').read_text()
p=src('packet')
s=src('../discovery-nonlinear/relation')+src('fold')+src('fixed').split('from fold import find,key')[1]
s+="""
import json,ctypes,time,sys,subprocess
class P(ctypes.Structure):
    _fields_=[('y',ctypes.c_uint64),('p',ctypes.c_uint64)]
def inverse(Y):
    D,shift,_=extract(Y)
    inv=[]
    for i,y in enumerate(Y):
        x=i>>3;z=y>>shift&1023
        if z==x:t=i&7
        else:t,=[j for j in range(8) if (Y[z*8+j]>>shift&1023)==x]
        inv.append(z*8+t)
    assert all(inv[k]==i for i,k in enumerate(inv))
    return inv
"""
s+=p[p.index('def compile_all'):p.index('    for name,cls')].replace('compile_all(Y,inv)','generate(Y,inv,mode)')
s+=p[p.index('    for name,cls'):p.index('    for name,g,peer')].replace("[('tree',Tree),('one',Fold)]","([('one',Fold)] if mode=='one' else [])")
s+=p[p.index("    emit('raw64'"):p.index("    emit('raw128'")].replace("    emit(","    if mode=='raw64':emit(")
s+="    if mode in ('one','raw64'):return bodies,records\n"
s+=p[p.index('    D,s,b=extract') :].replace("('split','symbol')","(mode,)")
s+="""
def run(mode,path,out):
    start=time.perf_counter()
    Y=read(path);inv=inverse(Y)
    stage=time.perf_counter()
    bodies,plans=generate(Y,inv,mode)
    dest=Path(out).resolve();dest.mkdir()
    h=dest/(mode+'.h')
    h.write_text('#include <stdint.h>\\n#include <immintrin.h>\\ntypedef __m512i V;\\ntypedef struct {uint64_t y,p;} P;\\n'+bodies[mode].replace('static P '+mode,'P obelisk_packet')+'\\n')
    (dest/'plan.json').write_text(json.dumps(plans[mode],sort_keys=True)+'\\n')
    t=time.perf_counter()
    lib=dest/'step.so'
    subprocess.run(['gcc','-O3','-march=native','-falign-functions=64','-std=gnu11','-x','c','-shared','-fPIC',h,'-o',lib],check=True)
    f=ctypes.CDLL(str(lib)).obelisk_packet
    f.argtypes=[ctypes.c_uint,ctypes.c_uint];f.restype=P
    ready=time.perf_counter()
    for i,y in enumerate(Y):
        q=f(i>>3,i&7);assert (q.y,q.p)==(y,inv[i]),i
    print(json.dumps(dict(mode=mode,bytes=lib.stat().st_size,inverse=stage-start,emit=t-stage,compile=ready-t,check=time.perf_counter()-ready)))
if __name__=='__main__':
    if not __debug__:raise RuntimeError('assertions required')
    assert sys.argv[1] in ('one','raw64','symbol','split')
    run(*sys.argv[1:])
"""
Path(sys.argv[1]).write_text(s)
