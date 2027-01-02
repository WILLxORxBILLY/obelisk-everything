"""Read the emitted HQS assembly back. Simulate its pulses independently."""
from circuits import *
from pytket.circuit import OpType
def parse(path):
    items=[]
    q=circuit_from_qasm_str(path.read_text())
    for t in q.get_commands():
        w=[b.index[0] for b in t.qubits]
        if t.op.type==OpType.Measure:
            assert [i.index[0] for i in t.bits]==w
            continue
        if t.op.type==OpType.Barrier:continue
        p=list(map(float,t.op.params))
        if t.op.type==OpType.PhasedX:
            assert p[1] in (0,.5)
            key='XY'[int(p[1]*2)]
        elif t.op.type==OpType.Rz:key='Z'
        else:
            assert t.op.type==OpType.ZZPhase
            key='ZZ'
        items.append((key,p[0],*w))
    return items
def state(n,gates,initial=0):
    sites=list(range(n)) if n<28 else [*range(8),24,25,26,27]
    seq=np.arange(1<<len(sites))
    r=np.zeros(len(seq),complex);r[initial]=1
    for k,t,*w in gates:
        masks=[1<<sites.index(x) for x in w]
        idx=seq^masks[0] if k in ('X','Y') else seq
        if k=='X':m=1
        elif k=='Y':m=1j*(2*((seq&masks[0])!=0)-1)
        else:m=reduce(lambda x,y:x*y,[1-2*((seq&v)!=0) for v in masks])
        r=np.cos(t*np.pi/2)*r-1j*np.sin(t*np.pi/2)*m*r[idx]
    assert abs(np.linalg.norm(r)-1)<1e-10
    return r
def parity_mean(p,m):
    return sum(x*(-1)**parity(i&m) for i,x in enumerate(p))
def verify(out):
    loc=out/'qasm'
    for a in (*E,7,'stop'):
        gates=parse(loc/f'body_{a}.qasm')
        got=np.stack([state(4,gates,k) for k in range(16)],axis=1)
        theta=np.pi/(8 if a=='stop' else 4)
        want=np.cos(theta)*np.eye(16)+np.sin(theta)*matrix(1 if a=='stop' else a)
        assert np.allclose(got,want,atol=1e-12)
        assert sum(o[0]=='ZZ' for o in gates)==1
    kbody=parse(loc/'body_K.qasm')
    assert sum(o[0]=='ZZ' for o in kbody)==11
    # Two disjoint factors: eight label coordinates and data controlled by j.
    lab=[o for o in kbody if max(o[2:])<8]
    dat=[o for o in kbody if max(o[2:])>=8]
    # Local Rz on j belongs to both CZs and the label CX. Check product phases jointly.
    # Move the two data-control local Z gates out of lab by phase cancellation.
    assert all(set(o[2:])<={0,24,25,26,27} for o in dat)
    assert all(o[0] in ('ZZ','Z') for o in lab if 0 in o[2:])
    for v in range(256):
        r=state(8,lab,v)
        assert abs(r[circuit(v)])>1-1e-10
        if v==0:global0=r[0]
        assert abs(r[circuit(v)]-global0*(-1)**(v&1))<1e-10
    gates=[(k,t,*[x-24 if x else 4 for x in w]) for k,t,*w in dat]
    got=np.stack([state(5,gates,x) for x in range(32)],axis=1)
    target=np.eye(32)
    target[16:,16:]=-(np.eye(16)+matrix(7))@(np.eye(16)+matrix(1))/2
    assert np.allclose(got,got[0,0]*target,atol=1e-11)
    cases=json.loads((out/'manifest.json').read_text())
    D=Counter();P=Counter();dist={}
    for key,case in cases.items():
        p=abs(state(case['sites'],parse(loc/(key+'.qasm'))))**2
        dist[key]={hex((i&255)|((i>>8)<<24)):float(v) for i,v in enumerate(p) if v>1e-12}
        if case['kind']=='actor':assert p[case['target']]>1-1e-10
        if case['kind']=='scan':
            a=case['axis']
            e=parity_mean(p,1 if a=='Z' else 3)
            t=case['step']*np.pi/16
            assert abs(e-(np.sin(t) if a=='X' else np.cos(t)))<1e-10
        if case['kind']=='K':
            v=case['variant'];s=case['setting']
            if s.startswith('D'):D[v]+=p[0 if s=='D0' else 237]
            else:P[v]+=parity_mean(p,237|(6<<8))/4
    for v,score in zip(['main','phase','wrong'],[1,0,0]):
        assert abs(D[v]+P[v]-.5-score)<1e-10
        print(v,'D, W',round(D[v],5),round(D[v]+P[v]-.5,5))
    (out/'ideal.json').write_text(json.dumps(dist,separators=(',',':'))+'\n')
    print('303 parsed bodies and experiments; all joint label and data unitaries, all endpoints, scan and controls passed')
if __name__=='__main__':verify(Path(sys.argv[1]))
