"""Independent sparse-vector smoke test on the exported 82-site program.
This numerical check supplements the separate exact matrix identities."""
from aperture import *
from compiler import control,ref
from math import cos,sin,pi,sqrt
def direct(start,program):
    v=start
    peak=len(v)
    for a,*w in program:
        assert len(set(w))==4 and all(0<=i<82 for i in w)
        x,z=xz(a or 1)
        x=sum(1<<w[i] for i in bits(x))
        z=sum(1<<w[i] for i in bits(z))
        c,s=(cos(pi/4),sin(pi/4)) if a else (cos(pi/8),sin(pi/8))
        if phase(a or 1):s=-s
        b={}
        for k,t in v.items():
            b[k]=b.get(k,0)+c*t
            b[k^x]=b.get(k^x,0)+(-s if parity(k&z) else s)*t
        v={k:t for k,t in b.items() if abs(t)>1e-11}
        peak=max(peak,len(v))
    return v,peak
def start(x,y,d):return control(x)|(ref(y)<<37)|(d<<74)
def test(out):
    p=json.loads((out/'pulses.json').read_text())
    v={}
    want={}
    cases=[(1,0,0),(260,2,13),(4,445,1),(515,352,8)]
    for i,(x,y,d) in enumerate(cases):
        v[start(x,y,d)]=(-1)**i/2
        m=I
        if joint(x):
            for a in (1,7):
                m=(I+pauli(*xz(a),phase(a)))@m
                y=P(a,y)
            m=m/2
        for b in range(16):
            if m[b,d]:want[start(K(x),y,b)]=m[b,d]*(-1)**i/2
    got,peak=direct(v,p)
    assert len(got)==len(want) and set(got)==set(want)
    assert max(abs(got[i]-want[i]) for i in got)<1e-9
    print('82-site export sparse-vector superposition passed; peak support',peak,'tolerance 1e-9')
if __name__=='__main__':test(Path(sys.argv[1]))
