"""Bundle only Tree's implementation and validation, dropping unused experiments."""
from pathlib import Path
import sys
s=Path('lower.py').read_text()
def section(x,y):return s[s.index(x):s.index(y,s.index(x))]
def dedent(t):return ''.join(x[4:] if x.strip() else x for x in t.splitlines(True))
t=Path('relation.py').read_text()+'\n'+section('from itertools','def derive')+section('def arr','class Memory')+section('def quotient','class Registers')
t+='class Tree:\n'+section('    def compile(self,name,Y):\n        p,idx,R,B,diff,abc=(quotient','        if self.early:').replace('(quotient if self.exact else derive)','quotient')
t+=dedent(section("            i=op('index',f'_mm512_add_epi8","        stat=unpack"))
t+=section('        stat=unpack',"        if self.mode=='byte'")
t+=dedent(section('            def lit(d):',"            if self.mode=='literal':"))
t+=dedent(dedent(section('                terms=[expand(d) if any(d)',"            if self.mode=='merge' and not")))
t+=section("        r=op('gate'","class Literal")
t+='''
import sys,ctypes,time,hashlib,subprocess,json
if not __debug__:raise RuntimeError("Assertions must be enabled")
def main(path,out):
    start=time.perf_counter()
    Y=read(path)
    fn,plan=Tree().compile("obelisk_step",Y)
    body="#include <stdint.h>\\n#include <immintrin.h>\\ntypedef __m512i V;\\n"+fn.replace("static uint64_t","uint64_t")+"\\n"
    dest=Path(out).resolve()
    dest.mkdir()
    h=dest/"tree.h"
    h.write_text(body)
    (dest/"plan.json").write_text(json.dumps(plan,sort_keys=True,indent=1)+"\\n")
    emit=time.perf_counter()
    lib=dest/"step.so"
    subprocess.run(["gcc","-O3","-march=native","-std=gnu11","-x","c","-shared","-fPIC",h,"-o",lib],check=True)
    step=ctypes.CDLL(str(lib)).obelisk_step
    step.restype=ctypes.c_uint64
    step.argtypes=[ctypes.c_uint,ctypes.c_uint,ctypes.c_void_p]
    compiled=time.perf_counter()
    for i,y in enumerate(Y):assert step(i>>3,i&7,None)==y,i
    print("Verified",len(Y),"replies",hashlib.sha256(h.read_bytes()).hexdigest())
    print("Emit, compile, verify seconds",emit-start,compiled-emit,time.perf_counter()-compiled)
if __name__=="__main__":main(*sys.argv[1:])
'''
Path(sys.argv[1]).write_text(t)
