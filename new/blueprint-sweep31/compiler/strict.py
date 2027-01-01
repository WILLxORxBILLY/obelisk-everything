"""The homogeneous compiler. All nonempty actions are full fresh length-four prefix draws."""
from sweep import Line,mask,backward,MOVE,CN,walk,product,sys,json,compile_circuit
D4=[(2,4,8,0),(0,4,12,0),(1,4,4,4),(0,4,57,17)]
# Embed original CN at offset 3. Pin j<=2 on the right and j>=2 on the left.
C4=[(l+3,w,m<<3,b<<3) for l,w,m,b in CN]
C4[0]=(6,4,1<<8,0)
C4[2]=(1,4,(9<<3)|4,(1<<3)|4)
C4OFF=(25<<3)^6

class Strict(Line):
    def __init__(self,n):
        super().__init__(n);self.cells=4*n+6
    def loc(self,i):return super().loc(i)+2+i
    def free(self,i):
        self.block(('free',i))
        p=self.loc(i);self.apply(p,4,2<<p,0)
    def clear(self,i):
        self.block(('clear',i))
        p=self.loc(i);self.apply(p,4,3<<p,0)
    def adjacent(self,i,op):
        assert op in ('left','right','swap','order')
        p=self.loc(i);self.loc(i+1);self.block((op,i))
        self.pulse(MOVE,p,6,56)
        self.pulse(MOVE,p-1,6,56)
        self.pulse(D4,p-1,6,17)
        if op=='order':
            self.apply(p,4,7<<p,0)
            return
        for right in ([True,False,True] if op=='swap' else [op=='right']):
            self.pulse(C4,p-4,10,C4OFF,not right)
        self.offset^=17<<(p-1)
        self.pulse(backward(D4,53),p-1,6)
        self.offset^=56<<(p-1)
        self.pulse(backward(MOVE,45),p-1,6)
        self.offset^=56<<p
        self.pulse(backward(MOVE,44),p,6)
    def clean(self):
        # On the known logical zero after clearing every wire, select a unique
        # fresh prefix by adjacent pinned thresholds. Never a physical bit cast.
        self.block(('reset',0))
        for i in range(self.cells):
            if self.offset>>i&1:
                a=min(i,self.cells-4)
                for j in [i-a+1,i-a]:
                    if not j:continue
                    x=mask(a,j)
                    self.apply(a,4,15<<a,x)
                    self.offset^=x
        assert not self.offset
def compile4(inputs,gates,expect=1,close=True):
    c=compile_circuit(inputs,gates,expect,close,Strict)
    if close:c.clean()
    return c

def test():
    for op in ('right','left','swap','order'):
        c=Strict(4);c.adjacent(1,op)
        for e,x,y,f in product(range(2),repeat=4):
            a,b={'right':(x,x^y),'left':(x^y,y),'swap':(y,x),'order':(0,0)}[op]
            state=lambda j,k:sum(bit<<c.loc(i) for i,bit in enumerate([e,j,k,f]))
            p,peak=walk(c.ops,state(x,y))
            assert p==({} if (op=='order' and x<y) else {c.offset^state(a,b):1}),(op,x,y,p,c.offset)
        print(op,c.stats())
    for n,gates in [(2,[[0,1]]),(1,[[0,0]]),(1,[[0],[0,1]]),(2,[[1,0],[2]]),(3,[[0,1],[1,2],[3],[4],[5,6],[7]])]:
        out=[]
        for b in [0,1]:
            t=compile4(n,gates,b)
            assert all(w in (0,4) for _,w,_,_ in t.ops)
            p,peak=walk(t.ops)
            baseline=compile_circuit(n,gates,b)
            assert not(set(p)-{0}) and p.get(0,0)==sum(walk(baseline.ops)[0].values())
            out.append(p.get(0,0))
        print(n,gates,out,'peak',peak,t.stats())
if __name__=='__main__':
    if sys.argv[1:]==['--test']:test()
    else:sys.stdout.write(compile4(**json.load(sys.stdin)).encode())
