"""A constant-origin, no-control circuit-to-condition compiler. All taps are actual chronological uses."""
from fixtures import *
from native import Circuit,a

class Conditions:
    def __init__(self,wiring=False):
        self.wiring=wiring;self.t=Tape();self.tests=[]
    def tap(self,k,terms,answer):
        self.tests.append((k,terms,answer))
        t=self.t;ops=[]
        for i in terms:
            if self.wiring:
                for a1,b1 in [(1,7),(7,8),(8,0),(0,1)]:
                    r=links[a1,b1]['raw']
                    ops.append((i,[r[0]*0x010100+x for x in (r if len(r)==3 else r*3)]))
            else:ops.append((i,[0,1,3]))
        site=k+6*self.wiring
        for i,m in ops:
            t.use(i,m);answer^=m[0]>>site&1
        t.tap(site,answer)
        for i,m in reversed(ops):t.use(i,m)
    def wire(self):
        u=self.t.add(3);v=self.t.add(3)
        for k in range(2):self.tap(k,[u,v],1)
        return u
    def neg(self,u):
        c=self.wire();self.tap(0,[u,c],1)
        return c
    def meet(self,u,v):
        c=self.wire();p,q,r=(self.t.add(3) for _ in range(3))
        self.tap(0,[p,u],0);self.tap(1,[p,c],0)
        self.tap(0,[q,v],0);self.tap(1,[q,c],0)
        self.tap(0,[r,u,c],1);self.tap(1,[r,v,c],0)
        return c
    def compile(self,n,gates,bit=1):
        pins=[self.wire() for _ in range(n)]
        for inst in gates:
            assert len(inst) in (1,2) and all(0<=i<len(pins) for i in inst)
            pins.append((self.neg if len(inst)==1 else self.meet)(*[pins[i] for i in inst]))
        self.tap(0,[pins[-1]],bit)
        return self.t

def all_inputs(w):
    g=Conditions(w);x=g.wire();y=g.wire();o=g.meet(x,y);t=g.t
    labels=list(product(range(3),repeat=9))
    pins=[sum([a.bits(x,2) for x in v],[]) for v in labels]
    c=Circuit(18)
    raw=[]
    for j in range(2,20,2):
        u,v=c.xor(j,j+1),j+1
        if w:
            for a1,b1 in [(7,8),(8,0),(0,1)]:
                m=links[a1,b1]['raw'][0]
                u=c.xor(u,(m>>6)&1);v=c.xor(v,m>>7)
        raw.append((u,v))
    yes=1;errors=[]
    for i,(s,indices,_) in enumerate(g.tests):
        z=c.xor(*(raw[j][s] for j in indices))
        err=c.xor(z,t.target>>i&1);errors.append(err)
        yes=c.mul(yes,c.xor(1,err))
    verdict=c.xor(c.mul(c.xor(2,3),c.xor(6,7)),10,11)
    r=c.out('Gate'+('Route' if w else 'Stop'),pins,dict(accept=[yes],mismatch=errors,wrong=[verdict]),
            [f'prove force(r{yes},1,r{verdict},0)',f'refute force(r{yes},0,r{verdict},0)'])
    good=set()
    for j,row in enumerate(labels):
        actual,mass,state=t.play(row)
        assert actual^t.target==r['mismatch'][j] and state==0
        assert int(actual==t.target)==r['accept'][j]
        if actual==t.target:good.add(row)
    assert len(good)==4 and {(z[x],z[y],z[o]) for z in good}=={(a,b,min(a,b)) for a,b in product([0,2],repeat=2)}
    print('Matched',len(labels),'of',len(labels),'accepted',sorted(good),len(t.events)-t.d,'moves',t.d,'taps')
    return r
if __name__=='__main__':
    assert all_inputs(False)==all_inputs(True)
    # u AND NOT(u), u AND u, NAND. No table of accepted assignments is supplied.
    for w in (False,True):
        for gates,n,ans in [([(0,),(0,1)],1,0),([(0,0)],1,1),([(0,1),(2,)],2,3),([(0,1),(1,2),(3,)],2,3)]:
            t=Conditions(w).compile(n,gates)
            p=Orbit(t)
            assert p.count==ans and len({p.choose(i)[0] for i in range(ans)})==ans
        print('Route' if w else 'Stop','contradiction, copy, NAND and fan-out passed')
    a.save('evidence/gate.json',a.native)
