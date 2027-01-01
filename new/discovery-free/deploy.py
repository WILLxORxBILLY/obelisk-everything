"""Cold process, starting from the raw binary relation, through a checked shared library."""
import time
start=time.perf_counter()
import sys,resource,subprocess,struct,ctypes,tempfile,json,os,hashlib
from pathlib import Path
from quotient import Direct47
f=Path(sys.argv[1]);data=f.read_bytes();Y=struct.unpack('<8192Q',data)
dest=Path(os.environ['OUT'])
load=time.perf_counter()
body,plan=Direct47().compile('obelisk_step',Y)
header='#include <stdint.h>\n#include <immintrin.h>\ntypedef __m512i V;\n'+body.replace('static uint64_t','uint64_t')+'\n'
h=dest/'direct.h';h.write_text(header)
emit=time.perf_counter()
with tempfile.TemporaryDirectory() as tmp:
    lib=Path(tmp)/'step.so'
    subprocess.run(['gcc','-O3','-march=native','-std=gnu11','-x','c','-shared','-fPIC',h,'-o',lib],check=True)
    build=time.perf_counter()
    step=ctypes.CDLL(str(lib)).obelisk_step
    step.restype=ctypes.c_uint64
    step.argtypes=[ctypes.c_uint,ctypes.c_uint,ctypes.c_void_p]
    assert all(step(i>>3,i&7,None)==y for i,y in enumerate(Y))
end=time.perf_counter()
info=dict(load=load-start,emit=emit-load,build=build-emit,check=end-build,total=end-start,rows=len(Y),
          relation=hashlib.sha256(data).hexdigest(),header=hashlib.sha256(h.read_bytes()).hexdigest())
print(info)
(dest/'stages.json').write_text(json.dumps(info,indent=1)+'\n')
