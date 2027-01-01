"""Compile and verify one controller with no benchmark or comparator in the binary."""
from narrow import *
from ctypes import CDLL,c_uint,c_uint64,c_void_p
def deploy(path,F,out):
    net=readnet(path)
    code,plan=narrow(Direct,'obelisk_step',net)
    code='#include <stdint.h>\n#include <immintrin.h>\ntypedef __m512i V;\n'+code.replace('static uint64_t','uint64_t')+'\n'
    h=out/'logic.h';h.write_text(code)
    with tempfile.TemporaryDirectory() as d:
        f=Path(d)/'step.so'
        subprocess.run(['gcc','-O3','-march=native','-falign-functions=64','-std=gnu11','-x','c','-shared','-fPIC',h,'-o',f],check=True)
        step=CDLL(str(f)).obelisk_step
        step.argtypes=[c_uint,c_uint,c_void_p];step.restype=c_uint64
        result=b''.join(step(x>>3,x&7,None).to_bytes(8,'little') for x in range(8192))
        assert result==Path(F).read_bytes()
        dump('cpu.json',dict(plan=plan,checks=hashlib.sha256(result).hexdigest(),bytes=f.stat().st_size))
if __name__=='__main__':deploy(sys.argv[1],sys.argv[2],Path(os.environ['OUT']))
