"""A scalar-cubic compiler. No frame, hint, random tape or vector output in recover()."""
from itertools import combinations
from functools import reduce
from operator import xor
from math import comb, factorial
from pathlib import Path
import sys, json, random

def total(words): return reduce(xor,words,0)
def dot(x,y): return (x&y).bit_count()%2
def units(r): return [1<<i for i in range(r)]
def low(x): return x&-x
def frame(f):
    return all(0<a<1<<len(f) and all(dot(a,b)==(i==j) for j,b in enumerate(f))
               for i,a in enumerate(f))
def meet(f,x,y): return total(v for v in f if dot(v,x) and dot(v,y))
def oracle(f): return lambda x,y,z: dot(z,meet(f,x,y))

class Rows:
    """Triangular XOR equations. Leftmost (lowest bit) pivot, no division."""
    def __init__(self): self.p={}
    def reduce(self,x,t=0):
        while x and low(x) in self.p:
            y,s=self.p[low(x)]
            x^=y
            t^=s
        return x,t
    def add(self,x,t=0):
        y,s=self.reduce(x,t)
        if not y:
            if s: raise ValueError('empty affine fibre')
            return False
        self.p[low(y)]=y,s
        return True
    def solve(self,free=0):
        a=free
        for i,(x,t) in sorted(self.p.items(),reverse=True):
            if dot(x,a)!=t: a^=i
        return a

def bound(r):
    return sum(r-k-1 if (r-k)%2 else (k-1).bit_length()+r-k-2 for k in range(2,r))

def recover(r,ask):
    """Forced unique reusable completion of this adaptive transcript or ValueError.
    Public orthonormal coordinates. ask(x,y,z) -> a single bit."""
    u=(1<<r)-1
    blocks=[u] if r else []
    log=[]
    for k in range(1,r):
        moves=[]
        def bit(y,z,why):
            t=ask(x,y,z)
            if t not in (0,1): raise ValueError('no scalar reply')
            moves.append([x,y,z,t,why])
            return t
        base=Rows()
        for b in blocks: base.add(b)
        even=[b for b in blocks if dot(b,b)==0]
        if even:
            b=z=even[0]
            x=low(b)
        else:
            z=base.solve(next(e for e in units(r) if e not in base.p))
            x=low(z)
            scope=blocks
            while len(scope)>1:
                m=len(scope)//2
                scope=scope[:m] if bit(total(scope[:m]),z,'locate') else scope[m:]
            b=scope[0]
        eq=Rows()
        for c in blocks: eq.add(c,dot(x,b) if b==c else 0)
        eq.add(z,1)
        eq.add(x,dot(x,b))
        if k==1: a=x
        else:
            for e in units(r):
                if e not in eq.p: eq.add(e,bit(b,e,'solve'))
            a=eq.solve()
        if a in (0,b) or not base.reduce(a)[0]:
            raise ValueError('dependent child')
        log.append(dict(blocks=blocks,x=x,z=z,b=b,a=a,other=a^b,moves=moves))
        blocks=[c for c in blocks if c!=b]+[a,a^b]
    if not frame(blocks): raise ValueError('bad basis')
    f=sorted(blocks)
    if any(oracle(f)(x,y,z)!=t for step in log for x,y,z,t,_ in step['moves']):
        raise ValueError('bad transcript')
    return f,log

def frames(r):
    def extend(f,pool):
        if len(f)==r:
            yield f
            return
        for i,v in enumerate(pool):
            yield from extend(f+[v],[u for u in pool[i+1:] if not dot(u,v)])
    yield from extend([], [v for v in range(1,1<<r) if dot(v,v)])

def count(r):
    # Choose first unit except for the characteristic vector when dimension > 1.
    n=1
    for s in range(2,r+1): n*=2**(s-1)-s%2
    assert n%factorial(r)==0
    return n//factorial(r)

def cost(r):
    return dict(r=r,lower=(count(r)-1).bit_length(),upper=bound(r),
                certify=comb(r-1,3),recoverBits=r*r,product=r,scalar=2*r)

def compare(f):
    r=len(f)
    got,steps=recover(r,oracle(f))
    assert sorted(f)==got
    q=sum(len(s['moves']) for s in steps)
    assert q<=bound(r)
    for s in steps:
        assert meet(f,s['x'],s['b'])==s['a']
        assert total(s['blocks'])==(1<<r)-1
        assert all(meet(f,a,b)==0 for a,b in combinations(s['blocks'],2))
    return dict(r=r,atoms=got,steps=steps,queries=q)

