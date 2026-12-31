"""Native expression printer. Only installation() uses the actual frame and return map."""
from functools import reduce
import json

def ports(c,n):
    return [f'{c}{i}' for i in range(n)]

def installation(b,F,p,r,clone=False):
    # Wires are literal declared names. The evaluator sees all of them.
    names=ports('e',b.n)+ports('v',b.n)+['copyPort','idle']
    values=b.E+F+[F[3],0]
    matrix=[[b.B(v,w) for v in values] for w in values]
    header='model Echo {\n port ['+','.join(names)+']\n compare = '+json.dumps(
        matrix,separators=(',',':'))+'\n}\n'
    for prefix,route in [('w',p),('r',r)]:
        for i,j in enumerate(route):
            actor='idle' if j<0 else ('copyPort' if clone and i==3 else 'v'+str(j))
            header+=f'{prefix}{i} = {actor}\n'
    return header

class Circuit:
    def __init__(self,b):
        self.b=b
        self.lines=[]
        self.constants={1<<i:'e'+str(i) for i in b.indices}
        self.names=ports('e',b.n)+['idle']
        self.lines.append('case publicBasis = ['+','.join(self.names)+']')
        self.zeros='['+','.join(['0']*(b.n+1))+']'
        self.constants[0]='idle'
        self.back=[]
    def op(self,op,a,b,name=None):
        z=name or f'z{len(self.lines)}'
        self.lines.append(f'{z} = {op}({a},{b})')
        return z
    def turn(self,a,b):
        return self.op('turn',a,b)
    def xor(self,a,b):
        return self.op('other',a,b)
    def const(self,v):
        if v not in self.constants:
            self.constants[v]=reduce(self.xor,[f'e{i}' for i in self.b.indices if v>>i&1])
        return self.constants[v]
    def delta(self,v,z):
        return self.xor(self.turn(self.const(v),z),z)
    def lift(self,z):
        # Public L^{-1} by transporting each incidence component.
        terms=[]
        b=self.b
        for e in b.E:
            v=b.inverse[b.inverse[e]]
            a=self.delta(e,z)
            if e!=v:
                if b.B(e,v):
                    a=self.turn(self.const(e^v),a)
                else:
                    w=next(u for u in range(b.size) if b.B(u,e) and b.B(u,v))
                    a=self.turn(self.const(e^w),a)
                    a=self.turn(self.const(v^w),a)
            terms.append(a)
        return reduce(self.xor,terms)
    def correct(self,a,z,echo):
        # Cross terms by polarizing the known single-turn difference.
        v=self.b.L(a)
        return reduce(self.xor,[echo,self.delta(a,z),self.delta(v,z),self.delta(a^v,z)])
    def call(self,a,z,prefix):
        x=self.const(a)
        out=[]
        for i in self.b.indices:
            actor='v'+str(i)
            ret=prefix+str(i)
            end=self.turn(ret,self.turn(x,self.turn(actor,z)))
            out.append(self.xor(end,z))
            back=self.turn(actor,self.turn(x,self.turn(ret,end)))
            self.back.append(self.xor(back,z))
        return reduce(self.xor,out)
    def test(self,z):
        return self.op('covers',self.zeros,self.op('compare',z,'publicBasis'))
    def issue(self):
        b=self.b
        guards=[]
        for y in b.launches:
            r=self.call(b.x,self.const(y),'w')
            guards.append(self.test(self.xor(r,self.const(b.expected(y)))))
        size=len(b.tests)
        change=lambda a,b:self.op('change',a,b)
        fixed=reduce(change,guards[:size])
        pair=reduce(change,guards[size:])
        a=16
        z=self.const(32)
        raw=self.call(a,z,'r')
        joint=self.correct(a,z,raw)
        state=self.lift(joint)
        raw2=self.call(a,state,'r')
        reuse=self.correct(a,state,raw2)
        same=self.test(self.xor(joint,reuse))
        reader=self.const(1 if b.n==6 else 64)
        bit=self.op('compare',joint,reader)
        valid=change(fixed,same)
        released=change(valid,bit)
        self.lines.append('read verdict = ['+','.join([fixed,pair,same,bit,valid,released])+']')
        # Audit suffix. The decoder receives no hidden identities or per-lane values.
        self.lines.append('case profiles = ['+','.join([raw,joint,state,reuse])+']')
        self.lines.append('case restored = ['+','.join(self.back)+']')
        for i in b.indices:
            self.op('compare','e'+str(i),'profiles','q'+str(i))
            self.op('compare','e'+str(i),'restored','b'+str(i))
        return '\n'.join(self.lines)+'\n'
