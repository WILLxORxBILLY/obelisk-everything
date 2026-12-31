"""Frozen-order F18 compiler over the three initialized rail macros and their inverses."""
import sys
from pathlib import Path
from pair import *
sys.path.insert(0,str(Path(__file__).resolve().parents[2]/'junction/machine'))
from three import ledger,spell,inv,source,WORDS
from parallel import execute
from lower import target
class Wire:
    def __init__(self,bank,i):self.bank=bank;self.i=i
    def __xor__(self,r):
        if r is self:return 0
        if r==0:return self
        if r==1:return self.bank.make('N',self.i)
        return self.bank.make('X',*sorted((self.i,r.i)))
    __rxor__=__xor__
    def __and__(self,r):
        if r is self or r==1:return self
        if r==0:return 0
        return self.bank.make('A',*sorted((self.i,r.i)))
    __rand__=__and__
class Builder:
    def __init__(self,begin):
        self.begin=begin;self.memo={};self.ops=[]
    def make(self,op,*v):
        if (op,v) in self.memo:return self.memo[op,v]
        w=Wire(self,self.begin+len(self.ops))
        self.memo[op,v]=w
        self.ops.append((w.i,*v,op))
        return w
    def oracle(self,n,fn,pins,outputs):
        r=fn(n,[Wire(self,i) for i in pins])
        assert not set(pins)&set(outputs) and max(pins+outputs)<self.begin
        # Prune dead gates. Reindex in dependency order.
        copy=[];live=set()
        for i,b in zip(outputs,r,strict=True):
            if b==0:continue
            if b==1:copy.append((i,'I'))
            else:copy.append((i,b.i,'C'));live.add(b.i)
        assert len({r[0] for r in copy})==len(copy)
        for i,*v,_ in reversed(self.ops):
            if i in live:live.update(v)
        ids={x:k+self.begin for k,x in enumerate(sorted(i for i in live if i>=self.begin))}
        body=[(ids[i],*(ids.get(j,j) for j in v),op) for i,*v,op in self.ops if i in live]
        copied=[(i,*(ids.get(j,j) for j in v),op) for i,*v,op in copy]
        return self.begin+len(body),body+copied+inv(body)
def program(n,mode):
    k=width(n);m=len(pairs(n))+n
    seq=lambda a,b:list(range(a,b))
    C=seq(0,k)
    if mode=='serve':
        a=seq(k,k+n);x=seq(k+n,k+2*n);flags=seq(k+2*n,k+2*n+2)
        f=k+2*n+2
        dst=C+x+flags
        # Only changing slots need an XOR temporary. Mark the immutables by their circuit positions.
        changeable=(C[-4:] if n==4 else C[k-(n-1)-5:k-(n-1)-2]+C[k-(n-1):])+x+flags
        scratch={i:f+r for r,i in enumerate(changeable)}
        l,w=Builder(f+len(scratch)).oracle(n,delta,C+a+x,[scratch.get(i,f) for i in dst])
        # All untouched slots in the code are literally wired through and get zero difference.
        mid=[(i,j,'C') for i,j in scratch.items()]
        return l,w+mid+inv(w),f
    raw=seq(k,k+m);f=k+m
    l,w=Builder(f).oracle(n,compress,raw,C)
    v,g=Builder(f).oracle(n,decompress,C,raw)
    if mode=='pack':return l,w,f
    if mode=='unpack':return v,g,f
    if mode=='install':return max(l,v),w+g,f
    if mode=='recover':return max(l,v),inv(g)+inv(w),f
    raise ValueError(mode)
def costs(n,mode):
    slots,w,f=program(n,mode)
    d=ledger(slots,w)
    d.update(exposed=f,scratch=slots-f,addressBits=(slots+2).bit_length(),positionBits=d['turns'].bit_length(),
             programBits=2*d['turns']*(slots+2).bit_length())
    return d
if __name__=='__main__':
    for n in (4,6):
        for mode in ('pack','unpack','install','serve'):
            print(n,mode,costs(n,mode))
