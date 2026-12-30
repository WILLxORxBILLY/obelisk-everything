"""Ordered GF(2) compiler. Python integers store bit vectors, low bit first.
Never evaluates all completions. Uses original prefixes for row selection.
"""
from dataclasses import dataclass

def ones(v):
    while v:
        yield (v & -v).bit_length()-1
        v &= v-1

def xor_sum(v):
    s=0
    for a in v:s^=a
    return s

def left(v,M):
    return xor_sum(M[i] for i in ones(v))

def pair(v,C):
    return sum(((v&c).bit_count()%2)<<i for i,c in enumerate(C))

def tensor(a,b,n):
    return sum(b<<(n*i) for i in ones(a))

class Overflow(Exception):
    pass

class Basis:
    def __init__(self):
        self.piv={}
    def add(self,x):
        # Coordinates in independent ORIGINAL vectors, not just echelon rows.
        c=0
        while x:
            p=x.bit_length()-1
            if p not in self.piv:
                unit=1<<len(self.piv)
                self.piv[p]=(x,c^unit)
                return True,unit
            y,d=self.piv[p]
            x^=y
            c^=d
        return False,c

@dataclass
class Train:
    start:int
    layers:list
    end:int
    dims:list

    def eval(self,word):
        v=self.start
        assert len(word)==len(self.layers)
        for b,T in zip(word,self.layers):v=left(v,T[b])
        return (v&self.end).bit_count()%2

    def join(self,other,mul):
        d,e=self.dims,other.dims
        assert len(d)==len(e)
        def combine(a,b,i):
            return tensor(a,b,e[i]) if mul else a|(b<<d[i])
        def merge(i,A,B):
            if mul:return [tensor(x,y,e[i+1]) for x in A for y in B]
            return A+[y<<d[i+1] for y in B]
        layers=[[merge(i,A[b],B[b]) for b in (0,1)]
                for i,(A,B) in enumerate(zip(self.layers,other.layers))]
        return Train(combine(self.start,other.start,0),layers,
                     combine(self.end,other.end,-1),[a*b if mul else a+b for a,b in zip(d,e)])

    def reduce(self,cap):
        n=len(self.layers)
        cols=[None]*(n+1)
        cols[n]=[(self.end,())] if self.end else []
        for j in reversed(range(n)):
            basis=Basis()
            cols[j]=[]
            for b,M in enumerate(self.layers[j]):
                for v,tail in cols[j+1]:
                    c=pair(v,M)
                    if basis.add(c)[0]:cols[j].append((c,(b,)+tail))
        keep=[(self.start,())]
        layers=[]
        ranks=[]
        for j in range(n+1):
            basis=Basis()
            nxt=[]
            signatures=[]
            coord=[[],[]]
            C=[c for c,_ in cols[j]]
            for b in range(2 if j else 1):
                for v,word in keep:
                    x=left(v,self.layers[j-1][b]) if j else v
                    s=pair(x,C)
                    new,a=basis.add(s)
                    coord[b].append(a)
                    if new:
                        nxt.append((x,word+(b,) if j else word))
                        signatures.append(s)
                        if len(nxt)>cap:
                            dual=Basis()
                            I=[t for t in range(len(C)) if dual.add(pair(1<<t,signatures))[0]]
                            assert len(I)==cap+1
                            raise Overflow(j,[w for _,w in nxt],[cols[j][t][1] for t in I])
            if j:layers.append(coord)
            else:start=coord[0][0]
            ranks.append(len(nxt))
            keep=nxt
        assert len(keep)<=1
        out=Train(start,layers,int(bool(keep)),ranks)
        hit=keep[0][1] if keep else None
        if hit is not None:assert out.eval(hit)==self.eval(hit)==1
        return out,hit

def atom(n,var=None,value=1):
    return Train(value,[[[int(i!=var)],[1]] for i in range(n)],1,[1]*(n+1))

def compile_bank(B,en,order,cap=1024,fixed=None):
    fixed={} if fixed is None else fixed
    assert sorted(order+list(fixed))==list(range(B.n))
    n=len(order)
    const=atom(n)
    gates=[atom(n,value=fixed[i]) if i in fixed else atom(n,order.index(i)) for i in range(B.n)]
    gates.extend([atom(n,value=0),const])
    needed={en}
    for j in reversed(range(len(B.ops))):
        if B.n+2+j in needed:needed.update(B.ops[j])
    peak=[0]*(n+1)
    temp=0
    hits={}
    for j,op in enumerate(B.ops,B.n+2):
        if j not in needed:
            gates.append(None)
            continue
        leftgate=gates[op[0]]
        t=leftgate.join(gates[op[1]] if len(op)==2 else const,len(op)==2)
        temp=max(temp,max(t.dims))
        try:gate,w=t.reduce(cap)
        except Overflow as err:raise Overflow(j,*err.args) from None
        gates.append(gate)
        peak=list(map(max,peak,gate.dims))
        if j==en:hits[j]=w
    if en not in hits:
        gates[en],hits[en]=gates[en].reduce(cap)
        peak=list(map(max,peak,gates[en].dims))
    hit=None
    if hits[en] is not None:
        a=dict(fixed)
        a.update(zip(order,hits[en]))
        hit=''.join(str(a[i]) for i in range(B.n))
    return gates[en],dict(order=order,peak=peak,final=gates[en].dims,temp=temp,hit=hit)
