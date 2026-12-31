"""Six bins, exact integer units 1/(24*4**t). No hidden prefix is a program input."""
from itertools import combinations,combinations_with_replacement
from pathlib import Path
from collections import Counter
import sys,struct,json
ROOT=Path(__file__).resolve().parent
sys.path.insert(0,str(ROOT.parent/'blueprint-sparse'))
from machine import Circuit,bits,hit,tape,digest
CELLS=list(combinations_with_replacement(range(6),2))
CUT=list(combinations(range(1,6),2))
SCHEDULE=[(t,k) for t in range(1,5) for k in range(1,4 if t%2 else 3)]
WIDTH=[5+2*t for t,k in SCHEDULE]
DATA=[118+sum(WIDTH[:i]) for i in range(10)]
T=[13+5*i for i in range(21)]
def table(d):return [d.get(p,0) for p in CELLS]
I=table({(1,2):12,(2,3):12})
II=table({(1,3):12,(2,2):12})
BASE=[1]*20+[4]
def unit(i,j):
    return table({(i-1,j-1):1,(i,j):1,(i-1,j):-1,(i,j-1):-1})
def perturb(i,j,sign=1):return [a+sign*b for a,b in zip(BASE,unit(i,j))]
def moves(i,j):
    for a,b in [(i-1,j),(i+1,j),(i,j-1),(i,j+1)]:
        yield tuple(sorted((max(0,min(a,5)),max(0,min(b,5)))))
STENCIL=[Counter(k for k,p in enumerate(CELLS) for r in moves(*p) if r==q) for q in CELLS]
def step(x):return [sum(x[k]*v for k,v in row.items()) for row in STENCIL]
def run(x):
    states=[];values=[]
    for t in range(1,5):
        x=step(x);states.append(x)
        values.extend(sum(v for (_,j),v in zip(CELLS,x) if j<k) for a,k in SCHEDULE if a==t)
    return states,values
R0,R1=run(BASE)[1],run(II)[1]
def expected_prefix(x,ref):
    return [sum(v-w for (a,b),v,w in zip(CELLS,x,ref) if a<i and b<j) for i,j in CUT]
def rails(x,w):return list(range(x,x+w))

