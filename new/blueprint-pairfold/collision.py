"""The walk alone. Initial margins are intentionally different."""
from emit import *
P=table({(0,0):1,(1,2):2,(3,4):2,(5,5):19})
N=table({(0,1):2,(2,3):2,(4,5):2,(5,5):18})
assert P!=N and step(P)==step(N) and sum(P)==sum(N)==24

def make(x):
    p=Walk()
    start=len(p.cmd)
    addr=p.tick(T,7)[0]
    p.group('step')
    p.flip(p.cmd[:])
    p.group('undo')
    s=Source(p,*model(x,0,1))
    port=load()
    a=len(port)
    t=len(p.cmd)//2
    p.cmd=port+p.cmd+list(reversed(port))
    cuts={a:list(enumerate(flat(x,[5]*21),13)),a+t:list(enumerate(flat(step(P),[7]*21),addr)),
          len(p.cmd):list(enumerate(s.boot))}
    raw,q=s.render(cuts,{},tuple(range(8)))
    return raw,q,sum(k for _,_,k in p.cmd),len(p.cmd),p.high
if __name__=='__main__':
    src=(ROOT/'peers/Delay.obl').read_bytes()
    print('Delay',len(src),interpreter(sys.argv[1],src,{}),digest(src))
    for label,x in [('P',P),('N',N)]:
        raw,q,turns,n,width=make(x)
        path=ROOT/'native'/(label+'.obl')
        if '--record' in sys.argv:path.write_bytes(raw)
        assert path.read_bytes()==raw
        tests=interpreter(sys.argv[1],raw,q)
        print(label,csv(step(x)),len(raw),n,turns,width,sum(map(len,q.values())),tests,digest(raw))
