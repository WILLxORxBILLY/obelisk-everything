"""A held-table PairFold aperture using actual .obl profile operations."""
from functools import reduce
import json
W=10
coords=[(i,j) for i in range(6) for j in range(i,6)]
def x(k):return "x"+str(k)
def y(k):return "y"+str(k)
def matrix(cells,tick,ask,routes,retry):
    assert len(cells)==21 and 0<=min(cells)<=max(cells)<1024 and sum(cells)==2*4**tick
    assert len(routes)==3 and 0<=min(routes)<=max(routes)<8
    assert 0<=retry<4 and 1<=tick<=4 and 1<=ask<=4
    vals={x(k):1<<k for k in range(15)}|{y(k):1<<(15+k) for k in range(15)}
    vals.update({'m%d'%k:a for k,a in enumerate(cells)})
    vals.update({'site%d'%k:1<<25 for k in range(3)})
    vals.update({'r%d'%k:u for k,u in enumerate(routes)})
    vals.update(phase=tick-1,ask=ask-1,retry=retry)
    assert len(vals)==60
    def B(a,b):
        return (((a>>15)&b)^((b>>15)&a)).bit_count()%2
    return 'model Window {\n port ['+','.join(vals)+']\n compare = '+json.dumps(
           [[B(i,j) for j in vals.values()] for i in vals.values()],separators=(',',':'))+'\n}\n'

class Circuit:
    def __init__(self):
        self.lines=[]
        self.cache={}
        self.zero=self.xor(x(0),x(0))
        self.dual=self.xor(x(0),y(0))
    def op(self,a,b,op):
        k=(a,b,op)
        if k not in self.cache:
            u='z'+str(len(self.cache))
            self.cache[k]=u
            self.lines.append(f'{u} = {op}({a},{b})')
        return self.cache[k]
    def xor(self,a,b):return self.op(a,b,'other')
    def turn(self,a,b):return self.op(a,b,'turn')
    def mul(self,a,b):
        v=self.turn(self.dual,b)
        return self.xor(self.turn(a,v),v)
    def mask(self,g,a):
        # g = X0 or zero. a on X axes.
        return self.xor(self.turn(self.xor(a,y(0)),g),self.turn(y(0),g))
    def bit(self,w,i,gate=None):
        v=y(i)
        if i==0:route=[self.dual]
        else:
            h=self.xor(x(i),y(0))
            route=[self.xor(h,v),self.xor(h,x(0))]
        if gate is not None:
            v=gate
            for a in route[::-1]:v=self.turn(a,v)
        b=self.xor(self.turn(v,w),w)
        for a in route:b=self.turn(a,b)
        return b
    def add(self,a,b):
        words=[]
        c=self.zero
        for i,(r,s) in enumerate(zip(a,b,strict=True)):
            t=self.xor(r,s)
            words.append(self.xor(t,c))
            if i+1<W:c=self.xor(r,self.mul(t,self.xor(r,c)))
        return words
    def pack(self,bits):
        a=bits[0]
        for i,b in enumerate(bits[1:],1):
            h=self.xor(y(0),y(i))
            pulse=self.turn(self.xor(h,x(0)),b)
            a=self.xor(a,self.turn(self.xor(h,x(i)),pulse))
        return a
    def generate(self):
        p=[self.bit('phase',j) for j in range(2)]
        q=[self.bit('ask',j) for j in range(2)]
        gate=self.xor(p[0],x(0))
        def cell(i,j,enable=None):
            k=coords.index((i,j))
            return [self.bit('m'+str(k),v,enable) for v in range(W)]
        s=cell(0,0)
        actors=[]
        for j in range(3):
            if j==1:s=reduce(self.add,[s,cell(0,1),cell(1,1)])
            if j==2:s=reduce(self.add,[[self.mul(gate,b) for b in s]]+[cell(a,2,gate) for a in range(3)])
            tags=[x(0),x(0) if j==1 else self.zero,x(0) if j==2 else self.zero]+p
            if j==2:tags=[self.mul(gate,b) for b in tags]
            actors.append(self.pack(s+tags))
        one=x(0)
        guards=[]
        deltas=[]
        bodies=[]
        weak=[]
        for j in range(3):
            select=[self.bit('r'+str(j),k) for k in range(3)]
            wire=reduce(self.xor,[self.mask(s,a) for s,a in zip(select,actors)])
            site='site'+str(j)
            # All observation inputs to the guard come from the actual recipient chain.
            desc=[]
            u=site
            for k in range(3):
                a=wire if not k else self.mask(self.bit('retry',k-1),wire)
                # Do not fold separate material opportunities by CSE.
                b=f'step{j}p{k}'
                self.lines.append(f'{b} = turn({a},{u})')
                desc.append((a,self.xor(b,u)))
                u=b
            combined=self.xor(u,site)
            undo=u
            for k,(a,d) in enumerate(reversed(desc)):
                name=f'back{j}p{k}'
                self.lines.append(f'{name} = turn({a},{undo})')
                undo=name
            bodies.append(undo)
            expected=[one,one if j==1 else self.zero,one if j==2 else self.zero]+q
            if j==2:expected=[self.mul(self.xor(q[0],one),b) for b in expected]
            def match(w):
                checks=[self.xor(one,self.xor(self.bit(w,h+10),b)) for h,b in enumerate(expected)]
                return reduce(self.mul,checks)
            weak.append(match(combined))
            good=match(desc[0][1])
            for a,d in desc[1:]:
                good=self.mul(good,self.xor(one,self.bit(d,10)))
            guards.append(good)
            deltas.append(desc[0][1])
        ok=reduce(self.mul,guards)
        naive=reduce(self.mul,weak)
        outputs=[self.mask(ok,d) for d in deltas]
        for name,nodes in [('first',deltas),('commit',outputs),('returned',bodies),('verdict',[ok,naive])]:
            self.lines.append(f'case {name} = ['+','.join(nodes)+']')
        for k in range(15):
            self.lines.append(f'read a{k} = compare(y{k},first)')
            self.lines.append(f'read c{k} = compare(y{k},commit)')
        self.lines.append('read accept = compare(y0,verdict)')
        return '\n'.join(self.lines)+'\n'
