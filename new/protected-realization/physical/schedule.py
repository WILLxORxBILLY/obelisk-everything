"""Physical straight-line K on the loaded narrow chart. Positive whole turns
and uniform half-time stops only. Placement lists give ordered data sites."""
from aperture import *
from compiler import simulate,control,ref,J
from midpoint import emit
from collections import Counter
def lower(k):
    def wire(i):return 74+i if i<4 else J if i==4 else 78
    for name in ['ctrl','ref']:
        yield from k[name]
    for op,*a in k['body']:yield [op,*map(wire,a)]
def expand(cmds):
    for name,*a in cmds:
        if name!='CCX':yield (name,*a);continue
        yield ('H',a[-1])
        for op,*args in emit():
            if op=='stop':yield ('stop',*a,79)
            else:yield (op,*[[*a,79][k] for k in args])
        yield ('H',a[-1])
def physical(cmds):
    w=words()
    for op,*args in cmds:
        if op=='stop':yield [0,*args];continue
        # Reuse idle sites from this quartet if possible. 78 is work. 79..81 are borrowed.
        a=args+[i for i in (79,80,81,78) if i not in args][:4-len(args)]
        assert len(a)==len(set(a))==4
        for actor in w[op]:yield [actor,*a]
def verify(k):
    for x in CTRL:
        assert simulate(k['ctrl'],control(x))==control(K(x))
        assert (control(x)>>J&1)==joint(x)==joint(K(x))
    for g,j in product(range(512),range(2)):
        y=simulate(k['ref'],(ref(g)<<37)|(j<<J))
        assert y==((ref(P(7,P(1,g)) if j else g)<<37)|(j<<J))
    for j in (0,1):
        q=np.eye(64,dtype=np.int64)
        for o in k['body']:q=gate(o,6)@q
        v=(I+pauli(*xz(7),phase(7)))@(I+pauli(*xz(1),phase(1))) if j else 2*I
        assert np.array_equal(q[:,16*j:16*j+16],np.pad(v,((16*j,48-16*j),(0,0))))
    print('K all 480 controllers, 1024 reference-flag pairs and two 16-column signed data paths')
if __name__=='__main__':
    out=Path(sys.argv[1])
    k=json.loads((out/'gates.json').read_text())['K']
    verify(k)
    ops=list(expand(lower(k)))
    s=list(physical(ops))
    assert Counter(x[0] for x in ops)==dict(CX=466,H=44,CZ=169,Z=168,stop=168)
    assert len(s)==33112+168 and max(max(x[1:]) for x in s)==81
    assert all(a in [*E,0] and len(set(w))==4 for a,*w in s)
    (out/'pulses.json').write_text(json.dumps(s,separators=(',',':'))+'\n')
    print('calibrated K: 33112 whole, 168 half stops, peak unencoded 82, sites 0..81')
