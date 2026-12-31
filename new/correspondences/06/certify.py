"""Exact scalar-only receiver. Contract: a single symmetric sum of at most r+t binary cubes.
orth, coords, axes use the normalized coefficient chart. No access to the cube list here."""
from itertools import combinations
from acquire import *
from random import SystemRandom

@lru_cache(None)
def inner(b,h):
    """Hit every nonzero binary b by b matrix of rank at most h with bilinear tests."""
    if h>=b:return tuple(product(axes(b),repeat=2))
    q=1<<b
    # enumerate sums of up to h rank-one matrices
    outer={sum(((i>>k)&1)*j<<(b*k) for k in range(b))
           for i in range(1,q) for j in range(1,q)}
    live={0}
    for _ in range(h):live|={a^v for a in live for v in outer}
    live.discard(0)
    tests=[]
    while live:
        u=max(sorted(outer),key=lambda t:sum(dot(t,m) for m in live))
        live={m for m in live if not dot(m,u)}
        rows=[(u>>(b*k))%(1<<b) for k in range(b)]
        tests.append((pack(bool(z) for z in rows),max(rows)))
    return tuple(tests)

@lru_cache(None)
def menu(a,d,h):
    """Binary rank hitting via polynomial evaluations and a bounded inner test."""
    if h==0:return ()
    if h>=min(a,d):return tuple(product(axes(a),axes(d)))
    n=max(a,d)
    b=1
    while True:
        l=(n+b-1)//b
        D=(l-1)*(1+(1<<(h-1)))
        if (1<<b)>D:break
        b+=1
    if (l-1)*h>=a*d:return tuple(product(axes(a),axes(d)))
    field=Field(b)
    @lru_cache(None)
    def pull(t,z,j=0):
        # mask corresponding to one coordinate functional on polynomial evaluation
        p=1;v=0
        for k in range(l):
            def frobenius(x):
                for _ in range(j):x=field.mul[x][x]
                return x
            v|=pack(dot(frobenius(field.mul[p][i]),z) for i in axes(b))<<(k*b)
            p=field.mul[p][t]
        return v
    pairs=set()
    for i in range(h):
        for t in range((l-1)*(1+(1<<i))+1):
            for u,v in inner(b,h):
                x,y=pull(t,u)%(1<<a),pull(t,v,i)%(1<<d)
                if x and y:pairs.add((x,y))
    if len(pairs)>=a*d:return tuple(product(axes(a),axes(d)))
    return tuple(sorted(pairs))

class Reject(Exception):pass
def require(test,why):
    if not test:raise Reject(why)

