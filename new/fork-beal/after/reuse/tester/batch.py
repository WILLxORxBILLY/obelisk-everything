"""Emit explicit ANF circuits using only disclosed masks, input words and fixed E/U controls."""
from functools import reduce
from itertools import combinations

class Print:
    def __init__(self,r,mask,pairs):
        self.r=r
        self.mask=mask
        self.triples=list(combinations(range(r-1),3))
        self.cache={}
        self.rows=['model Counter {',' port [p,q]',' compare = [[0,1],[1,0]]','}']
        self.x,self.y=([self.input(f'{s}{k}',[a[i]>>k&1 for a in pairs]) for k in range(r)]
                       for i,s in enumerate(('x','y')))
    def input(self,name,z):
        self.rows.append(f'read {name} = ['+','.join(map(str,z))+']')
        return name
    def bind(self,a,b,op,name=None):
        key=(op,*sorted([a,b]))
        if name is None and key in self.cache:
            return self.cache[key]
        v=name or f'v{len(self.rows)}'
        self.rows.append(f'read {v} = {op}({a},{b})')
        self.cache[key]=v
        return v
    def xor(self,a,b):
        return self.bind(a,b,'other')
    def mul(self,a,b):
        return self.bind(a,b,'change')
    def exact(self,x,y):
        return [self.mul(a,b) for a,b in zip(x,y)]
    def twin(self,x,y):
        def apply(v):
            parity=reduce(self.xor,v[:4])
            return [self.xor(a,parity) for a in v[:4]]+v[4:]
        return apply(self.exact(apply(x),apply(y)))
    def product(self,x,y):
        v=self.exact(x,y)
        u=[self.xor(a,x[-1]) for a in x[:-1]]
        w=[self.xor(a,y[-1]) for a in y[:-1]]
        for k,triple in enumerate(self.triples):
            if (self.mask>>k)&1:
                for i in triple:
                    j,l=[b for b in triple if b!=i]
                    d=self.xor(self.mul(u[j],w[l]),self.mul(u[l],w[j]))
                    v[i]=self.xor(v[i],d)
                    v[-1]=self.xor(v[-1],d)
        return v
    def mismatch(self,a,b,name):
        flags=[self.xor(x,y) for x,y in zip(a,b)]
        z=flags[0]
        for i,w in enumerate(flags[1:],2):
            z=self.bind(self.xor(z,w),self.mul(z,w),'other',name if i==len(flags) else None)
    def emit(self,cert=False):
        raw=[]
        for step,name in [(self.product,'bad'),(self.twin,'twinBad'),(self.exact,'baseBad')]:
            a=step(self.x,self.y)
            b=step(self.x,a)
            self.mismatch(a,b,name)
            raw.extend((a,b))
        self.mismatch(raw[0],raw[2],'firstDiff')
        self.mismatch(raw[1],raw[3],'secondDiff')
        if cert:
            self.rows.extend([
                'prove force(baseBad,0,twinBad,0)',
                'prove force(twinBad,0,baseBad,0)',
                'prove force(twinBad,1,bad,"infeasible")',
                'prove force(firstDiff,0,bad,"free")',
                'refute covers(firstDiff,bad)',
                'prove force(secondDiff,0,bad,0)',
                'prove force(bad,1,secondDiff,1)',
                'prove force(bad,1,twinBad,0)',
                'prove force(bad,0,baseBad,0)',
            ])
        return '\n'.join(self.rows)+'\n',raw

trial=[(2,1),(2,2),(2,3),(2,12),(1,2),(4,1),(3,2),(0,0)]
