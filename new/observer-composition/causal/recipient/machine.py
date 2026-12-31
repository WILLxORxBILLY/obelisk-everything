"""A recipient graph. No synthesis input except dimension.
Profiles 1 and 2 are the rail values. Fixed actors are numbered 3,5,8.
Every selector used by the native graph is an actual source slot.
"""
import itertools,hashlib,struct,json
from functools import reduce
from operator import xor,and_
from collections import Counter

def parity(v):return reduce(xor,v,0)
def allof(v):return reduce(and_,v,1)
def manifest(n):
    return n*(n-2)//2
def bits(x,n):return [x>>j&1 for j in range(n)]
def num(L):return sum(v<<i for i,v in enumerate(L))
def edges(n):return list(itertools.combinations(range(n),2))
def wedge(u,v):
    return [(u[i]&v[j])^(u[j]&v[i]) for i,j in edges(len(u))]
def dot(a,b):
    return parity(x&y for x,y in zip(a,b,strict=True))

# Initialized target words from Observer 29, and the general destination XOR from 28.
WORDS=dict(N='x35x5x',X='35x85yx5x85yx3',A='3x5y585x5y385',C='x358x5x5x853x3')
class Bit:
    def __init__(self,g,i):self.g=g;self.i=i
    def __xor__(self,v):
        if v==0:return self
        if self is v:return 0
        if v==1:return self.g.gate('N',self.i)
        return self.g.gate('X',*sorted([self.i,v.i]))
    __rxor__=__xor__
    def __and__(self,v):
        if v==0:return 0
        if self is v or v==1:return self
        return self.g.gate('A',*sorted([self.i,v.i]))
    __rand__=__and__

def eliminate(rows,t):
    # Isolate one pivot per scalar equation. Every current row has a final RHS.
    saved=[];good=1
    while rows:
        row=rows[0];L=row[:-1];f=1;s=[]
        for z in L:
            sel=f&z;s.append(sel);f=f^sel
        good=good&(1^f)
        saved.append((s,row))
        def lower(r):
            c=dot(s,r[:-1])
            return [v^(r[0]&e)^(c&y) for v,e,y in zip(r[1:],s[1:]+[0],row[1:],strict=True)]
        rows=[lower(r) for r in rows[1:]]
    # Recover the affine solution h=H[0]+sum z_j H[j+1].
    H=[[0]*t]+[[int(i==j) for i in range(t)] for j in range(t)]
    for s,row in reversed(saved):
        def raise_(i,Y):
            delta=(row[-1] if i==0 else 0)^dot(row[1:-1],Y)
            return [dot(s[1:],Y)^(delta&s[0])]+[y^(delta&z) for y,z in zip(Y,s[1:],strict=True)]
        H=[raise_(i,Y) for i,Y in enumerate(H)]
    return good,H

def pf(n,h):
    E=dict(zip(edges(n),h,strict=True))
    def expand(ix):
        if not ix:return 1
        return parity(E[ix[0],ix[j]]&expand(ix[1:j]+ix[j+1:]) for j in range(1,len(ix)))
    return expand(tuple(range(n)))

def check(g,n,A,P,a,x):
    M=manifest(n);N=len(edges(n));t=N-M
    g.step='binding'
    valid=allof(1^u^v for u,v in zip(A,P,strict=True))
    grouped=[P[i:i+2*n+2] for i in range(0,len(P),2*n+2)]
    valid=valid&allof(u[-2]&u[-1] for u in grouped)
    g.step='equations'
    rows=[wedge(u[:n],u[n:2*n])+[1] for u in grouped]
    g.step='solve'
    full,H=eliminate(rows,t)
    g.step='completions'
    selected=[];seen=0;many=0
    for z in range(1<<t):
        h=[v[0]^parity(val for j,val in enumerate(v[1:]) if z>>j&1) for v in zip(*H)]
        p=pf(n,h);selected.append(p)
        many=many^((seen&p)&(1^many))
        seen=seen^(p&(1^seen))
    valid=valid&full&seen&(many^1)
    free=[parity(p for z,p in enumerate(selected) if z>>j&1) for j in range(t)]
    law=[v[0]^dot(free,v[1:]) for v in zip(*H)]
    g.step='request'
    hit=dot(law,wedge(a,x))
    strobe=valid&hit
    return valid,law,strobe

class Graph:
    def allocate(self):self.size+=1;return self.size-1
    def bank(self,n):return [Bit(self,self.allocate()) for _ in range(n)]
    def gate(self,name,*c):
        key=(name,c)
        if key not in self.cache:
            i=self.allocate()
            self.cache[key]=Bit(self,i)
            self.blocks.append((self.step,name,i,c))
        return self.cache[key]
    @staticmethod
    def word(name,t,c):return [((c[0] if r=='x' else c[1] if r=='y' else -int(r)),t) for r in WORDS[name]]
    def __init__(self,n):
        self.n=n;self.size=0;self.cache={};self.blocks=[];self.ops=[];self.stages=[]
        m=manifest(n);self.w=(2*n+2)*m
        A=self.bank(self.w);P=self.bank(self.w)
        a=self.bank(n);x=self.bank(n)
        self.private=self.allocate();self.status=self.allocate();self.out=self.allocate()
        self.pins=self.size
        self.V=self.allocate();self.site=self.allocate()
        self.valid,self.law,self.s=check(self,n,A,P,a,x)
        cut=len(self.blocks)
        self.step='private'
        answer=self.s&Bit(self,self.private)
        assert len(self.blocks)==cut+1
        def add(stage,ops):
            self.ops.extend(ops)
            if self.stages and self.stages[-1][0]==stage:self.stages[-1][1]+=len(ops)
            else:self.stages.append([stage,len(ops)])
        add('arm',[(-3,self.site)])
        for g,k,i,c in self.blocks[:cut]:add(g,self.word(k,i,c))
        self.checked=len(self.ops)
        # Blueprint 12, specialized to H_0=1, H_1=2, K=3, V=1, t=2.
        t=self.site;s=self.s.i
        add('site',[(-3,s),(s,t),(s,t),(t,s),(-3,s),(self.V,s)])
        self.contact=self.checked+2
        w=self.word('A',answer.i,sorted([s,self.private]))
        add('private',w)
        add('return',self.word('C',self.out,[answer.i])+self.word('C',self.status,[self.valid.i]))
        add('release',w[::-1]+self.ops[:self.checked][::-1])
        assert all((a in (-3,-5,-8) or 0<=a<self.size) and 0<=t<self.size and a!=t for a,t in self.ops)
        self.raw=b''.join(struct.pack('<hH',a,t) for a,t in self.ops)
    def ledger(self):
        n=self.n;L=len(self.ops);s=self.size;bits=(s-1).bit_length()+(s+2).bit_length()
        return dict(n=n,proofBits=self.w,authorityBits=self.w,callerPins=self.pins,slots=s,serviceSlots=s-self.pins,
          fixedActors=3,totalProfileBits=4*(s+3),turns=L,phases=self.stages,siteStep=self.contact,
          addressROM=L*bits,positionBits=L.bit_length(),liveActors=sum(i>=0 for i,_ in self.ops),
          gates=dict(Counter(k for _,k,_,_ in self.blocks)),
          receiptCopyTurns=self.w*7,sha256=hashlib.sha256(self.raw).hexdigest())
if __name__=='__main__':
    for n in (4,6):print(Graph(n).ledger())
