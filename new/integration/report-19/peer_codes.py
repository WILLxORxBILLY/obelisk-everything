"""Binary channel codes for matrix and three-index interrogation. Standard library."""
from functools import lru_cache
from itertools import product
from math import prod
from operator import xor
from functools import reduce

def total(xs):return reduce(xor,xs,0)
def bits(v):
    while v:
        t=v&-v
        yield t.bit_length()-1
        v^=t
def pack(bs):return sum(b<<i for i,b in enumerate(bs))
def combine(ws,u):return total(ws[i] for i in bits(u))
def rem(a,b):
    while a.bit_length()>=b.bit_length():a^=b<<(a.bit_length()-b.bit_length())
    return a

class Field:
    def __init__(self,b):
        self.q=1<<b
        f=next(a for a in range(self.q+1,2*self.q,2)
               if all(rem(a,j) for j in range(2,1<<(1+b//2))))
        self.mul=[[rem(total(x<<i for i in bits(y)),f) for x in range(self.q)] for y in range(self.q)]
        self.inv=[0]+[r.index(1) for r in self.mul[1:]]
    def ev(self,a,x):
        z=0
        for t in reversed(a):z=t^self.mul[x][z]
        return z
    def outer(self,y,k):
        if k==1:return [y[0]]
        # Interpolate a numerator and a monic locator at the designed error budget.
        m=self.mul;e=(k-1)//2
        aug=[]
        for x,v in enumerate(y):
            t=[1]
            for _ in range(k+e-1):t.append(m[x][t[-1]])
            aug.append(t+[m[v][a] for a in t[:e+1]])
        piv=[]
        for j in range(k+2*e):
            n=len(piv)
            i=next((i for i in range(n,len(aug)) if aug[i][j]),None)
            if i is None:continue
            aug[n],aug[i]=aug[i],aug[n]
            a=aug[n]=[m[self.inv[aug[n][j]]][v] for v in aug[n]]
            for i,row in enumerate(aug):
                if i!=n and row[j]:
                    r=m[row[j]]
                    aug[i]=[v^r[u] for u,v in zip(a,row)]
            piv.append(j)
        sol=[0]*(k+2*e)
        for i,j in enumerate(piv):sol[j]=aug[i][-1]
        p=sol[:k+e];d=sol[k+e:]+[1];out=[0]*k
        for j in reversed(range(k)):
            a=out[j]=p[j+e]
            for i,v in enumerate(d):p[i+j]^=m[a][v]
        return out

@lru_cache(None)
def inner(b):
    if b==1:return [0,1],1,1
    if b<=7:
        n=1<<(b-1)
        return [pack((x&(n+j)).bit_count()%2 for j in range(n)) for x in range(2*n)],n,n//2
    # Asymptotic branch. Greedy binary linear code, checked explicitly.
    n=8*b
    words=[0]
    for i in range(b):
        h=next(t for t in range(1<<n) if all((t^w).bit_count()>=b for w in words))
        words=words+[h^w for w in words]
    return words,n,b

class Axis:
    def __init__(self,n):
        b=n if n<=4 else 3
        while (1<<b)<2*((n+b-1)//b)-1:b+=1
        self.n=n;self.b=b;self.k=k=(n+b-1)//b
        self.f=Field(b)
        self.words,self.width,d=inner(b)
        self.N=(2*k-1)*self.width
        self.stop=((d+1)//2)*((k+1)//2)
        self.rows=[0]*self.N
        for i in range(n):
            for j in bits(self.encode(1<<i)):self.rows[j]|=1<<i
    def encode(self,x):
        a=[(x>>(j*self.b))%(1<<self.b) for j in range(self.k)]
        return sum(self.words[self.f.ev(a,t)]<<(t*self.width) for t in range(2*self.k-1))
    @lru_cache(8192)
    def nearest(self,y):
        return min(range(1<<self.b),key=lambda i:(self.words[i]^y).bit_count())
    @lru_cache(8192)
    def decode(self,x):
        a=[self.nearest((x>>(t*self.width))%(1<<self.width)) for t in range(2*self.k-1)]
        return sum(v<<(i*self.b) for i,v in enumerate(self.f.outer(a,self.k)))% (1<<self.n)
axis=lru_cache(None)(Axis)

def batch(axes,ask,noise,minimum=1):
    """Each axis lists PUBLIC profiles. Product decoding uses no callable except ask."""
    cs=list(map(lambda x:axis(len(x)),axes))
    rows=[[combine(a,u) for u in c.rows] for a,c in zip(axes,cs)]
    n=prod(c.N for c in cs)
    repeat=1
    while n*repeat<minimum:repeat+=2
    stop=prod(c.stop for c in cs)*((repeat+1)//2)
    questions=[t for t in product(*rows) for _ in range(repeat)]
    data=ask.many(questions) if hasattr(ask,"many") else [ask(*t) for t in questions]
    damaged=noise(data,stop)
    assert len(damaged)==n*repeat
    data=[int(sum(damaged[i:i+repeat])>repeat//2) for i in range(0,n*repeat,repeat)]
    dims=[c.N for c in cs]
    for j,c in enumerate(cs):
        stride=prod(dims[j+1:])
        out=[0]*(len(data)//c.N*c.n)
        for a in range(prod(dims[:j])):
            for b in range(stride):
                word=pack(data[(a*c.N+t)*stride+b] for t in range(c.N))
                for t in bits(c.decode(word)):out[(a*c.n+t)*stride+b]=1
        data=out
        dims[j]=c.n
    return data

def global_floor(T):
    """Minimum transmitted batch length for up to T arbitrary flips."""
    assert isinstance(T,int) and T>=0
    return (T+1)*2*64**3

class Amplify:
    """Fresh repetition for one endpoint callable, prior to pairing or decoding."""
    def __init__(self,raw,p):
        from math import ceil,log
        assert 0<=p<.5
        self.raw=raw
        self.count=ceil(log(16*64**3)/(2*(.5-p)**2))|1
    def __call__(self,*args):
        return int(sum(self.raw(*args) for _ in range(self.count))>self.count//2)