def det(q):
    a,b,c=q
    return (a[0]&((b[1]&c[2])^(b[2]&c[1])))^(a[1]&((b[0]&c[2])^(b[2]&c[0])))^(a[2]&((b[0]&c[1])^(b[1]&c[0])))
def defect(r,x,y,z):
    # Columns are the quotient duals t_i+t_anchor.
    rows=[[dot(v,(1<<i)|(1<<(r-1))) for i in range(r-1)] for v in [x,y,z]]
    return sum(det([[row[i] for i in ijk] for row in rows])<<k
               for k,ijk in enumerate(combinations(range(r-1),3)))

def calibrated(r,d):
    return lambda x,y,z: dot(x&y,z)^dot(defect(r,x,y,z),d)

def forgery(example):
    r=example['r']
    f=example['atoms']
    C=oracle(f)
    system=Rows()
    trace=[]
    for s in example['steps']:
        for x,y,z,t,_ in s['moves']:
            row=defect(r,x,y,z)
            system.add(row)
            trace.append([x,y,z,t,row])
    j=next(i for i in units(comb(r-1,3)) if i not in system.p)
    d=system.solve(j)
    D=lambda x,y,z:C(x,y,z)^dot(d,defect(r,x,y,z))
    assert recover(r,D)==(f,example['steps'])
    M=lambda x,y:sum(e for e in units(r) if D(x,y,e))
    x,y=next((x,y) for x in range(1,1<<r) for y in units(r) if M(x,M(x,y))!=M(x,y))
    return dict(r=r,atoms=f,rank=len(system.p),total=comb(r-1,3),hidden=d,
                trace=trace,x=x,y=y,once=M(x,y),twice=M(x,M(x,y)))

def random_frame(r,rng):
    f=units(r)
    for _ in range(3*r):
        v=rng.getrandbits(r)
        v^=dot(v,v)
        f=[b^(v if dot(v,b) else 0) for b in f]
    return f

def main():
    rng=random.Random(72909559)
    samples=[];hist=[]
    for r in range(1,9):
        runs=list(map(compare,frames(r)))
        assert len(runs)==count(r)
        nums=[s['queries'] for s in runs]
        row=dict(r=r,frames=count(r),lo=min(nums),hi=max(nums),budget=bound(r))
        hist.append(row)
        print(row)
        if r>=4:samples.append(max(runs,key=lambda s:s['queries']))
    for r in [9,12,16,24,32,48,64,96,128]:
        s=compare(random_frame(r,rng))
        print(r,s['queries'],'<=',bound(r),'lower',(count(r)-1).bit_length())
        if r<25:samples.append(s)
    assert all(bound(r)>=(count(r)-1).bit_length() for r in range(1,130))
    bad=forgery(samples[2])
    print('Same replies, reuse fails',bad)
    # All linear completions through r=6 against the compiler, including false forms.
    for r in range(4,7):
        cubics={tuple(oracle(f)(*t) for t in combinations(units(r-1),3)):f for f in frames(r)}
        accepted=coherent=0
        for d in range(1<<comb(r-1,3)):
            C=calibrated(r,d)
            actual=cubics.get(tuple(C(*t) for t in combinations(units(r-1),3)))
            answers=[]
            def get(*triple):
                t=C(*triple)
                answers.append((*triple,t))
                return t
            try:got=recover(r,get)[0]
            except ValueError:got=None
            fits=[f for f in cubics.values() if all(oracle(f)(a,b,c)==v for a,b,c,v in answers)]
            assert fits==([] if got is None else [got])
            if actual:
                coherent+=1
                assert got==actual
            accepted+=got is not None
        print('rank',r,'unique transcripts (inputs counted)',accepted,'actual frames',coherent)
        hist[r-1].update(accepted=accepted,coherent=coherent,candidates=1<<comb(r-1,3))
    p=Path(__file__).with_name('acquire.json')
    s=json.dumps(dict(hist=hist,samples=samples,bad=bad,costs=[cost(r) for r in range(3,129)]),
                 separators=(',',':'))+'\n'
    if '--write' in sys.argv:p.write_text(s)
    assert p.read_text()==s
    print('PASS scalar-only acquisition, exact replay, independent completion and counterfeit checks')

if __name__=='__main__':main()