class Receiver:
    def __init__(self,r,t,scalar,rng=None):
        assert r>=1 and t>=0
        self.r=r;self.t=t;self.supply=scalar
        self.rng=rng or SystemRandom()
        self.log=[];self.trace=[]
    def call(self,x,y,z):
        u=self.supply(x,y,z)
        require(u in (0,1),'non-bit')
        self.trace.append((x,y,z,u))
        return u
    def calibration(self):
        E=axes(self.r);c=total(E)
        for i,x in enumerate(E):
            for j,y in enumerate(E):
                require(self.call(x,x,y)==int(i==j),'diagonal')
                if j>i:require(self.call(c,x,y)==0,'unit')
        self.log.append(['calibration',len(self.trace)])
    def slice(self,e,x):
        # symmetric matrix with known diagonal in an orthonormal cell
        n=len(e);cols=[u*dot(u,x) for u in e]
        for i,j in combinations(range(n),2):
            if self.call(x,e[i],e[j]):cols[i]^=e[j];cols[j]^=e[i]
        return cols
    def clear(self,e,a,b):
        pairs=menu(len(a),len(b),self.t//2)
        self.log.append(['cross',len(a),len(b),len(pairs)])
        for i,j in pairs:
            u,v=combine(a,i),combine(b,j)
            for w in e:require(not self.call(u,v,w),'mixed')
    def split(self,e,verify):
        s=len(e)
        if s<=3:return e
        if verify:
            a,b=e[:s//2],e[s//2:]
            x=total(a)
        else:x=combine(e,self.rng.randrange(1,(1<<s)-1))
        self.log.append(['selector',s,x])
        col=self.slice(e,x)
        if verify:require(col==a+[0]*len(b),'proposal')
        else:
            require(all(combine(col,coords(e,v))==v for v in col),'projection')
            a=orth(col);b=orth([x^y for x,y in zip(e,col)])
            require(len(a)+len(b)==s and a and b,'dimension')
        self.clear(e,a,b)
        return self.split(a,verify)+self.split(b,verify)
    def compile(self,proposal=None):
        """One session. A failed proposal is not a decision about all other frames."""
        e=axes(self.r) if proposal is None else list(proposal)
        require(len(e)==self.r and all(0<x<(1<<self.r) for x in e)
                and all(coords(e,x)==1<<i for i,x in enumerate(e)),'chart')
        self.calibration()
        return sorted(self.split(e,proposal is not None))

def residual(r,scalar,x,y):
    # Exact test with both inferred and queried coordinates via row elimination.
    c=(1<<r)-1;cost=0
    def solve(known,ask):
        nonlocal cost
        piv={}
        for row,rhs in known:
            while row:
                i=row.bit_length()-1
                if i not in piv:
                    piv[i]=(row,rhs);break
                z,t=piv[i];row^=z;rhs^=t
            if not row:assert not rhs
        for i in range(r):
            if i not in piv:piv[i]=(1<<i,ask(1<<i));cost+=1
        a=0
        for i in range(r):
            row,b=piv[i];a|=(dot(row,a)^b)<<i
        return a
    t=dot(x,y)
    u=solve([(x,t),(y,t),(c,t)],lambda z:scalar(x,y,z))
    k=solve([(z,0) for z in (c,x,y,u)],lambda z:scalar(x,u,z)^dot(u,z))
    return k,cost

class Calibrated(Receiver):
    """Only stable calibrated trilinearity assumed. No slot bound. No mixed test
    in proposal mode, since a restriction is calibrated even across a bad split."""
    def __init__(self,r,scalar,rng=None):
        super().__init__(r,0,scalar,rng)
    def clear(self,e,a,b):
        pass
    def propose(self):
        return sorted(self.split(axes(self.r),False))
    def check_heldout(self,f,rounds):
        for _ in range(rounds):
            # Representatives with last bit zero, independent modulo the unit
            span={0};triple=[]
            while len(triple)<3 and len(triple)<self.r-1:
                v=self.rng.randrange(1,1<<(self.r-1))
                if v not in span:
                    span|={x^v for x in span};triple.append(v)
            if len(triple)<3:return
            x,y,z=triple
            require(self.call(x,y,z)==dot(coords(f,x)&coords(f,y),coords(f,z)),'held-out')
    def interpolate(self):
        # Coefficients in (e_1,...,e_{r-1},c), with alternating difference.
        table=[p for p in combinations(axes(self.r-1),3) if self.call(*p)]
        c=(1<<self.r)-1
        def known(x,y,z):
            ans=dot(x&y,z)
            u,v,w=(t^c if t>>(self.r-1) else t for t in (x,y,z))
            for i,j,k in table:
                for a,b,d in ((i,j,k),(j,k,i),(k,i,j)):
                    ans^=bool(u&a) and (bool(v&b)*bool(w&d)^bool(v&d)*bool(w&b))
            return int(ans)
        class First:
            def randrange(self,lo,hi):return lo
        # Force full mixed panels on the reconstructed table (local work only).
        return Receiver(self.r,2*self.r,known,First()).compile()
    def compile(self,bits=None):
        # One-sided failure at most 2**(-bits), or exact if omitted.
        from math import comb
        d=comb(self.r-1,3)
        if bits is None:return self.interpolate()
        assert type(bits) is int and bits>=0
        rounds=0
        while rounds<d and (43**rounds<<bits)>64**rounds:rounds+=1
        if d<=self.r*(self.r-1)+rounds:return self.interpolate()
        f=self.propose()
        self.check_heldout(f,rounds)
        return f