# 1/3 acts modulo 64. 1/4 is handled on the 8-bit residual before narrowing.
INV=[
[(1,0)],[(1,3)],[(-2,0),(-3,1),(1,5)],[(-1,3),(-4,4),(1,8)],
[(-1,0),(1,1)],[(-2,3),(1,4)],[(4,0),(3,1),(-3,2),(-3,5),(1,6)],
[(1,0),(-1,1),(1,2)],[(4,3),(-1,8),(1,9)],[(-3,0),(2,5),(-1,6),(43,7)]]
def check_algebra():
    cols=[run(unit(i,j))[1] for i,j in CUT]
    for n,c in enumerate(cols):
        assert c[9]%4==0 and c[7]%3==0
        v=c[:7]+[c[7]//3,c[8],c[9]//4]
        assert [sum((1 if a==43 else a)*v[k] for a,k in row) for row in INV]==[int(i==n) for i in range(10)]
    return list(map(list,zip(*cols)))

class Walk(Circuit):
    def __init__(self):
        super().__init__(420)
        self.states=[];self.events=[];self.windows=[]
    def flip(self,ops):self.cmd.extend(reversed(ops))
    def cc(self,z,x,y):
        assert len({x,y,z})==3
        self.op(y,self.ef,1);self.op(z,y);self.op(y,x,1)
        self.op(z,y);self.op(y,x,1);self.op(y,self.ef,1)
    def sum_into(self,d,u,negative=False):
        # Modular MAJ/UMA. Carry lives in a temporary copy of the addend.
        n=len(d)
        start=self.mark()
        a=[self.add(x) if x else self.add() for x in (list(u)+[0]*n)[:n]]
        c=self.add()
        self.op(d[-1],a[-1])
        if n>1:
            for i in range(n-1):
                prev=c if not i else a[i-1]
                self.op(d[i],a[i]);self.op(prev,a[i]);self.cc(a[i],d[i],prev)
            self.op(d[-1],a[-2])
            for i in reversed(range(n-1)):
                prev=c if not i else a[i-1]
                self.cc(a[i],d[i],prev);self.op(prev,a[i]);self.op(d[i],prev)
        for i,x in enumerate(u[:n]):
            if x:self.op(a[i],x)
        self.top=start[1]
        if negative:self.cmd[start[0]:]=reversed(self.cmd[start[0]:])
    def word(self,n):return [self.add() for _ in range(n)]
    def transfer(self,d,v):
        for q,u in zip(d,v):
            if u:self.op(q,u)

    def combine(self,n,terms):
        d=self.word(n)
        for j,(sgn,w) in enumerate(terms):
            if j==0 and sgn>0:self.transfer(d,w)
            else:self.sum_into(d,w,sgn<0)
        return d
    def tick(self,last,w):
        out=[]
        for row in STENCIL:
            assert all(x in [1,2] for x in row.values())
            terms=[(1,[0]*(x-1)+rails(last[k],w-2)) for k,x in row.items()]
            out.append(self.combine(w,terms)[0])
        self.states.append(out)
        return out
    def known(self,u,v,w):
        z=[]
        for s,t in zip(bits(u,w),bits(v,w)):
            if s==t:z.append(s)
            elif t:z.append(12)
            else:z.append(self.add(1,12))
        return z
    def expected(self,t,k):return 1+16*k
    def actor(self,h,mode):return 0 if mode=='bypass' else self.ef
    def sample(self,h,k,r,orig):
        self.read_value(SCHEDULE[h][0],k,DATA[h])
    def verify(self):
        start=self.mark()
        z=1
        for h,(t,k) in enumerate(SCHEDULE):
            for d,b in [(216+h*10,self.expected(t,k)),(316+2*h,1)]:
                for i,e in enumerate(bits(b,10 if d<316 else 2)):
                    z=self.prod(z,d+i if e else self.add(1,d+i))
        end=len(self.cmd)
        self.op(406,z);self.clear(start,end)
    def read_value(self,t,k,sink):
        w=5+2*t
        terms=[rails(x,w) for (_,j),x in zip(CELLS,self.states[t-1]) if j<k]
        mark=self.mark()
        val=self.combine(w,[(1,a) for a in terms])
        end=len(self.cmd)
        self.transfer(rails(sink,w),val)
        self.clear(mark,end)
    def contact(self,h,k,mode='live',gate=None):
        # A literal installed opportunity. Event writes occur only inside this block.
        rec=409 if h==10 else 216+10*h
        rx=419 if h==10 else 336+h
        site=8+k
        m=self.mark()
        r=self.add(site) if mode=='shadow' else site
        g=self.actor(h,mode)
        if gate is not None:g=self.add(gate,self.turn(self.ef,gate))
        orig=self.add(r)
        ready=len(self.cmd)
        self.tap(r,k,rec,2)
        self.op(r,g,1)
        self.events.append([len(self.cmd),h,k,r,site])
        self.tap(r,k,rec,2)
        if h!=10:self.sample(h,k,r,orig)
        probe=self.mark()
        ack=self.probe(self.add(r,orig),4)
        # The preimage acts on the private probe. Its response is gated by the measured change.
        answer=self.probe(self.add(self.turn(orig,6),6),1)
        measured=len(self.cmd)
        if h!=10:
            low=316+2*h
            self.cc(low+1,low,ack);self.op(low,ack)
        self.cc(rx,ack,answer)
        self.clear(probe,measured)
        self.op(r,g,1)
        self.clear(m,ready)

    def decode(self):
        m=self.mark();v=[]
        for j in range(10):
            n=8 if j==9 else 6
            diff=self.combine(n,[(1,rails(DATA[j],n)),(-1,self.known(R0[j],R1[j],n))])
            v.append(diff[2:] if j==9 else diff)
        vm=len(self.cmd)
        for l,row in enumerate(INV):
            local=self.mark();terms=[]
            for c,j in row:
                for k in range(6):
                    if abs(c)>>k&1:terms.append((c,[0]*k+v[j]))
            word=self.combine(6,sorted(terms,key=lambda x:-x[0]))
            end=len(self.cmd)
            for i,w in enumerate(word):self.cc(346+l*6+i,406,w)
            self.clear(local,end)
        self.clear(m,vm)
    def discharge(self):
        # Möbius inversion on cut prefixes into the *old* cell rails.
        for n,(i,j) in enumerate(CELLS):
            m=self.mark()
            terms=[(1,self.known(BASE[n],II[n],5))]
            for a,b,c in [(i+1,j+1,1),(i+1,j,-1),(i,j+1,-1),(i,j,1)]:
                if (a,b) in CUT:terms.append((c,rails(346+6*CUT.index((a,b)),5)))
            v=self.combine(5,terms)
            end=len(self.cmd)
            for l,w in enumerate(v):self.cc(T[n]+l,406,w)
            self.clear(m,end)
    def follow(self):
        m=self.mark()
        branch=self.add(337,self.any(rails(346+4*6,6)))
        second=self.prod(406,branch)
        first=self.add(406,second)
        end=len(self.cmd)
        self.op(407,first);self.op(408,second)
        self.clear(m,end)
        self.contact(10,1,gate=407)
        self.contact(10,2,gate=408)
    def build(self,mode='live'):
        entry=self.top;last=T;undo=[]
        for t in range(1,5):
            start=len(self.cmd)
            last=self.tick(last,5+2*t)
            undo.append(self.cmd[start:])
            self.group('tick'+str(t))
            for h,(u,k) in enumerate(SCHEDULE):
                if u!=t:continue
                f=mode if h==1 else 'live'
                a=len(self.cmd)
                for _ in range(dict(omit=0,duplicate=2).get(f,1)):
                    self.contact(h,1 if f=='substitute' else k,f)
                self.windows.append([t,k,a,len(self.cmd)])
            self.group('read'+str(t))
        for ops in reversed(undo):self.flip(ops)
        self.top=entry;self.group('retain')
        self.verify();self.group('validate')
        self.decode();self.group('decode')
        self.discharge();self.group('clear')
        self.follow();self.group('continue')
        self.flip(self.cmd[:]);self.group('undo')
        return self
    def report(self):
        return dict(width=self.high,groups=self.groups,cuts={a:b for a,b,*_ in self.groups},
            states=self.states,events=self.events,windows=self.windows,
            schedule=SCHEDULE,values=DATA,triangle=CELLS,prefixes=CUT,
            turns=sum(x[2] for x in self.groups),adds=sum(x[3] for x in self.groups),
            constants=self.startwork-420,directed=len({(t,a) for t,a,k in self.cmd}),
            gates=len(self.cmd),sha256=digest(tape(self.cmd)),reference=[R0,R1],matrix=check_algebra())
if __name__=='__main__':
    d=Path(sys.argv[1]);p=Walk().build()
    (d/'tape.bin').write_bytes(tape(p.cmd))
    (d/'ledger.json').write_text(json.dumps(p.report(),indent=2)+'\n')

