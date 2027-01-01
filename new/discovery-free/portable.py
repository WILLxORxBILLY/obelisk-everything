"""Extract only the standard-library dependencies of the direct compiler."""
from quotient import *
import inspect
preamble='''"""Compile one full controller relation. Run python3 -I -S build.py raw.bin output"""
from pathlib import Path
import functools,itertools,sys,json,struct,hashlib,time,subprocess,ctypes
from collections import Counter
if not __debug__:raise RuntimeError("Run with assertions enabled")
'''
main='''
def main(path,out):
    start=time.perf_counter()
    data=Path(path).read_bytes()
    Y=struct.unpack('<8192Q',data)
    fn,proof=Direct47().compile('obelisk_step',Y)
    body='#include <stdint.h>\\n#include <immintrin.h>\\ntypedef __m512i V;\\n'+fn.replace('static uint64_t','uint64_t')+'\\n'
    d=Path(out).resolve()
    d.mkdir()
    header=d/'direct.h';header.write_text(body)
    (d/'coordinates.json').write_text(json.dumps(proof,sort_keys=True,separators=(',',':'))+'\\n')
    lib=d/'step.so'
    subprocess.run(['gcc','-O3','-march=native','-std=gnu11','-x','c','-shared','-fPIC',header,'-o',lib],check=True)
    f=ctypes.CDLL(str(lib)).obelisk_step
    f.restype=ctypes.c_uint64;f.argtypes=[ctypes.c_uint,ctypes.c_uint,ctypes.c_void_p]
    for i,y in enumerate(Y):
        assert f(i>>3,i&7,None)==y,i
    print('Verified',len(Y),'calls in',time.perf_counter()-start,'seconds')
    print('Header SHA256',hashlib.sha256(header.read_bytes()).hexdigest())
if __name__=='__main__':main(*sys.argv[1:])
'''
body=preamble+'\n'.join(inspect.getsource(x) for x in [pack,bitlist,Span,space,reduced,packpins,intervals,factor53,freepins])
body+='\nclass Rank:\n'+''.join(inspect.getsource(x) for x in [Code.__init__,Code.op,Code.vec,Code.xor,Early.linear,Rank.select])
body+='\n'+inspect.getsource(Direct53)+'\n'+inspect.getsource(Direct47)+main
Path(sys.argv[1]).write_text(body)
