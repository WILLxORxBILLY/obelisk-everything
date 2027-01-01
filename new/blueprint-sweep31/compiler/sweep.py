"""Compile acyclic circuits to fresh prefix draws and scalar taps.
An instruction is (left,width,postmask,postvalue). Width zero is a tap block.
No earlier draw is an operand. Corrections are compiled into the tap values.
"""
from collections import Counter
from itertools import product
import sys,json

CN=[(3,2,0,0),(0,4,2,2),(0,2,9,1),(0,4,3,2),(0,4,8,8),(1,4,2,0),(0,4,25,25)]
DOCK=[(2,4,8,0),(0,4,12,0),(3,2,0,0),(0,4,57,17)]
MOVE=[(2,4,20,4),(2,4,40,40),(2,4,52,48)]
def backward(seq,guard):
    return [(a,w,m,b) for (a,w,_,_), (m,b) in reversed(list(zip(seq,[(guard,0)]+[(m,b) for a,w,m,b in seq[:-1]])))]
def mask(a,w):return ((1<<w)-1)<<a
def reverse(x,n):return int(format(x,f'0{n}b')[::-1],2)

class Line:
    def __init__(self,n):
        self.n=n
        self.ops=[];self.offset=0;self.parts=[]
        self.cells=3*n+2
    def loc(self,i):
        assert 0<=i<self.n
        return 2+3*i
    def apply(self,l,w,m=0,b=0):
        assert 0<=l<=self.cells-w and w in (0,2,4) and 0<=m<1<<self.cells and b&m==b
        self.ops.append((l if w else 0,w,m,b^(self.offset&m)))
    def tap(self,j,b):self.apply(0,0,1<<j,b<<j)
    def block(self,tag):
        self.parts.append((tag,len(self.ops),self.offset))
    def pulse(self,seq,base,n,end=0,reflect=False):
        for l,w,m,b in seq:
            if reflect:
                l=n-l-w;m=reverse(m,n);b=reverse(b,n)
                self.offset^=mask(l+base,w)
            self.apply(base+l,w,m<<base,b<<base)
        self.offset^=(reverse(end,n) if reflect else end)<<base
    def adjacent(self,i,op):
        assert op in ('right','left','swap','order')
        p=self.loc(i);self.loc(i+1)
        self.block((op,i))
        self.pulse(MOVE,p-1,6,56)
        self.pulse(DOCK,p-1,6,23)
        if op=='order':
            self.apply(p,2,3<<p,0)
            return
        for right in ([True,False,True] if op=='swap' else [op=='right']):
            self.pulse(CN,p-1 if right else p-2,5,25,not right)
        self.offset^=23<<(p-1)
        self.pulse(backward(DOCK,53),p-1,6)
        self.offset^=56<<(p-1)
        self.pulse(backward(MOVE,45),p-1,6)
    def add(self,i,j):
        assert i!=j
        path=list(range(i,j-1)) if i<j else list(range(i-1,j,-1))
        for k in path:self.adjacent(k,'swap')
        self.adjacent(j-1 if i<j else j,'right' if i<j else 'left')
        for k in reversed(path):self.adjacent(k,'swap')
    def free(self,i):
        self.block(('free',i))
        p=self.loc(i);self.apply(p,2,2<<p,0)
    def clear(self,i):
        self.block(('clear',i))
        p=self.loc(i);self.apply(p,2,3<<p,0)
    def order(self,aa,bb,complement=0):
        p=self.n-2
        for i in aa:self.add(i,p)
        for j in bb:self.add(j,p+1)
        if complement:self.offset^=1<<self.loc(p)
        self.adjacent(p,'order')
    def meet(self,a,b,c):
        self.free(c)
        self.order([a],[c]);self.order([b],[c]);self.order([a,c],[b,c],1)
    def stats(self):
        count=Counter(w for l,w,m,b in self.ops)
        return dict(cells=self.cells,draw2=count[2],draw4=count[4],
            taps=sum(m.bit_count() for l,w,m,b in self.ops),parts=dict(sorted(Counter(k[0] for k,t,x in self.parts).items())))
    def encode(self):
        return str(self.cells)+'\n'+''.join(f'{a} {w} {m:x} {b:x}\n' for a,w,m,b in self.ops)

def compile_circuit(inputs,gates,expect=1,close=True,kind=Line):
    assert inputs>0
    c=kind(inputs+len(gates)+2)
    for i in range(inputs):c.free(i)
    for j,args in enumerate(gates,inputs):
        assert all(0<=v<j for v in args)
        if len(args)==1:
            c.add(args[0],j);c.offset^=1<<c.loc(j)
        elif len(args)==2:c.meet(*args,j)
        else:raise ValueError('arity')
    i=inputs+len(gates)-1
    if expect is not None:
        c.block(('out',i));c.tap(c.loc(i),expect)
    if close:
        for j in range(i+1):c.clear(j)
    return c

def extend(p,op):
    l,w,m,b=op;dst=Counter()
    for x,v in p.items():
        for j in range(w+1):
            y=x^mask(l,j)
            if y&m==b:dst[y]+=v
    return dst

def walk(seq,x=0):
    p={x:1};peak=1
    for op in seq:
        p=extend(p,op);peak=max(peak,len(p))
    return p,peak

def trace(seq,x=0):
    # Audit only. Record one path per endpoint and exact multiplicities.
    p={x:(1,[])}
    for l,w,m,b in seq:
        dst={}
        for k,(n,s) in p.items():
            for j in range(w+1):
                y=k^mask(l,j)
                if y&m==b:
                    u,t=dst.get(y,(0,s+[j]));dst[y]=(u+n,t)
        p=dst
    return p

def inspect():
    for op in ['right','left','swap','order']:
        t=Line(2);t.adjacent(0,op)
        for x,y in product(range(2),repeat=2):
            p,peak=walk(t.ops,(x<<2)^(y<<5))
            a,b={'right':(x,x^y),'left':(x^y,y),'swap':(y,x),'order':(0,0)}[op]
            assert p==({} if (op=='order' and x<y) else {t.offset^(a<<2)^(b<<5):1}),(op,x,y,p,t.offset)
        print(op,t.stats())
    for n,gates in [(2,[[0,1]]),(1,[[0,0]]),(1,[[0],[0,1]]),(2,[[1,0],[2]]),(3,[[0,1],[1,2],[3],[4],[5,6],[7]])]:
        outs=[]
        for b in range(2):
            line=compile_circuit(n,gates,b)
            ys,peak=walk(line.ops);k=ys.get(line.offset,0)
            assert k==sum(ys.values())
            def f(bits):
                a=list(bits)
                for g in gates:a.append(int(not a[g[0]]) if len(g)==1 else a[g[0]]&a[g[1]])
                return a[-1]
            assert k==sum(f(z)==b for z in product([0,1],repeat=n))
            outs.append(k)
        print(n,gates,'out0/1',outs,'peak',peak,line.stats())

if __name__=='__main__':
    if sys.argv[1:]==['--test']:inspect()
    else:sys.stdout.write(compile_circuit(**json.load(sys.stdin)).encode())
