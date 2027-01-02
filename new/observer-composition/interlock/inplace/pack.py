"""Compile one binary dispatch tape and representative fixtures."""
from check import E,U,DEC,utter,live,step,B,verify,sha256,Path,sys
import struct
lib,program,turns=verify()
keys=list(lib)
raw=bytearray()
for k,w in lib.items():
    raw+=struct.pack('<H',len(w))+bytes(8*i+j for i,j in w)
for k,p in program:
    raw+=bytes([keys.index(k)])+sum(x<<(3*i)for i,x in enumerate(p)).to_bytes(3,'little')
assert len(raw)==548854+2*37+4*23985 and turns==357180390
root=Path(sys.argv[1])
(root/'tape.bin').write_bytes(raw)
print('tape bytes',len(raw),'sha256',sha256(raw).hexdigest(),file=sys.stderr)
def bind(v,e):
    return tuple(v[i] for i in (*e,*[j for j in range(8)if j not in e]))
with (root/'fixtures.txt').open('w')as f:
    for n,g in [('E',E),('U',U),('V',U)]:
        w=utter(DEC['words'][n])
        v=live(g,w[:-1]);a=w[-1]
        y=step(v,*a)
        h=live(g,w[:1]);L=next(t[-1]for t in DEC['states']if t[:2]==[n,1])
        reject=next((i,j)for i in range(8)for j in range(8)if B(h[i],h[j])and [i,j] not in L)
        for stage,e,x,z in [('open',w[0],g,step(g,*w[0])),('use',a,v,y),('undo',a,y,v),('deny',reject,h,h)]:
            assert B(x[e[0]],x[e[1]])
            print(n+'-'+stage+'-'+''.join(map(str,e)),*bind(x,e),*bind(z,e),file=f)
