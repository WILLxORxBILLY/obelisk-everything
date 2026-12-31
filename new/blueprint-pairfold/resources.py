"""Recompute installation, routing, phase and audit counts for the three contracts."""
from guard import Guard, Tagged
from emit import *
import collections
def evaluate(cls,name):
    a=cls().build()
    L=load()
    ops=L+a.cmd+L[::-1]
    raw=lzma.decompress((ROOT/'native'/(name+'.obl.xz')).read_bytes())
    turn=sum(k for t,s,k in ops)
    body=raw.split(b'nilp = other(axis0,axis0)\n')[1].split(b'case observed = ')[0]
    assert body.count(b'turn(')==turn and body.count(b'other(')==len(ops)-turn
    print(name,'live plus inverse',len(ops),'turn',turn,'other',len(ops)-turn,'slots',a.high)
    print('routes',len({(t,s) for t,s,k in ops}),'body',len(body),'bytes',body.count(b'\n'),'SSA assignments','sha256',digest(body))
    core=a.report()
    print('cut, position, turns, others | before load offset')
    for row in a.groups:print(*row)
    print('all source uses of installed taps',*[sum(s==k for t,s,b in ops) for k in (9,10,11)])
    print('sensor probes, pre+mid incl continuation, forward',(3 if cls is Guard else 1)*4*2*12)
    print('full access per direction',len(ops)//2,'commands')
    print('controller counter bits incl halt',len(ops).bit_length(),'unpacked instructions',len(ops)*23,'bits')
    print('external input table',33**2,'binary comparisons')
    return a
if __name__=='__main__':
    d=Path(sys.argv[1])
    for c,f in [(Walk,'Base'),(Tagged,'Tagged'),(Guard,'Guarded')]:
        a=evaluate(c,f)
        if c==Guard:
            (d/'guard.bin').write_bytes(tape(a.cmd))
            (d/'guard.json').write_text(json.dumps(a.report(),indent=2)+'\n')
