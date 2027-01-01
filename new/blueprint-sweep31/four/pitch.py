"""Homogeneous length four at pitch three. Every pulse is literal and every read is charged."""
from pathlib import Path
import sys
sys.dont_write_bytecode=True
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'compiler'))
from strict import Strict,MOVE,C4,C4OFF,D4,backward,walk,product,compile_circuit,json

class Compact(Strict):
    def __init__(self,n):
        super().__init__(n)
        self.cells=3*n+7

    def loc(self,i):
        assert 0<=i<self.n
        return 5+3*i

    def adjacent(self,i,op):
        assert op in ('left','right','swap','order')
        p=self.loc(i);self.loc(i+1)
        self.block((op,i))
        if op=='swap' and i:self.pulse(MOVE,p-7,6,56)
        left=op=='left'
        self.pulse(MOVE,p-1,6,56,left)
        self.pulse(D4,p-1,6,17,left)
        if op=='order':
            self.apply(p,4,7<<p,0)
            return
        if left:self.pulse(C4,p-2,10,C4OFF,True)
        else:
            for right in ([True,False,True] if op=='swap' else [True]):
                self.pulse(C4,p-4,10,C4OFF,not right)
        self.offset^=(34 if left else 17)<<(p-1)
        self.pulse(backward(D4,53),p-1,6,0,left)
        self.offset^=(7 if left else 56)<<(p-1)
        self.pulse(backward(MOVE,45),p-1,6,0,left)
        if op=='swap' and i:
            self.offset^=56<<(p-7)
            self.pulse(backward(MOVE,44),p-7,6)

def emit(inputs,gates,expect=1,close=True):
    t=compile_circuit(inputs,gates,expect,close,Compact)
    if close:t.clean()
    return t

def test():
    for op in ('right','left','swap','order'):
        c=Compact(4);c.adjacent(1,op)
        assert all(w==4 for l,w,m,b in c.ops)
        for e,x,y,f in product(range(2),repeat=4):
            a,b={'right':(x,x^y),'left':(x^y,y),'swap':(y,x),'order':(0,0)}[op]
            state=lambda j,k:sum(bit<<c.loc(i) for i,bit in enumerate([e,j,k,f]))
            p,peak=walk(c.ops,state(x,y))
            assert p==({} if (op=='order' and x<y) else {c.offset^state(a,b):1}),(op,x,y,p,c.offset)
        print(op,c.stats(),'all sixteen inputs')
    for n,gates in [(2,[[0,1]]),(1,[[0,0]]),(1,[[0],[0,1]]),(2,[[1,0],[2]]),(3,[[0,1],[1,2],[3],[4],[5,6],[7]])]:
        out=[]
        direct=[0,0]
        for bits in product([0,1],repeat=n):
            a=list(bits)
            for g in gates:
                a.append(int(not a[g[0]]) if len(g)==1 else a[g[0]]&a[g[1]])
            direct[a[-1]]+=1
        for b in [0,1]:
            t=emit(n,gates,b)
            assert all(w in (0,4) for _,w,_,_ in t.ops)
            h,peak=walk(t.ops)
            assert not(set(h)-{0}) and h.get(0,0)==direct[b]
            out.append(h.get(0,0))
        print(n,gates,'closed counts',out,t.stats())
    print('PASS')

if __name__=='__main__':
    if sys.argv[1:]==['--test']:test()
    else:sys.stdout.write(emit(**json.load(sys.stdin)).encode())

