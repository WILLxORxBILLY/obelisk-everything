"""Discover and certify a one-sided derivative price on literal G1 inputs.
All bit positions in polynomial masks are little-endian in the printed order.
"""
from fractions import Fraction as F
from itertools import combinations,product as cart
from math import isqrt,comb,log2
from pathlib import Path
import gzip,json,sys,hashlib,functools
root=Path(__file__).resolve().parent
sys.path.insert(0,str(root))
from polar import shifted,minus
from quadratic import Bank,signed,source,parse,evaluate

def shape(m):
    edges=list(combinations(range(1,m+1),2))
    return 1+m+len(edges),edges

def make(m,h,pin):
    L,E=shape(m)
    B=Bank(h)
    g=B.gate
    extra=[]
    demands=[]
    for base in (0,L,2*L):
        x=base+1
        for i in range(2,m+1):x=B.either(x,base+i)
        p=B.xor(base,x)
        for j,(u,v) in enumerate(E):
            wire=base+1+m+j
            uv=g(base+u,base+v)
            p=B.xor(p,g(uv,wire))
            extra.append((wire,uv))
        demands.append(g(p))
    en=h+1
    for d in demands:en=g(en,d)
    simple=en
    if pin:
        for j,t in extra:en=g(en,g(B.xor(j,t)))
        for i in range(3*L,h):en=g(en,g(i))
    return B,en,simple

class Block:
    def __init__(self,m,r):
        assert 1<=r<=m
        self.m=m
        self.n,self.edges=shape(m)
        self.r=r
        self.cut=m+1-r
        self.P=frozenset([1]+[(1<<u)|(1<<v)|(1<<(m+1+j)) for j,(u,v) in enumerate(self.edges)])
        # All additions are XOR. Quadratic contraction is the actual elimination.
        self.diffs=[self.P^shifted(self.P,y<<self.cut) for y in range(1<<r)]
        assert all(all(i.bit_count()<=2 for i in p) for p in self.diffs)
        self.calls=0
        self.logs={}
    def derivative(self,i,v):
        d=self.diffs[i]
        self.calls+=1
        z=signed(d,self.n,v)
        # The OR difference is 1 just at zero and at the shift.
        if i:
            for x in (0,i<<self.cut):
                for z0 in '01':
                    w=z0+format(x>>1,'0%db'%self.m)[::-1]
                    if w.startswith(v):
                        self.calls+=1
                        z-=2*signed(d,self.n,w)
        return z
    def exact(self,v):
        m=self.m
        assert len(v)>=self.cut
        if len(v)<m+1:
            return sum(self.exact(v+str(i)) for i in (0,1))
        x=int(v[::-1],2)
        s=int(v[0])^int('1' in v[1:m+1])
        for j,(a,b) in enumerate(self.edges):
            if (x>>a)&(x>>b)&1:
                i=j+m+1
                if i>=len(v):return 0
                s^=(x>>i)&1
        return minus(s)<<(self.n-len(v))
    @functools.cache
    def price(self,v):
        size=1<<(self.n-len(v))
        if len(v)>=self.cut:
            return (size+self.exact(v))//2
        ar=[self.derivative(i,v) for i in range(1<<self.r)]
        num=sum(ar)
        assert 0<=num<=size<<self.r
        # floor((size + sqrt(size*sum correl / 2^r))/2)
        u=(size+isqrt(size*num>>self.r))//2
        self.logs[v]=dict(deltas=list(map(str,ar)),norm=str(F(num,size<<self.r)),
                          price=str(u),calls=self.calls)
        return u

