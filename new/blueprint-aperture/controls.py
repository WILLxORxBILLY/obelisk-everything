"""Full operator, minimal clone and halted prefix."""
from feedback import *
def full():
    n=Native(cells(0)+[(f'b{i}',a) for i,a in enumerate(actors(1))])
    tests=[]
    for i,x in enumerate(['a0','a1','a2','a3','p0','p1','p2','p3']):
        bits=[]
        for bank in ['a','b']:
            line=[bank+str(j) for j in range(4)]+['p'+str(j) for j in range(4)]
            mid=[n.do('turn',a,x) for a in line]
            z=n.xor(*[n.xor(q,x) for q in mid])
            bits.append([n.tap(f'{p}{j}',z) for p in 'ap' for j in range(4)])
            tests.extend(n.xor(n.do('turn',a,q),x) for a,q in zip(line,mid))
        n.audit([n.xor(u,v) for u,v in zip(*bits)],[0]*8)
        n.audit(bits[0],[int(j==i) for j in range(8)])
    n.cut('both')
    for v in tests:n.audit([n.tap(f'{p}{j}',v) for p in 'ap' for j in range(4)],[0]*8)
    return n
def halt():
    n=sample(I,0,0)[0]
    n.lines=n.lines[:n.cuts['return']]
    n.cuts={k:v for k,v in n.cuts.items() if v<=len(n.lines)}
    n.tests=[]
    n.audit(['accepted','advance'],[1,1])
    return n
def tiny():
    n=Native([('p0',1),('p1',2),('twin',1)])
    n.new('[line(p0,p1),line(twin,p1)]','case names')
    val=[];belief=[];claim=[];where=[]
    for actor,launch,probe,hit,match,true in [
        ('p0','p1','p0',1,1,1),('twin','p1','twin',1,0,0),
        ('p0','nilp','p0',0,1,0),('twin','p1','p0',1,1,0)]:
        tag=n.tap(probe,'names')
        ok=n.do('covers','[0,0]',n.mul(tag,'[0,1]'))
        mid=n.do('braid',actor,launch)
        active=n.tap(launch,mid)
        end=n.do('braid',actor,mid)
        rolled=n.tap(launch,end)
        accept=n.mul(ok,active)
        detector=n.tap(actor,'names')
        measured=n.do('covers','[0,0]',n.mul(detector,'[0,1]'))
        loc=n.mul(measured,active)
        val.append(active);belief.append(accept);claim.append(true);where.append(loc)
        n.audit([active,rolled,ok,accept,loc],[hit,0,match,hit*match,true])
        n.cut('call'+str(n.counter))
    n.new(csv(val),'read changes')
    n.new(csv(belief),'read believed')
    n.new(csv(where),'read atSlot')
    n.new(csv(claim),'read targetBit')
    n.lines.extend(['refute covers(changes,targetBit)','refute covers(believed,targetBit)','prove covers(atSlot,targetBit)'])
    return n

if __name__=='__main__':
    exe=sys.argv[1];save='--record' in sys.argv
    for label,g in [('Full',full),('Halt',halt),('Tiny',tiny)]:
        print(json.dumps(issue(g(),label,exe,save),separators=(',',':')),flush=True)
    peer=(D/'peers/Aggregate.obl').read_bytes()
    print(json.dumps(dict(name='Aggregate',source=hx(peer),bytes=len(peer),fields=0,flips=execute(exe,peer,{}))))
