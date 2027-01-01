"""Verify the rewritten controller with the pinned engines and transport test."""
from check import whole,transport,struct,sys,readnet,Path
from parallel import Split,narrow
from discover import dump
import os
def main():
    g=readnet(sys.argv[1]);y=struct.unpack('<8192Q',Path(sys.argv[2]).read_bytes())
    whole(y,g)
    s,c=narrow(Split,'obelisk_step',g)
    (Path(os.environ['OUT'])/'step.h').write_text('#include <stdint.h>\n#include <immintrin.h>\ntypedef __m512i V;\n'+s.replace('static uint64_t','uint64_t')+'\n')
    dump('cost.json',c)
    import subprocess,tempfile,ctypes
    with tempfile.TemporaryDirectory() as d:
        lib=Path(d)/"step.so"
        subprocess.run(["gcc","-O3","-std=gnu11","-march=native","-shared","-fPIC","-x","c",Path(os.environ["OUT"])/"step.h","-o",lib],check=True)
        step=ctypes.CDLL(str(lib)).obelisk_step
        step.restype=ctypes.c_uint64
        assert all(step(x>>3,x&7,None)==r for x,r in enumerate(y))
    transport(g)
if __name__=='__main__':main()