def discover(raw):
    # One scan of the explicit AND/NOT syntax per candidate m. No model argument.
    n,ops,(en,out)=parse(raw,False)
    k=isqrt(isqrt(n**3))
    h=2*((n-k-2)//2)
    assert h>0 and en==n+1 and len(raw)>=n
    for m in range(5,isqrt(2*h)+1):
        L,_=shape(m)
        if 3*L>h:break
        B,w,s=make(m,h,True)
        if source(B,w,n-h)['raw']==raw:
            return Block(m,5),B,w,s
    raise ValueError('unrecognized literal schedule')

def run(m,save):
    L,E=shape(m)
    n=3*L
    while True:
        k=isqrt(isqrt(n**3))
        h=2*((n-k-2)//2)
        if h>=3*L and k>3*m:break
        n+=1
    B,w,_=make(m,h,True)
    payload=source(B,w,n-h)
    # Only this printed source enters the recognition algorithm.
    C,B,w,s=discover(payload['raw'])
    assert C.m==m and B.n==h
    def cap(v):
        t=1<<max(0,h-max(3*L,len(v)))
        for base in (0,L,2*L):t*=C.price(v[base:base+L])
        return t
    V=cap('')
    assert V<=1<<(h-2)
    # Root cross-check by closed formula independent of the elimination.
    assert C.logs['']['norm']==str(F(1,32)*(1+F(10,1<<m)))
    v=''
    path=[]
    while len(v)<h:
        i=len(v)
        U=cap(v)
        a,b=cap(v+'0'),cap(v+'1')
        assert a+b<=U<1<<(h-i)
        choice=int(a==1<<(h-i-1))
        path.append([str(U),str(a),str(b),choice])
        v+=str(choice)
    assert cap(v)==0 and not evaluate(h,B.ops,s,v) and not evaluate(h,B.ops,w,v)
    N,ops,(en,col)=parse(payload['raw'],False)
    u=B.gate(w)
    examples=[]
    for seed in [v,'0'*h]:
        tails=[seed+str(b)*(n-h) for b in (0,1)]
        vals=[evaluate(N,ops,col,t) for t in tails]
        assert all(evaluate(N,ops,en,t) for t in tails)
        reply=int(vals[0]==vals[1])
        assert reply==evaluate(h,B.ops,u,seed)
        examples.append((list(map(int,seed)),reply))
    assert [z[1] for z in examples]==[1,0]
    tag=B.encode(u,examples)
    assert tag['cases'][0]['model'] and not tag['cases'][1]['model']
    for field,word in [('source',payload['raw']),('reply',tag['raw']),('cnf',tag['cnf']),('model',tag['cases'][0]['model'])]:
        p=root/('case%d.%s.gz'%(m,field))
        if save:p.write_bytes(gzip.compress(word.encode(),compresslevel=4,mtime=0))
        assert gzip.decompress(p.read_bytes()).decode()==word
    # Change a reference in the final payload gate to an earlier input. No pass.
    bad=Bank(n)
    bad.ops=ops.copy()
    bad.ops[-1]=[0,ops[-1][1]]
    src=payload['raw']
    width=(n+1+len(ops)).bit_length()
    modified=src[:-(4*width)]+'0'*width+src[-3*width:]
    assert parse(modified,False)[1]==bad.ops
    try:discover(modified)
    except ValueError:pass
    else:raise AssertionError('changed syntax passed')
    print('side',m,'n k h',n,k,h,'H c L',len(src),tag['c'],tag['L'],'reserved',float(F(V,1<<h)),'contractions',C.calls)
    return dict(m=m,n=n,k=k,h=h,L=L,cross=m-1,cut=C.cut,H=len(src),A=payload['A'],T=payload['T'],
                tag={z:tag[z] for z in ('V','H','A','T','c','L')},sha=hashlib.sha256(src.encode()).hexdigest(),
                U=str(V),rate=float(F(V,1<<h)),leaks=str(1<<(3*m)),seed=v,path=path,
                nodes=C.logs,quadratics=C.calls)

def audit():
    b=Block(4,2)
    def rec(v):
        p=b.price(v)
        if len(v)==b.n:
            x=int(v[::-1],2)
            z=int('1' in v[1:5])+sum(x&t==t for t in b.P)
            assert p==int(z%2==0)
            return p
        t=rec(v+'0')+rec(v+'1')
        assert t<=p<=1<<(b.n-len(v)) and b.price(v+'0')+b.price(v+'1')<=p
        return t
    assert rec('')==1<<(b.n-1)
    assert b.price('')<1<<b.n
    # Reversal: a nonuniform average, not a subgroup, may grossly underestimate.
    # f at words 00,01,10,11, shift 01 only.
    f=[1,1,1,-1]
    assert sum(f)==2 and sum(u*f[i^1] for i,u in enumerate(f))==0
    print('PASS',2**(b.n+1)-1,'prefix nodes. Non-subgroup reversal 0 vs squared mean 1/4.')

if __name__=='__main__':
    write='--write' in sys.argv
    audit()
    doc=dict(runs=[run(m,write) for m in (6,10,16)],
             asymptotic=[dict(m=m,variables=3*shape(m)[0],degree=m-1,
                        log2bound=[log2(3/28)-.5+((m//2-t+2*(3*t+1)-1)//(2*(3*t+1)))*log2(4/3)/2
                                     for t in [0,2,6]]) for m in [32,64,128,256,512,1024,2048,4096]])
    path=root/'norm.json'
    z=json.dumps(doc,separators=(',',':'))+'\n'
    if write:path.write_text(z)
    assert path.read_text()==z
    print('PASS original G1 raw, reply, tagged CNF, supplied witness, prefix reversal and mutated wire')
